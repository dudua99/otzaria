import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

final _track = find.byKey(ScrollablePositionedListScrollbar.trackKey);
final _thumb = find.byKey(ScrollablePositionedListScrollbar.thumbKey);

class _Fx {
  final item = ItemScrollController();
  final pixels = ScrollController(keepScrollOffset: false);
  final mode = ValueNotifier(0);
}

double _h(int mode, int index, int anchor) {
  if (mode == 0 || index == anchor) return 100;
  switch (mode) {
    case 1: // shrink around anchor (review case)
      return index < anchor ? 8 : 12;
    case 2: // grow around anchor
      return index < anchor ? 260 : 300;
    case 3: // shrink above, grow below
      return index < anchor ? 10 : 400;
    default: // grow above, shrink below
      return index < anchor ? 400 : 10;
  }
}

Future<_Fx> _pump(
  WidgetTester tester, {
  bool reverse = false,
  bool separated = false,
  int count = 100,
}) async {
  tester.view.physicalSize = const Size(800, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final fx = _Fx();
  addTearDown(fx.pixels.dispose);
  addTearDown(fx.mode.dispose);
  const anchor = 50;
  Widget row(BuildContext _, int index) => ValueListenableBuilder<int>(
    valueListenable: fx.mode,
    builder: (_, m, _) =>
        SizedBox(height: _h(m, index, anchor), child: Text('$index')),
  );
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ScrollablePositionedListScrollbar(
          scrollController: fx.item,
          itemCount: count,
          child: separated
              ? ScrollablePositionedList.separated(
                  itemScrollController: fx.item,
                  scrollController: fx.pixels,
                  itemCount: count,
                  reverse: reverse,
                  itemBuilder: row,
                  separatorBuilder: (_, _) => const SizedBox(height: 4),
                )
              : ScrollablePositionedList.builder(
                  itemScrollController: fx.item,
                  scrollController: fx.pixels,
                  itemCount: count,
                  reverse: reverse,
                  itemBuilder: row,
                ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  fx.item.jumpTo(index: anchor);
  await tester.pumpAndSettle();
  return fx;
}

/// progress in track coordinates (top=0) like the widget.
double _phys(ScrollPosition p) {
  final r = p.maxScrollExtent - p.minScrollExtent;
  final v = r > 0 ? ((p.pixels - p.minScrollExtent) / r).clamp(0.0, 1.0) : 0.0;
  return p.axisDirection == AxisDirection.up ? 1 - v : v;
}

Future<void> _walk(
  WidgetTester tester,
  _Fx fx,
  List<double> steps, {
  bool wheel = false,
}) async {
  var top = tester.getRect(_thumb).top;
  var phys = _phys(fx.pixels.position);
  var i = 0;
  for (final s in steps) {
    final px0 = fx.pixels.position.pixels;
    if (wheel) {
      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: const Offset(400, 300),
          scrollDelta: Offset(0, s),
        ),
      );
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 16));
    } else {
      final p = fx.pixels.position;
      fx.pixels.jumpTo(
        (p.pixels + s).clamp(p.minScrollExtent, p.maxScrollExtent),
      );
      await tester.pumpAndSettle();
    }
    final nowTop = tester.getRect(_thumb).top;
    final nowPhys = _phys(fx.pixels.position);
    // direction of motion in track coordinates
    final up = fx.pixels.position.axisDirection == AxisDirection.up;
    final dp = fx.pixels.position.pixels - px0;
    final d = up ? -dp : dp;
    if (d > 1e-9) {
      expect(nowTop, greaterThanOrEqualTo(top - 0.5), reason: 'step $i +');
    } else if (d < -1e-9) {
      expect(nowTop, lessThanOrEqualTo(top + 0.5), reason: 'step $i -');
    }
    top = nowTop;
    phys = nowPhys;
    i++;
  }
}

void main() {
  for (final reverse in [false, true]) {
    for (final separated in [false, true]) {
      for (final mode in [1, 2, 3, 4]) {
        testWidgets('QA direction mode=$mode reverse=$reverse sep=$separated', (
          tester,
        ) async {
          final fx = await _pump(
            tester,
            reverse: reverse,
            separated: separated,
          );
          final before = tester.getRect(_thumb).top;
          fx.mode.value = mode;
          await tester.pumpAndSettle();
          final track = tester.getRect(_track);
          final thumb = tester.getRect(_thumb);
          // estimate-only change: top kept unless clamped at bottom
          final ph = _phys(fx.pixels.position);
          if (thumb.bottom < track.bottom - 0.01 && ph > 0 && ph < 1) {
            expect(thumb.top, closeTo(before, 0.01));
          }
          // zig-zag then long runs both ways
          await _walk(tester, fx, [10, -10, 10, 10, -10, -10, 25, -40, 5]);
          await _walk(tester, fx, List.filled(30, 37.0));
          await _walk(tester, fx, List.filled(30, -53.0));
          await _walk(tester, fx, [120, -120, 120, -120], wheel: true);
          // ends -> physical
          final p = fx.pixels.position;
          fx.pixels.jumpTo(p.maxScrollExtent);
          await tester.pumpAndSettle();
          final r = tester.getRect(_track);
          final t = tester.getRect(_thumb);
          final atEnd = p.axisDirection == AxisDirection.up
              ? t.top - r.top
              : r.bottom - t.bottom;
          expect(atEnd, closeTo(0, 0.01));
          fx.pixels.jumpTo(p.minScrollExtent);
          await tester.pumpAndSettle();
          final t2 = tester.getRect(_thumb);
          final atStart = p.axisDirection == AxisDirection.up
              ? r.bottom - t2.bottom
              : t2.top - r.top;
          expect(atStart, closeTo(0, 0.01));
        });
      }
    }
  }

  testWidgets('QA pinned thumb: drag down still reaches the end', (
    tester,
  ) async {
    final fx = await _pump(tester);
    fx.mode.value = 1;
    await tester.pumpAndSettle();
    final track = tester.getRect(_track);
    expect(tester.getRect(_thumb).bottom, closeTo(track.bottom, 0.01));
    final p = fx.pixels.position;
    expect(p.pixels, lessThan(p.maxScrollExtent - 50));
    final g = await tester.startGesture(
      tester.getRect(_thumb).center,
      kind: PointerDeviceKind.mouse,
    );
    for (var i = 0; i < 400 && p.pixels < p.maxScrollExtent; i++) {
      await g.moveBy(const Offset(0, 3));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await g.up();
    await tester.pumpAndSettle();
    expect(p.pixels, closeTo(p.maxScrollExtent, 0.01));
  });

  testWidgets('QA tap track then wheel in same frame: no reversal', (
    tester,
  ) async {
    final fx = await _pump(tester);
    fx.mode.value = 3;
    await tester.pumpAndSettle();
    final track = tester.getRect(_track);
    await tester.tapAt(Offset(track.center.dx, track.top + track.height * 0.3));
    await tester.sendEventToBinding(
      const PointerScrollEvent(
        position: Offset(400, 300),
        scrollDelta: Offset(0, 120),
      ),
    );
    await tester.pumpAndSettle();
    await _walk(tester, fx, List.filled(10, 30.0));
    await _walk(tester, fx, List.filled(10, -30.0));
    expect(math.max(0, 1), 1);
  });
}
