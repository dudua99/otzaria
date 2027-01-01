enum TextDiffOp { equal, removed, added }

class TextDiffSegment {
  final TextDiffOp op;
  final String text;

  const TextDiffSegment(this.op, this.text);

  @override
  bool operator ==(Object other) =>
      other is TextDiffSegment && other.op == op && other.text == text;

  @override
  int get hashCode => Object.hash(op, text);

  @override
  String toString() => '${op.name}:"$text"';
}

final RegExp _diffTokenPattern = RegExp(r'\s+|\S+');

/// תקרת תאי ה-LCS; מעבר לה החלק האמצעי מוצג כהחלפה אחת.
const int _maxLcsCells = 400000;

/// הבדל ברמת מילה בין [before] ל-[after]. מילה נשמרת שלמה (עם הניקוד שלה),
/// ורווחים הם אסימונים נפרדים כדי ששינוי רווח יוצג.
List<TextDiffSegment> computeTextDiff(String before, String after) {
  final a = _diffTokenPattern.allMatches(before).map((m) => m[0]!).toList();
  final b = _diffTokenPattern.allMatches(after).map((m) => m[0]!).toList();

  var prefix = 0;
  while (prefix < a.length && prefix < b.length && a[prefix] == b[prefix]) {
    prefix++;
  }
  var suffix = 0;
  while (suffix < a.length - prefix &&
      suffix < b.length - prefix &&
      a[a.length - 1 - suffix] == b[b.length - 1 - suffix]) {
    suffix++;
  }

  final segments = <TextDiffSegment>[];
  var pendingText = StringBuffer();
  TextDiffOp? pendingOp;
  void flush() {
    if (pendingOp == null) return;
    segments.add(TextDiffSegment(pendingOp!, pendingText.toString()));
    pendingText = StringBuffer();
  }

  void add(TextDiffOp op, String text) {
    if (text.isEmpty) return;
    if (pendingOp != op) {
      flush();
      pendingOp = op;
    }
    pendingText.write(text);
  }

  add(TextDiffOp.equal, a.sublist(0, prefix).join());
  final midA = a.sublist(prefix, a.length - suffix);
  final midB = b.sublist(prefix, b.length - suffix);
  if (midA.length * midB.length > _maxLcsCells) {
    add(TextDiffOp.removed, midA.join());
    add(TextDiffOp.added, midB.join());
  } else {
    for (final segment in _lcsDiff(midA, midB)) {
      add(segment.op, segment.text);
    }
  }
  add(TextDiffOp.equal, a.sublist(a.length - suffix).join());
  flush();
  return segments;
}

List<TextDiffSegment> _lcsDiff(List<String> a, List<String> b) {
  final n = a.length;
  final m = b.length;
  final table = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
  for (var i = n - 1; i >= 0; i--) {
    for (var j = m - 1; j >= 0; j--) {
      table[i][j] = a[i] == b[j]
          ? table[i + 1][j + 1] + 1
          : (table[i + 1][j] >= table[i][j + 1]
                ? table[i + 1][j]
                : table[i][j + 1]);
    }
  }
  final result = <TextDiffSegment>[];
  var i = 0;
  var j = 0;
  while (i < n && j < m) {
    if (a[i] == b[j]) {
      result.add(TextDiffSegment(TextDiffOp.equal, a[i]));
      i++;
      j++;
    } else if (table[i + 1][j] >= table[i][j + 1]) {
      result.add(TextDiffSegment(TextDiffOp.removed, a[i]));
      i++;
    } else {
      result.add(TextDiffSegment(TextDiffOp.added, b[j]));
      j++;
    }
  }
  for (; i < n; i++) {
    result.add(TextDiffSegment(TextDiffOp.removed, a[i]));
  }
  for (; j < m; j++) {
    result.add(TextDiffSegment(TextDiffOp.added, b[j]));
  }
  return result;
}
