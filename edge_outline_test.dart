import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/pdf_book/utils/pdf_chapter_outline.dart';
import 'package:otzaria/pdf_book/view/pdf_outlines_screen.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:pdfrx/pdfrx.dart';

class _Ctl extends PdfViewerController {
  @override
  bool get isReady => true;
  @override
  int? get pageNumber => 3;
  @override
  void addListener(VoidCallback listener) {}
  @override
  void removeListener(VoidCallback listener) {}
}

PdfOutlineNode n(String t, int? p) => PdfOutlineNode(
  title: t,
  dest: p == null ? null : PdfDest(p, PdfDestCommand.fit, null),
  children: const [],
);

void main() {
  final cases = <String, List<PdfOutlineNode>>{
    'two on one page': [n('דף א.', 1), n('דף נז:', 2), n('דף נח.', 2), n('דף נח:', 3)],
    'no target': [n('דף א.', 1), n('דף נז:', 2), n('דף נח.', null), n('דף נח:', 3)],
    'same title twice (different page)': [n('דף א.', 1), n('דף נח.', 2), n('דף נח.', 3), n('דף נח:', 4)],
    'gershayim': [n('דף א.', 1), n('דף נ"ח.', 2), n('דף נ״ח:', 3)],
  };
  for (final e in cases.entries) {
    for (final grouped in [false, true]) {
      testWidgets('${e.key} grouped=$grouped', (tester) async {
        final raw = [PdfOutlineNode(title: 'מנחות', dest: PdfDest(1, PdfDestCommand.fit, null), children: e.value)];
        final o = grouped
            ? groupPdfOutlineByChapters(raw, [(title: 'פרק א', page: 1), (title: 'פרק ב', page: 2)])
            : raw;
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: OutlineView(outline: o, controller: _Ctl(), focusNode: FocusNode(), isPaneOpen: true),
          ),
        ));
        await tester.pumpAndSettle();
        // expand everything
        for (var i = 0; i < 3; i++) {
          final st = tester.state(find.byType(OutlineView));
          (st as dynamic);
        }
        final tiles = tester.widgetList<NavTreeTile>(find.byType(NavTreeTile)).map((t) => t.title).toList();
        // ignore: avoid_print
        print('${e.key} grouped=$grouped: $tiles');
        expect(tester.takeException(), isNull);
      });
    }
  }
}
