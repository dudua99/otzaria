// Local tool (not in CI): prints the marker style of every Shulchan Aruch / Tur commentator. Input: sa_comm_4394f.sql output in /root/sa_comm.txt.
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/book_common/utils/link_anchor_variants.dart';

void main() {
  test('table', () {
    for (final row in File('/root/sa_comm.txt').readAsLinesSync()) {
      final f = row.split(' | ');
      final hidden = linkAnchorHiddenOnBase(f[0], f[1]);
      final v = kLinkAnchorVariants[linkAnchorStyleIndexFor(f[1])];
      print('ROW\t${f[0]}\t${f[1]}\t${f[2]}\t${v.tier.name}\t${v.delimiter.wrap('א')}\t${v.square ? 'מרובע' : 'רש"י'}\t${v.bold ? 'B' : ''}\t${hidden ? 'HIDDEN' : ''}');
    }
  });
}
