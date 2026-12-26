import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

void main() {
  testWidgets('QA cost: computeItemPositions calls per wheel tick', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final item = ItemScrollController();
    final pixels = ScrollController(keepScrollOffset: false);
    addTearDown(pixels.dispose);
    var metrics = 0;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body:
      NotificationListener<ScrollMetricsNotification>(
        onNotification: (n) { if (n.depth == 0) metrics++; return false; },
        child: ScrollablePositionedListScrollbar(scrollController: item, itemCount: 4000,
          child: ScrollablePositionedList.builder(itemScrollController: item, scrollController: pixels,
            itemCount: 4000, initialScrollIndex: 2000,
            itemBuilder: (_, i) => SizedBox(height: 20.0 + (i * 7919 % 23) * 9, child: Text('$i'))))))));
    await tester.pumpAndSettle();
    metrics = 0;
    for (var t = 0; t < 50; t++) {
      pixels.jumpTo(pixels.offset + 120);
      await tester.pump();
    }
    final perTick = metrics / 50;
    final sw = Stopwatch()..start();
    for (var k = 0; k < 2000; k++) { item.listController!.computeItemPositions(); }
    sw.stop();
    // ignore: avoid_print
    print('QA-COST metrics/tick=$perTick children=${item.listController!.computeItemPositions()!.length} us/call=${sw.elapsedMicroseconds / 2000}');
  });
}
