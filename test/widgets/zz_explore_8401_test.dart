import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/misc/progressive_scrolling.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

Widget list(ItemScrollController c, {Widget Function(int)? item}) =>
    ScrollablePositionedList.builder(
      itemScrollController: c,
      itemCount: 100000,
      estimateExtent: (_, width) => 100,
      itemBuilder: (_, i) =>
          SizedBox(height: 100, child: item?.call(i) ?? Text('שורה $i')),
    );

Future<void> hold(WidgetTester t, int frames) async {
  for (var i = 0; i < frames; i++) {
    await t.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  testWidgets(
    'A: stale opposite arrow (pressed while focus elsewhere, KeyUp lost)',
    (t) async {
      final items = ItemScrollController();
      final focus = FocusNode();
      final other = FocusNode();
      await t.pumpWidget(
        MaterialApp(
          home: Column(
            children: [
              Focus(focusNode: other, child: const SizedBox(height: 10)),
              Expanded(
                child: ProgressiveScroll(
                  scrollController: items,
                  focusNode: focus,
                  child: list(items),
                ),
              ),
            ],
          ),
        ),
      );
      other.requestFocus();
      await t.pumpAndSettle();
      // ArrowUp pressed while focus is elsewhere; its KeyUp never arrives (window lost OS focus)
      await t.sendKeyDownEvent(LogicalKeyboardKey.arrowUp);
      focus.requestFocus();
      await t.pumpAndSettle();
      final pos = items.scrollController!.position;
      pos.jumpTo(50000);
      await t.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
      await hold(t, 20);
      await t.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
      await hold(t, 5);
      final a = pos.pixels;
      await hold(t, 60);
      // ignore: avoid_print
      print('A: after release moved ${pos.pixels - a}');
      await t.sendKeyUpEvent(LogicalKeyboardKey.arrowUp);
      focus.dispose();
      other.dispose();
    },
  );

  testWidgets('B: descendant ProgressiveScroll takes focus mid-hold', (
    t,
  ) async {
    final outer = ItemScrollController();
    final inner = ItemScrollController();
    final outerFocus = FocusNode();
    final innerFocus = FocusNode();
    await t.pumpWidget(
      MaterialApp(
        home: ProgressiveScroll(
          scrollController: outer,
          focusNode: outerFocus,
          child: list(
            outer,
            item: (i) => i == 0
                ? ProgressiveScroll(
                    scrollController: inner,
                    focusNode: innerFocus,
                    child: list(inner),
                  )
                : Text('פסקה $i'),
          ),
        ),
      ),
    );
    outerFocus.requestFocus();
    await t.pumpAndSettle();
    final pos = outer.scrollController!.position;
    await t.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    await hold(t, 3);
    innerFocus.requestFocus();
    await hold(t, 3);
    await t.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await hold(t, 5);
    final a = pos.pixels;
    await hold(t, 60);
    // ignore: avoid_print
    print('B: after release outer moved ${pos.pixels - a}');
  });
}
