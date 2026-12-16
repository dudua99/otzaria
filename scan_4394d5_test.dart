import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
int devIndex(String title) { var hash = 0x811c9dc5; for (final rune in title.runes) { hash = ((hash ^ rune) * 0x01000193) & 0xffffffff; } return hash % 14; }
void main() {
  for (final dev in [true, false]) test('scan dev=$dev', () {
    final tag = dev ? 'DEV' : 'NOW';
    final byBase = <String, int>{};
    final pairs = <String, int>{};
    var total = 0;
    for (final row in File('/tmp/colines.tsv').readAsLinesSync()) {
      final f = row.split('\t');
      final titles = f[2].split('|');
      final seen = <int, String>{};
      var bad = false;
      for (final t in titles) {
        final i = dev ? devIndex(t) : linkAnchorStyleIndexFor(t);
        final prev = seen[i];
        if (prev != null) {
          final unified = prev.startsWith('נתיבות המשפט,') && t.startsWith('נתיבות המשפט,');
          if (!unified) { bad = true; final k = '${f[0]}: $prev = $t'; pairs[k] = (pairs[k] ?? 0) + 1; }
        } else { seen[i] = t; }
      }
      if (bad) { total++; byBase[f[0]] = (byBase[f[0]] ?? 0) + 1; }
    }
    print('$tag TOTAL\t$total');
    for (final e in byBase.entries) print('$tag BASE\t${e.value}\t${e.key}');
    for (final e in pairs.entries) print('$tag PAIR\t${e.value}\t${e.key}');
  });
}
