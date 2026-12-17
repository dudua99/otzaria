// Local tool (not in CI): global collision scan. Input: scan_4394f.sql output (TSV) in /tmp/colines.tsv. Result on eee79591b: SCAN TOTAL 0 (18,364 lines).
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
void main() {
  test('scan', () {
    final byBase = <String, int>{};
    final pairs = <String, int>{};
    var total = 0;
    for (final row in File('/tmp/colines.tsv').readAsLinesSync()) {
      final f = row.split('\t');
      final titles = f[2].split('|');
      final seen = <int, String>{};
      var bad = false;
      for (final t in titles) {
        final i = linkAnchorStyleIndexFor(t);
        final prev = seen[i];
        if (prev != null) {
          final unified = prev.startsWith('נתיבות המשפט,') && t.startsWith('נתיבות המשפט,');
          if (!unified) { bad = true; final k = '${f[0]}: $prev = $t'; pairs[k] = (pairs[k] ?? 0) + 1; }
        } else { seen[i] = t; }
      }
      if (bad) { total++; byBase[f[0]] = (byBase[f[0]] ?? 0) + 1; }
    }
    print('SCAN TOTAL\t$total');
    for (final e in byBase.entries) print('SCAN BASE\t${e.value}\t${e.key}');
    for (final e in pairs.entries) print('SCAN PAIR\t${e.value}\t${e.key}');
  });
}
