// מדידת ריצוד בגלילה איטית: מה מצויר בפועל, לא מה שחושב בפריסה.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'pixel_snapped.dart';

final key = GlobalKey();
Widget maybeSnap(Widget c) => Platform.environment['JIT_SNAP'] == '1' ? PixelSnapped(child: c) : c;
final ctl = ScrollController();
void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => run());
  }

  // מרכז הכובד האנכי של הכהות בתוך עמודות x0..x1 ושורות y0..y1 (פיקסלים פיזיים)
  double cen(ByteData d, int w, int x0, int x1, int y0, int y1) {
    double s = 0, m = 0;
    for (var y = y0; y < y1; y++) {
      for (var x = x0; x < x1; x++) {
        final v = 255 - d.getUint8((y * w + x) * 4);
        s += v;
        m += v * (y + 0.5);
      }
    }
    return m / s;
  }

  Future<void> run() async {
    final out = File(Platform.environment['JIT_OUT']!);
    final dpr = WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    final sb = StringBuffer('dpr=$dpr\nstep\toffset\tbox\ttext1\ttext2\ticon\n');
    await Future<void>.delayed(const Duration(milliseconds: 800));
    for (var i = 0; i <= 60; i++) {
      final off = 20 + i * 0.1;
      ctl.jumpTo(off);
      await WidgetsBinding.instance.endOfFrame;
      final img = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary)
          .toImage(pixelRatio: dpr);
      final d = (await img.toByteData(format: ui.ImageByteFormat.rawRgba))!;
      int py(double y) => (y * dpr).round();
      int px(double x) => (x * dpr).round();
      final top = 200 - off; // שורה 5, גובה 40
      final box = cen(d, img.width, px(8), px(42), py(top), py(top + 40));
      final t1 = cen(d, img.width, px(60), px(260), py(top), py(top + 40));
      final t2 = cen(d, img.width, px(300), px(500), py(top), py(top + 40));
      final ic = cen(d, img.width, px(540), px(580), py(top), py(top + 40));
      sb.writeln('$i\t${off.toStringAsFixed(1)}\t${box.toStringAsFixed(3)}\t${t1.toStringAsFixed(3)}\t${t2.toStringAsFixed(3)}\t${ic.toStringAsFixed(3)}');
      img.dispose();
    }
    out.writeAsStringSync(sb.toString());
    exit(0);
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        home: RepaintBoundary(
          key: key,
          child: Material(
            color: Colors.white,
            child: CustomScrollView(controller: ctl, slivers: [
              SliverToBoxAdapter(
                child: maybeSnap(SizedBox(
                  height: 40.0 * 60,
                  child: Stack(children: [
                    for (var r = 0; r < 60; r++) ...[
                      Positioned(left: 10, top: r * 40.0 + 10, width: 30, height: 20, child: const ColoredBox(color: Colors.black)),
                      Positioned(left: 60, top: r * 40.0 + 10, width: 200, child: const Text('הגדרות תצוגה', style: TextStyle(fontSize: 15, color: Colors.black))),
                      Positioned(left: 300, top: r * 40.0 + 9.3, width: 200, child: const Text('גודל גופן', style: TextStyle(fontSize: 13, color: Colors.black))),
                      Positioned(left: 545, top: r * 40.0 + 8, child: const Icon(Icons.settings, size: 24, color: Colors.black)),
                    ],
                  ]),
                )),
              ),
            ]),
          ),
        ),
      );
}
