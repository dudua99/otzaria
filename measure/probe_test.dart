import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_search/otzaria_text.dart' as se;

void main() {
  test('fuzzy pattern cost', () {
    final rnd = Random(1);
    const letters = 'אבגדהוזחטיכלמנסעפצקרשת';
    String w(int n) => String.fromCharCodes(List.generate(n, (_) => letters.codeUnitAt(rnd.nextInt(letters.length))));
    const query = 'אמר רבי יוחנן משום רבי שמעון';
    final tokens = se.fuzzyIndexHighlightTokens(query)!;
    for (final n in [1000, 5000, 20000, 50000]) {
      final terms = [for (final _ in tokens) [for (var i = 0; i < n; i++) w(3 + rnd.nextInt(4))]];
      final sw = Stopwatch()..start();
      final p = se.generateIndexFuzzyHighlightPattern(query: query, perTokenTerms: terms);
      print('n=$n ms=${sw.elapsedMilliseconds} len=${p?.combinedPattern.length}');
    }
  });
}
