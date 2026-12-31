import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/smart_text/render_settings.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:otzaria/widgets/misc/app_menu_exports.dart';

int _count(SemanticsNode n) {
  var c = 1;
  n.visitChildren((ch) { c += _count(ch); return true; });
  return c;
}

void main() {
  testWidgets('cost: 20000 lines, every 20th a heading', (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    final handle = tester.ensureSemantics();
    final controller = ScrollController();
    String line(int i) => i % 20 == 0
        ? '<h${1 + (i ~/ 20) % 3}>פרק $i</h${1 + (i ~/ 20) % 3}>'
        : 'שורה $i והיה כי <b>יבוא</b> הדבר אשר דיבר משה אל כל ישראל בעבר הירדן';
    await tester.pumpWidget(MaterialApp(home: Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(body: ListView.builder(
        controller: controller,
        itemCount: 20000,
        itemBuilder: (_, i) => AppContextMenuRegion(menuBuilder: (_, _) => const [], child: SmartTextWidget(text: line(i),
          settings: const RenderSettings(fontSize: 20))),
      )),
    )));
    await tester.pumpAndSettle();
    final root = tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!;
    final nodes0 = _count(root);
    final sw = Stopwatch()..start();
    var frames = 0;
    for (var k = 0; k < 200; k++) {
      controller.jumpTo(controller.offset + 700);
      await tester.pump();
      frames++;
    }
    sw.stop();
    final nodes1 = _count(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);
    var headers = 0;
    void visit(SemanticsNode n) {
      if (n.getSemanticsData().flagsCollection.isHeader) headers++;
      n.visitChildren((c) { visit(c); return true; });
    }
    visit(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);
    // ignore: avoid_print
    print('COST nodes_top=$nodes0 nodes_after_scroll=$nodes1 headers_visible=$headers frames=$frames ms_total=${sw.elapsedMilliseconds} ms_per_frame=${(sw.elapsedMicroseconds / frames / 1000).toStringAsFixed(2)}');
    handle.dispose();
  });
}
