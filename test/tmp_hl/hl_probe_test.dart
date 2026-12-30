import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/utils/literal_search_pattern.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';

void main() {
  test('probe', () {
    const line = 'ושוטה דהיינו שהוא יוצא';
    final p = buildLiteralPattern('יין', wholeWord: false);
    // ignore: avoid_print
    print('literal source=${p?.source} matches=${p?.regExp.allMatches(line).map((m) => m[0]).toList()}');
    final spans = <String>[];
    highLight(line, 'יין', partialWordMatch: true, visit: (s, e, _) => spans.add(line.substring(s, e)));
    // ignore: avoid_print
    print('highlight partial=$spans');
    final spans2 = <String>[];
    highLight('ועיין שם', 'יין', partialWordMatch: true, visit: (s, e, _) => spans2.add('ועיין שם'.substring(s, e)));
    // ignore: avoid_print
    print('highlight control=$spans2');
  });
}
