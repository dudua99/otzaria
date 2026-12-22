import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

double h(int i) => i % 3 == 0 ? 2500 : 60;

Future<void> pan(WidgetTester tester, double total, int n, int stepMs) async {
  final p = TestPointer(2, PointerDeviceKind.trackpad);
  final c = tester.getCenter(find.byType(Scrollable).first);
  await tester.sendEventToBinding(p.panZoomStart(c));
  var acc = 0.0;
  for (var i = 1; i <= n; i++) {
    acc = -total * i / n;
    await tester.pump(Duration(milliseconds: stepMs));
    await tester.sendEventToBinding(p.panZoomUpdate(c, pan: Offset(0, acc), timeStamp: Duration(milliseconds: stepMs * i)));
  }
  await tester.sendEventToBinding(p.panZoomEnd(timeStamp: Duration(milliseconds: stepMs * n + 1)));
}

void main() {
  for (final cfg in [[150.0, 10, 15], [300.0, 10, 15], [300.0, 3, 50], [100.0, 2, 8]]) {
    testWidgets('listview $cfg', (tester) async {
      final ctl = ScrollController();
      await tester.pumpWidget(MaterialApp(home: ListView.builder(controller: ctl, itemCount: 2000, itemBuilder: (_, i) => SizedBox(height: h(i)))));
      await tester.pump();
      await pan(tester, cfg[0] as double, cfg[1] as int, cfg[2] as int);
      final atLift = ctl.offset;
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('ListView $cfg: atLift=${atLift.toStringAsFixed(0)} final=${ctl.offset.toStringAsFixed(0)}');
    });
    testWidgets('spl $cfg', (tester) async {
      final pos = ItemPositionsListener.create();
      await tester.pumpWidget(MaterialApp(home: ScrollablePositionedList.builder(itemPositionsListener: pos, itemCount: 2000, itemBuilder: (_, i) => SizedBox(height: h(i)))));
      await tester.pump();
      double off() { final f = pos.itemPositions.value.reduce((a, b) => a.index < b.index ? a : b); var s = 0.0; for (var i = 0; i < f.index; i++) { s += h(i);} return s - f.itemLeadingEdge * 600; }
      await pan(tester, cfg[0] as double, cfg[1] as int, cfg[2] as int);
      final atLift = off();
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('SPL $cfg: atLift=${atLift.toStringAsFixed(0)} final=${off().toStringAsFixed(0)}');
    });
  }
}
