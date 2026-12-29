import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';

import '../../support/search_engine_test_init.dart';
import 'literal_pattern_test_helper.dart';

/// QA ל-issue #8405: החלון הוא רצף אחד מתוך כל ההופעות, גם כשיש כמה הופעות
/// בשורה, וכשהשורה הפתוחה לפני הטווח או בתוך 500 הראשונות אין שינוי.
Future<void> main() async {
  await tryInitSearchEngine();
  tearDown(resetSectionSearchWorkerForTesting);

  // שורה i מכילה i % 4 הופעות של "שמע" (0..3).
  final content = [
    for (var i = 0; i < 5000; i++)
      'שורה $i ${List.filled(i % 4, 'שמע').join(' ')}',
  ];
  final all = [
    for (var i = 0; i < content.length; i++)
      for (var k = 0; k < i % 4; k++) i,
  ];

  Future<(List<int>, bool?, bool?)> run({
    int? anchor,
    ({int start, int? end})? range,
  }) async {
    bool? truncated;
    bool? skipped;
    final results = await searchInContent(
      content: content,
      query: 'שמע',
      patternSource: literalPatternSource('שמע'),
      range: range,
      anchorLine: anchor,
      onTruncated: (t) => truncated = t,
      onSkippedBefore: (s) => skipped = s,
    );
    return ([for (final r in results) r.index], truncated, skipped);
  }

  test('כמה הופעות בשורה: רצף רציף של 1000, חצי לפני השורה הפתוחה', () async {
    const anchor = 3001;
    final (lines, truncated, skipped) = await run(anchor: anchor);
    expect(lines.length, 1000);
    // רצף אחד מתוך הרשימה המלאה (השורה הראשונה יכולה להיחתך באמצע).
    final starts = [
      for (var i = 0; i + 1000 <= all.length; i++)
        if (all[i] == lines.first) i,
    ];
    expect(
      starts.any((i) => listEquals(all.sublist(i, i + 1000), lines)),
      isTrue,
    );
    expect(lines.where((l) => l < anchor).length, 500);
    expect(truncated, isTrue);
    expect(skipped, isTrue);
  });

  test(
    'השורה הפתוחה בתוך 500 ההופעות הראשונות: 1000 הראשונות, בלי דילוג',
    () async {
      final (lines, truncated, skipped) = await run(anchor: 200);
      expect(lines, all.sublist(0, 1000));
      expect(truncated, isTrue);
      expect(skipped, isFalse);
    },
  );

  test('שורה פתוחה לפני תחילת הטווח: 1000 הראשונות שבטווח', () async {
    final (lines, _, skipped) = await run(
      anchor: 10,
      range: (start: 2000, end: null),
    );
    final from = all.indexWhere((l) => l >= 2000);
    expect(lines, all.sublist(from, from + 1000));
    expect(skipped, isFalse);
  });

  test('פחות מ-500 הופעות אחרי השורה הפתוחה: עד האחרונה, השאר לפניה', () async {
    final (lines, _, skipped) = await run(
      anchor: 1400,
      range: (start: 0, end: 1700),
    );
    final inRange = all.where((l) => l < 1700).toList();
    final after = inRange.where((l) => l >= 1400).length;
    expect(after, lessThan(500));
    expect(lines, inRange.sublist(inRange.length - 1000));
    expect(lines.where((l) => l < 1400).length, 1000 - after);
    expect(skipped, isTrue);
  });

  test('בלי שורה פתוחה: ההתנהגות הישנה', () async {
    final (lines, truncated, skipped) = await run();
    expect(lines, all.sublist(0, 1000));
    expect(truncated, isTrue);
    expect(skipped, isFalse);
  });
}
