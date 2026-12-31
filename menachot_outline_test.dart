import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/pdf_book/utils/pdf_chapter_outline.dart';
import 'package:otzaria/pdf_book/view/pdf_outlines_screen.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:pdfrx/pdfrx.dart';

import 'menachot_data.dart';

class _Ctl extends PdfViewerController {
  _Ctl(this.page);
  int page;
  @override
  bool get isReady => true;
  @override
  int? get pageNumber => page;
  @override
  void addListener(VoidCallback listener) {}
  @override
  void removeListener(VoidCallback listener) {}
}

PdfOutlineNode n(String t, int p, [List<PdfOutlineNode> c = const []]) =>
    PdfOutlineNode(title: t, dest: PdfDest(p, PdfDestCommand.fit, null), children: c);

List<PdfOutlineNode> raw() => [
  n('מנחות', 1, [for (final r in menachotRows) n(r.$1, r.$2)]),
];

void main() {
  test('grouping keeps every row', () {
    final g = groupPdfOutlineByChapters(raw(), [
      for (final c in menachotChapters) (title: c.$1, page: c.$2),
    ]);
    final titles = <String>[];
    void walk(List<PdfOutlineNode> ns, int l) {
      for (final x in ns) {
        titles.add('${'  ' * l}${x.title} ${x.dest?.pageNumber}');
        walk(x.children, l + 1);
      }
    }

    walk(g, 0);
    // ignore: avoid_print
    print(titles.where((t) => t.contains('נ') || !t.contains('דף')).join('\n'));
    for (final q in ['נח', 'נח.', 'דף נח', 'דף נח.', 'נח:']) {
      final r = filterPdfOutline(flattenPdfOutlineForSearch(g), q);
      // ignore: avoid_print
      print('$q -> ${r.map((e) => e.node.title).toList()}');
    }
  });

  for (final page in [1, 111, 113, 114, 115]) {
    testWidgets('visible rows page $page', (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 4000));
      final g = groupPdfOutlineByChapters(raw(), [
        for (final c in menachotChapters) (title: c.$1, page: c.$2),
      ]);
      final focus = FocusNode();
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: OutlineView(
                outline: g,
                controller: _Ctl(page),
                focusNode: focus,
                isPaneOpen: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final tiles = tester
          .widgetList<NavTreeTile>(find.byType(NavTreeTile, skipOffstage: false))
          .map((t) => t.title)
          .toList();
      // ignore: avoid_print
      print('page $page: ${tiles.length} ${tiles.join(' | ')}');
    });
  }
}
