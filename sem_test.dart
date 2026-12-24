import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart';

MenuPresentation _presentation() => MenuPresentation(
  metrics: AppMenuMetrics.create(compactMenus: false),
  borderRadius: BorderRadius.circular(8),
  iconBuilder: (context, icon, size, color, mirrorForRtl) =>
      Icon(icon, size: size, color: color),
  selectedMarkBuilder: (context, size, color) => const Text('✓'),
  submenuArrowBuilder: (context, openToRight, size, color) =>
      Text(openToRight ? '›' : '‹'),
  downArrowBuilder: (context, size, color) => const Text('⌄'),
);

void main() {
  testWidgets('sem', (tester) async {
    final handle = tester.ensureSemantics();
    final key = GlobalKey<ContextMenuRegionState>();
    await tester.pumpWidget(MaterialApp(home: Directionality(textDirection: TextDirection.rtl, child: Scaffold(body: ContextMenuRegion(
      key: key, presentation: _presentation(), registerEscape: (_) => () {},
      menuBuilder: (_, _) => [AppContextMenuEntry(label: 'קישורים', childrenBuilder: () => [
        for (var i = 0; i < 300; i++) AppContextMenuEntry(label: 'קישור $i', enabled: i != 250 + 1, onTap: () {}),
      ])],
      child: const SizedBox.expand())))));
    await key.currentState!.openMenuAt(const Offset(600, 100));
    await tester.pumpAndSettle();
    await tester.tap(find.text('קישורים'));
    await tester.pumpAndSettle();
    for (final i in [1, 250, 251]) {
      final node = tester.getSemantics(find.text('קישור $i', skipOffstage: false));
      final d = node.getSemanticsData();
      // ignore: avoid_print
      print('ROW $i ${node.toString().replaceAll(RegExp(r'SemanticsNode#\d+|Rect.fromLTRB[^)]*\)'), '')} actions=${d.actions} hidden=${node.isInvisible} rect=${d.rect.size}');
    }
    var n = 0;
    void visit(SemanticsNode node) { if (node.label.startsWith('קישור ')) n++; node.visitChildren((c) { visit(c); return true; }); }
    visit(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);
    // ignore: avoid_print
    print('LABELLED NODES $n');
    handle.dispose();
  });
}
