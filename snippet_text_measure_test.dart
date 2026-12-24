// local measurement, never committed
import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/semantic_search/models/semantic_feedback_snapshots.dart';

void main() {
  test('semanticSnippetText per page of 30', () {
    final s = (jsonDecode(File('/root/w/h/snippets.json').readAsStringSync()) as List).cast<String>();
    for (final h in s) { semanticSnippetText(h); } // warm JIT
    final pages = <int>[];
    for (var r = 0; r < 10; r++) {
      final sw = Stopwatch()..start();
      for (var i = 0; i < 30; i++) { semanticSnippetText(s[(r * 30 + i) % s.length]); }
      pages.add(sw.elapsedMicroseconds);
    }
    pages.sort();
    // ignore: avoid_print
    print('RESULT page30_us median=${pages[5]} min=${pages.first} max=${pages.last}');
  });
}
