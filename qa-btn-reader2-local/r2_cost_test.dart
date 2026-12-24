import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/divine_names/models/divine_name_spans.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';

void main() {
  test('cost of the per-line comparison', () {
    for (final perLine in [50, 120, 300]) {
      final linksByLine = <int, List<Link>>{
        for (var l = 1; l <= 80; l++)
          l: [
            for (var i = 0; i < perLine; i++)
              Link(heRef: '', index1: l, path2: 'מפרש $i.txt', index2: i + 1,
                  connectionType: 'commentary', anchorStart: i < 22 ? i : null, anchorEnd: i < 22 ? i + 2 : null),
          ],
      };
      final all = [for (final v in linksByLine.values) ...v];
      TextBookLoaded st(Set<String>? shown) => TextBookLoaded(
        book: TextBook(title: 'x'), showLeftPane: false,
        content: List.filled(80, 'a'), fontSize: 18, showSplitView: true,
        activeCommentators: const [], commentatorGroups: const [],
        availableCommentators: const [], links: all, linksByLine: linksByLine,
        tableOfContents: const [], visibleIndices: const [0], searchText: '',
        shownCommentators: shown);
      final a = st({for (var i = 0; i < perLine; i += 2) 'מפרש $i'});
      final b = st({for (var i = 0; i < perLine; i += 3) 'מפרש $i'});
      final d = DivineNameSpans.empty;
      final ms = <double>[];
      for (var rep = 0; rep < 7; rep++) {
        final sw = Stopwatch()..start();
        var n = 0;
        for (var line = 0; line < 80; line++) {
          if (!listEquals(d.spansAt(line), d.spansAt(line)) ||
              !listEquals(a.bodyAnchorLinksAt(line), b.bodyAnchorLinksAt(line))) n++;
        }
        sw.stop();
        ms.add(sw.elapsedMicroseconds / 1000);
        expect(n, 80);
      }
      ms.sort();
      // ignore: avoid_print
      print('80 lines x $perLine links/line (22 anchored, = p90 of שו"ע או"ח): median ${ms[3].toStringAsFixed(2)} ms');
    }
  });
}
