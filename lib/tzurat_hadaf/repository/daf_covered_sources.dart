import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';

/// ערכי [DafCoveredSource]: ספר, כותרת, שורה ראשונה, שורה אחרונה וחתימת התוכן.
typedef DafSourceKey = (int, String, int, int, String);

/// זהות שורות בספר הרשמי, כולל חתימת התוכן למניעת התאמה לקטלוג אחר.
class DafCoveredSource {
  const DafCoveredSource(
    this.bookId,
    this.title,
    this.firstLine,
    this.lastLine,
    this.contentSha256,
  );
  final int bookId, firstLine, lastLine;
  final String title, contentSha256;

  /// זהה לכל מקור עם אותם ערכים, גם כשהוא אובייקט נפרד בכל ריצה.
  DafSourceKey get key => (bookId, title, firstLine, lastLine, contentSha256);

  bool get _isValid =>
      bookId > 0 && title.isNotEmpty && firstLine >= 0 && lastLine >= firstLine;
}

class DafCoveredRun {
  const DafCoveredRun(
    this.element,
    this.run,
    this.textSha256, {
    this.source,
    this.reviewedUnrestricted = false,
  });
  final int element, run;
  final String textSha256;
  final DafCoveredSource? source;
  final bool reviewedUnrestricted;
}

/// מפתח: JSON של [tract,page]. [anchored]: עמודים מעוגנים ומקורותיהם;
/// [sources]: מקורות עמודי פורמט 1 שריצותיהם עוד לא נטענו.
class DafSourceCoverage {
  const DafSourceCoverage(
    this.pages, {
    this.anchored = const {},
    this.sources = const {},
  });
  final Map<String, List<DafCoveredRun>> pages;
  final Map<String, List<DafCoveredSource>> anchored;
  final Map<String, List<DafCoveredSource>> sources;
  static String pageKey(String tract, String page) => jsonEncode([tract, page]);
  static String textHash(String text) =>
      sha256.convert(utf8.encode(text)).toString();

  static final _verified = Expando<(DafSourceCoverage, List<DafCoveredRun>)>();
  static final _displayed = Expando<(DafSourceCoverage, List<DafCoveredRun>)>();

  /// רשומות ש-[page] כבר אומת מולן (ב-isolate הקריאה), כדי לא לחשב שוב את חתימות הריצות.
  void remember(DafPage page, List<DafCoveredRun> records) =>
      _verified[page] = (this, List.unmodifiable(records));

  /// משמר את מיפוי הריצות להדגשות אחרי החלת פרופיל התצוגה.
  void rememberDisplay(DafPage raw, DafPage displayed) {
    final verified = _verified[raw];
    if (!identical(raw, displayed) && identical(verified?.$1, this)) {
      _displayed[displayed] = verified;
    }
  }

  List<DafCoveredRun>? highlightRecords(DafPage page) {
    final key = pageKey(page.tract, page.page);
    if (anchored.containsKey(key)) return null;
    final cached = _displayed[page] ?? _verified[page];
    return identical(cached?.$1, this) ? cached!.$2 : pages[key];
  }

  /// המקורות של עמוד [key] בלי לטעון אותו; אינם מאומתים עד [verify].
  Iterable<DafCoveredSource> sourcesOf(String key) =>
      anchored[key] ??
      sources[key] ??
      [for (final run in pages[key] ?? const <DafCoveredRun>[]) ?run.source];

  List<DafCoveredRun> verify(DafPage page) {
    if (_verified[page] case (final coverage, final records)
        when identical(coverage, this)) {
      return records;
    }
    final records = _verify(page);
    _verified[page] = (this, records);
    return records;
  }

  List<DafCoveredRun> _verify(DafPage page) {
    final key = pageKey(page.tract, page.page);
    final records = pages[key];
    if (records == null) {
      final sources = anchored[key];
      if (sources == null) throw StateError('Missing reviewed page coverage');
      return _anchoredRuns(page, sources);
    }
    final expected = <(int, int), DafCoveredRun>{};
    for (final entry in records) {
      if (expected.containsKey((entry.element, entry.run)) ||
          (entry.source == null) == !entry.reviewedUnrestricted) {
        throw StateError('Ambiguous reviewed run coverage');
      }
      final source = entry.source;
      if (source != null && !source._isValid) {
        throw StateError('Invalid covered source');
      }
      expected[(entry.element, entry.run)] = entry;
    }
    for (var e = 0; e < page.elements.length; e++) {
      final runs = page.elements[e].runs;
      for (var r = 0; r < runs.length; r++) {
        if (runs[r].text.isEmpty) continue;
        final entry = expected.remove((e, r));
        if (entry == null || entry.textSha256 != textHash(runs[r].text)) {
          throw StateError('Page text differs from reviewed coverage');
        }
      }
    }
    if (expected.isNotEmpty) throw StateError('Extraneous reviewed coverage');
    return records;
  }

  /// רשומות הריצות של עמוד מעוגן: עוגן — המקור שבטווחו השורה שלו, בלי עוגן — ללא מקור.
  /// יעד ([DafRun.target]) אינו תלות: הוא אינו נבדק מול [sources].
  // חתימת העמוד כוללת את הטקסט ואת העוגנים; חתימות הריצות נגזרות מהטקסט המאומת.
  static List<DafCoveredRun> _anchoredRuns(
    DafPage page,
    List<DafCoveredSource> sources,
  ) {
    final books = <String, int>{};
    for (final (i, source) in sources.indexed) {
      if (!source._isValid) throw StateError('Invalid covered source');
      if (books.putIfAbsent(source.title, () => source.bookId) !=
              source.bookId ||
          sources
              .take(i)
              .any(
                (other) =>
                    other.bookId == source.bookId &&
                    other.firstLine <= source.lastLine &&
                    source.firstLine <= other.lastLine,
              )) {
        throw StateError('Ambiguous covered sources');
      }
    }
    final used = <int>{};
    final records = <DafCoveredRun>[];
    for (final (e, element) in page.elements.indexed) {
      for (final (r, run) in element.runs.indexed) {
        if (run.text.isEmpty) continue;
        DafCoveredSource? covered;
        if (run.source case final anchor?) {
          final address =
              anchor.sourceIndex >= 0 &&
                  anchor.sourceIndex < page.sourceDetails.length
              ? page.sourceDetails[anchor.sourceIndex]
              : null;
          final line = address?.lineIndex;
          final match = sources.indexWhere(
            (source) =>
                line != null &&
                source.title == address!.title &&
                source.firstLine <= line &&
                line <= source.lastLine,
          );
          if (match < 0) throw StateError('Anchored run outside coverage');
          used.add(match);
          covered = sources[match];
        }
        records.add(
          DafCoveredRun(
            e,
            r,
            textHash(run.text),
            source: covered,
            reviewedUnrestricted: covered == null,
          ),
        );
      }
    }
    if (used.length != sources.length) {
      throw StateError('Extraneous reviewed coverage');
    }
    return records;
  }

  /// עמוד מעוגן במסד: ריצה עם טקסט נושאת עוגן או null מפורש, ואחריו אפשר יעד;
  /// ריצה ריקה או של U+0020 בלבד — בלי סיווג. [DafPage.fromJson] אינו דוחה צורות אחרות.
  /// עוגן: `[srcIndex, firstWord, nWords]`, או `[srcIndex, firstWord, nSource, nText]`
  /// כשהדפוס שונה מהמקור (`nSource` 0: תוספת). יעד: אינדקס ב-`srcs`.
  static void requireAnchoredRuns(Map<String, dynamic> json) {
    final srcs = switch (json['srcs']) {
      final List<dynamic> list => list,
      _ => const <dynamic>[],
    };
    Object? address(int index) =>
        index >= 0 && index < srcs.length ? srcs[index] : null;
    bool isLine(int index) => switch (address(index)) {
      {'title': final String title, 'lineIndex': final int line} =>
        title.isNotEmpty && line >= 0,
      _ => false,
    };
    // היעד מזוהה לפי שם הספר והכתובת; מספר השורה הוא רמז, ולכן אינו נדרש.
    bool isTarget(int index) => switch (address(index)) {
      {'title': final String title, 'ref': final String ref} =>
        title.isNotEmpty && ref.isNotEmpty,
      _ => false,
    };
    bool isAnchor(Object? anchor, int words) => switch (anchor) {
      null => true,
      [final int index, final int first, final int n] =>
        first >= 0 && n > 0 && n == words && isLine(index),
      [
        final int index,
        final int first,
        final int nSource,
        final int nText,
      ] =>
        first >= 0 &&
            nSource >= 0 &&
            nText > 0 &&
            nText == words &&
            isLine(index),
      _ => false,
    };
    for (final element in json['els'] as List) {
      for (final run in (element as Map)['runs'] as List) {
        final text = (run as List).first as String;
        final blank = text.codeUnits.every((unit) => unit == 0x20);
        final valid = switch (run) {
          [_, _] => blank,
          [_, _, final Object? anchor] =>
            !blank && isAnchor(anchor, wordRanges(text).length),
          [_, _, final Object? anchor, final int target] =>
            !blank &&
                isAnchor(anchor, wordRanges(text).length) &&
                isTarget(target),
          _ => false,
        };
        if (!valid) throw StateError('Invalid anchored run');
      }
    }
  }
}
