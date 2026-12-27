import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:positioned_sliver_list/positioned_list.dart";

/// Items are 100 px high but estimated at 40 px, so every newly measured item
/// above the visible one corrects the scroll pixels.
Widget _host(ItemScrollController controller, {int? initialIndex}) =>
    MaterialApp(
      home: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: 300,
          height: 600,
          child: ScrollablePositionedList.builder(
            itemScrollController: controller,
            itemCount: 1000,
            initialScrollIndex: initialIndex ?? 0,
            estimateExtent: (_, _) => 40,
            itemBuilder: (_, index) =>
                SizedBox(height: 100, child: Text("$index")),
          ),
        ),
      ),
    );

void main() {
  testWidgets("counts the layouts of a requested jump", (tester) async {
    final controller = ItemScrollController();
    await tester.pumpWidget(_host(controller));
    final list = controller.listController!;
    final before = list.targetLayouts;

    controller.jumpTo(index: 500);
    await tester.pump();

    expect(controller.anchor!.index, 500);
    expect(list.targetLayouts, greaterThan(before));
  });

  testWidgets("counts the initial index", (tester) async {
    final controller = ItemScrollController();
    await tester.pumpWidget(_host(controller, initialIndex: 500));

    expect(controller.anchor!.index, 500);
    expect(controller.listController!.targetLayouts, greaterThan(0));
  });

  testWidgets("estimate corrections and scrolling are not counted", (
    tester,
  ) async {
    final controller = ItemScrollController();
    await tester.pumpWidget(_host(controller, initialIndex: 500));
    final list = controller.listController!;
    final position = controller.scrollController!.position;
    final count = list.targetLayouts;

    // Scrolling up measures items above the anchor and corrects the pixels.
    var corrected = false;
    for (var step = 0; step < 20; step++) {
      final pixels = position.pixels;
      position.jumpTo(pixels - 50);
      await tester.pump();
      if ((position.pixels - (pixels - 50)).abs() > 0.5) corrected = true;
    }
    for (var step = 0; step < 5; step++) {
      position.jumpTo(position.pixels + 30);
      await tester.pump();
    }

    expect(corrected, isTrue);
    expect(list.targetLayouts, count);
  });

  testWidgets("a jump canceled before layout is not counted", (tester) async {
    final controller = ItemScrollController();
    await tester.pumpWidget(_host(controller));
    final list = controller.listController!;
    final count = list.targetLayouts;

    controller.jumpTo(index: 500);
    list.cancelPositioning();
    await tester.pump();

    expect(controller.anchor!.index, 0);
    expect(list.targetLayouts, count);
  });

  testWidgets("a jump to the current position is not counted", (tester) async {
    final controller = ItemScrollController();
    await tester.pumpWidget(_host(controller, initialIndex: 500));
    await tester.pumpAndSettle();
    final list = controller.listController!;
    final position = controller.scrollController!.position;
    final pixels = position.pixels;
    final count = list.targetLayouts;

    controller.restoreAnchor(controller.anchor!);
    await tester.pump();

    expect(position.pixels, pixels);
    expect(list.targetLayouts, count);
  });
}
