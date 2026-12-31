import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_search/otzaria_text.dart' as se;

void main() {
  test('library-shaped term lists', () {
    final m = jsonDecode(File('/root/vocab/lists.json').readAsStringSync()) as Map<String, dynamic>;
    for (final e in m.entries) {
      final per = [for (final l in e.value as List) (l as List).cast<String>()];
      final sw = Stopwatch()..start();
      se.generateIndexFuzzyHighlightPattern(query: e.key, perTokenTerms: per);
      print('LIST "${e.key}" ${[for (final p in per) p.length]} ms=${sw.elapsedMilliseconds}');
    }
  });
}
