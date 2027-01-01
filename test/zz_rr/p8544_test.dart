import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/lists/scroll_position_reanchor.dart';
import 'package:otzaria/widgets/misc/smooth_wheel_scroll.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

Widget _app(double width, ItemScrollController c, ItemPositionsListener l,
        {int? preferred = 55, bool wheel = false, bool scrollbar = false}) =>
    MaterialApp(
      home: Center(
        child: AnimatedContainer(
          width: width,
          height: 400,
          duration: const Duration(milliseconds: 300),
          child: LayoutBuilder(builder: (context, cons) {
            Widget list = ScrollablePositionedList.builder(
              initialScrollIndex: 50,
              itemCount: 400,
              itemScrollController: c,
              itemPositionsListener: l,
              itemBuilder: (context, i) => SizedBox(
                  height: 30 * (600 / cons.maxWidth), child: Text('p $i')),
            );
            Widget anchored = ScrollPositionReanchor(
                preferredIndex: preferred,
                scrollController: c,
                positionsListener: l,
                child: list);
            if (wheel) anchored = SmoothWheelScroll(child: anchored);
            return anchored;
          }),
        ),
      ),
    );

int _top(ItemPositionsListener l) {
  final v = l.itemPositions.value
      .where((p) => p.itemLeadingEdge >= 0 && p.itemLeadingEdge <= 1)
      .toList()
    ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
  return v.first.index;
}

void main() {
  for (final preferred in [55, null]) {
    testWidgets('animated scrollTo far with selected=$preferred, then open pane',
        (t) async {
      final c = ItemScrollController();
      final l = ItemPositionsListener.create();
      await t.pumpWidget(_app(600, c, l, preferred: preferred));
      await t.pumpAndSettle();
      c.scrollTo(index: 260, duration: const Duration(milliseconds: 400));
      await t.pumpAndSettle();
      await t.pump(const Duration(seconds: 1));
      final before = _top(l);
      await t.pumpWidget(_app(400, c, l, preferred: preferred));
      await t.pumpAndSettle();
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
      final after = _top(l);
      print('scrollTo preferred=$preferred before=$before after=$after');
      expect((after - before).abs(), lessThanOrEqualTo(2));
    });

    testWidgets('smooth wheel far with selected=$preferred, open pane right '
        'after the last notch', (t) async {
      final c = ItemScrollController();
      final l = ItemPositionsListener.create();
      await t.pumpWidget(_app(600, c, l, preferred: preferred, wheel: true));
      await t.pumpAndSettle();
      final center = t.getCenter(find.byType(ScrollablePositionedList));
      final p = TestPointer(1, PointerDeviceKind.mouse)..hover(center);
      for (var i = 0; i < 60; i++) {
        await t.sendEventToBinding(p.scroll(const Offset(0, 120)));
        await t.pump(const Duration(milliseconds: 8));
      }
      // the pane opens while the smooth animation is still running
      await t.pumpWidget(_app(400, c, l, preferred: preferred, wheel: true));
      await t.pumpAndSettle();
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
      final mid = _top(l);
      // reference: same wheel then rest, then pane
      print('wheel preferred=$preferred top after pane=$mid');
      expect(mid, greaterThan(100));
    });
  }
}
