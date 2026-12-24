import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';

/// שעון של הבדיקה: הזמן מתקדם רק כשהבדיקה מקדמת אותו.
class _TestClock implements Stopwatch {
  int micros = 0;

  @override
  int get elapsedMicroseconds => micros;
  @override
  int get elapsedMilliseconds => micros ~/ 1000;
  @override
  int get elapsedTicks => micros;
  @override
  Duration get elapsed => Duration(microseconds: micros);
  @override
  int get frequency => 1000000;
  @override
  bool get isRunning => true;
  @override
  void start() {}
  @override
  void stop() {}
  @override
  void reset() => micros = 0;
}

/// סריקה ב-isolate הראשי (רג'קס בספר, גיבוי ליטרלי): הפסקה לפריים לפי זמן
/// העבודה, לא כל 128 שורות. מספר ההפסקות נספר בקריאות ל-isCurrent.
void main() {
  final book = [for (var i = 0; i < 1000; i++) 'ויאמר משה $i'];

  Iterable<({int start, int end})> findMoshe(String line) {
    final at = line.indexOf('משה');
    return at < 0 ? const [] : [(start: at, end: at + 3)];
  }

  test('שורות זולות: 1,000 שורות בלי הפסקה אחת (במקום 7)', () async {
    var checks = 0;
    final found = await searchMatchesInContent(
      content: book,
      query: 'משה',
      findMatches: findMoshe,
      isCurrent: () {
        checks++;
        return true;
      },
      sliceClock: _TestClock(),
    );
    expect(found!.results, hasLength(1000));
    // הבדיקה האחת היא זו שבסוף הסריקה.
    expect(checks, 1);
  });

  test('שורה של אלפית שנייה: הפסקה אחרי כל 8 שורות', () async {
    final clock = _TestClock();
    var checks = 0;
    final found = await searchMatchesInContent(
      content: book,
      query: 'משה',
      findMatches: (line) {
        clock.micros += 1000;
        return findMoshe(line);
      },
      isCurrent: () {
        checks++;
        return true;
      },
      sliceClock: clock,
    );
    expect(found!.results, hasLength(1000));
    // הפסקות בשורות 8, 16, ..., 992 ועוד הבדיקה שבסוף.
    expect(checks, 124 + 1);
  });

  test('חיפוש שהוחלף מחזיר null גם בלי הפסקה', () async {
    final found = await searchMatchesInContent(
      content: book.sublist(0, 20),
      query: 'משה',
      findMatches: findMoshe,
      isCurrent: () => false,
      sliceClock: _TestClock(),
    );
    expect(found, isNull);
  });

  test('התוצאות זהות בכל חלוקה לפרוסות', () async {
    Future<List<String>> run(int microsPerLine) async {
      final clock = _TestClock();
      final found = await searchMatchesInContent(
        content: ['<h2>פרק א</h2>', ...book.sublist(0, 300)],
        query: 'משה',
        findMatches: (line) {
          clock.micros += microsPerLine;
          return findMoshe(line);
        },
        range: (start: 5, end: 250),
        sliceClock: clock,
      );
      return [
        for (final r in found!.results)
          '${r.index}|${r.matchOffset}|${r.address}|${r.snippet}',
      ];
    }

    final once = await run(0);
    expect(once, hasLength(245));
    expect(await run(1000), once);
    expect(await run(9000), once);
  });
}
