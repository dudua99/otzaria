// Replays touchpad pan-zoom streams through the PDF trackpad pipeline
// (TrackpadPanRecognizer -> axis lock -> TrackpadFling) and prints px moved.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/pdf_book/utils/trackpad_axis_lock.dart';
import 'package:otzaria/pdf_book/utils/trackpad_fling.dart';
import 'package:otzaria/pdf_book/utils/trackpad_pan_recognizer.dart';

class _Harness extends StatefulWidget {
  const _Harness(this.sink);
  final _Sink sink;
  @override
  State<_Harness> createState() => _HarnessState();
}

class _Sink {
  double panPx = 0;
  double flingPx = 0;
  Offset velocity = Offset.zero;
}

class _HarnessState extends State<_Harness> with TickerProviderStateMixin {
  final lock = TrackpadAxisLock();
  late final fling = TrackpadFling(
    onDelta: (d) => widget.sink.flingPx += -d.dy,
    onInterrupt: () {},
  );
  @override
  void dispose() {
    fling.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RawGestureDetector(
    behavior: HitTestBehavior.opaque,
    gestures: {
      TrackpadPanRecognizer:
          GestureRecognizerFactoryWithHandlers<TrackpadPanRecognizer>(
            () => TrackpadPanRecognizer(
              onPanDelta: (delta, _) {
                final s = lock.applyDelta(-delta);
                widget.sink.panPx += s.dy;
              },
              onPanEnd: (v) {
                final axis = lock.lockedAxis;
                lock.reset();
                widget.sink.velocity = v;
                if (v == Offset.zero) return;
                fling.start(
                  this,
                  axis == Axis.vertical ? Offset(0, v.dy) : v,
                );
              },
            ),
            (_) {},
          ),
    },
    child: const SizedBox.expand(),
  );
}

typedef Stream = ({String name, List<(int, double)> updates, int endMs});

List<Stream> streams() {
  List<(int, double)> dense(int n, int every, double step, [int from = 8]) => [
    for (var i = 1; i <= n; i++) (from + i * every, -step * i),
  ];
  return [
    (name: 'dense flick 20x8ms 10px', updates: dense(20, 8, 10), endMs: 176),
    (name: 'dense slow drag 40x8ms 2px', updates: dense(40, 8, 2), endMs: 336),
    (name: 'dense drag, hold 150ms, lift', updates: dense(30, 8, 4), endMs: 398),
    (
      name: 'jitter: dense with alternating 6/-2px',
      updates: () {
        var p = 0.0;
        return [for (var i = 1; i <= 30; i++) (8 + i * 8, p += i.isEven ? -6 : 2)];
      }(),
      endMs: 256,
    ),
    (
      name: 'slow start: 4 tiny then 10px',
      updates: [
        (40, -1), (80, -2), (120, -3), (160, -4),
        for (var i = 1; i <= 15; i++) (160 + i * 8, -4 - 10.0 * i),
      ],
      endMs: 290,
    ),
    (name: 'sparse #6985 -2,-128 / 129ms', updates: [(40, -2), (90, -128)], endMs: 129),
    (name: 'sparse 1 update -68 / 121ms', updates: [(60, -68)], endMs: 121),
    (name: 'sparse nudge 1 update -20 / 40ms', updates: [(30, -20)], endMs: 40),
    (name: 'sparse nudge 1 update -12 / 20ms', updates: [(12, -12)], endMs: 20),
    (name: 'sparse 3 updates -10,-20,-30 / 100ms', updates: [(30, -10), (60, -20), (90, -30)], endMs: 100),
    (name: 'sparse 2 updates -8,-16 / 30ms', updates: [(10, -8), (20, -16)], endMs: 30),
  ];
}

void main() {
  for (final s in streams()) {
    testWidgets(s.name, (tester) async {
      final sink = _Sink();
      await tester.pumpWidget(_Harness(sink));
      final g = await tester.createGesture(kind: PointerDeviceKind.trackpad);
      const c = Offset(400, 300);
      const t0 = 1000;
      await g.panZoomStart(c, timeStamp: const Duration(milliseconds: t0));
      for (final (ms, pan) in s.updates) {
        await g.panZoomUpdate(
          c,
          pan: Offset(0, pan),
          timeStamp: Duration(milliseconds: t0 + ms),
        );
      }
      await g.panZoomEnd(timeStamp: Duration(milliseconds: t0 + s.endMs));
      await tester.pumpAndSettle();
      for (var i = 0; i < 300; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final total = -s.updates.last.$2;
      // ignore: avoid_print
      print(
        'ROW\t${s.name}\tfingers=${total.toStringAsFixed(0)}'
        '\tpan=${sink.panPx.toStringAsFixed(0)}'
        '\tfling=${sink.flingPx.toStringAsFixed(0)}'
        '\tv=${sink.velocity.dy.toStringAsFixed(0)}',
      );
    });
  }
}
