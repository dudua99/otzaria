import 'dart:io';
void main(List<String> args) {
  final pats = File('/root/w/books/patterns.tsv').readAsLinesSync().map((l) => l.split('\t')).toList();
  final books = args.isEmpty ? ['3860', '7414', '5869'] : args;
  for (final b in books) {
    final lines = File('/root/w/books/$b.clean').readAsStringSync().split('\u0000');
    final joined = lines.join('\n');
    for (final p in pats) {
      if (p[1] == 'w' && p[0].length > 1) continue;
      final re = RegExp(p[2], caseSensitive: false, unicode: true);
      final sw = Stopwatch()..start();
      var n1 = 0;
      for (final l in lines) { for (final m in re.allMatches(l)) { if (m.end > m.start) n1++; } }
      final t1 = sw.elapsedMilliseconds; sw.reset();
      var n2 = 0;
      for (final l in lines) { if (re.hasMatch(l)) n2++; }
      final t2 = sw.elapsedMilliseconds; sw.reset();
      var n3 = 0;
      for (final m in re.allMatches(joined)) { if (m.end > m.start) n3++; }
      final t3 = sw.elapsedMilliseconds; sw.reset();
      final c = p[0][0];
      var n4 = 0;
      for (final l in lines) { if (l.contains(c)) n4++; }
      final t4 = sw.elapsedMilliseconds;
      print('$b ${p[0]}/${p[1]} allMatches=$t1 ms ($n1) hasMatch=$t2 ($n2 lines) joined=$t3 ($n3) contains1st=$t4 ($n4)');
    }
  }
}
