// Temporary probe for issue #7881 (full7881), not for a PR.
// A plain Flutter app: enters and leaves full screen with window_manager, the
// same order as the app's FullscreenHelper, and after each step records the
// window rects and where the markers are really painted.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';

const _hidden = bool.fromEnvironment('HIDDEN', defaultValue: true);
const _out = String.fromEnvironment('OUT', defaultValue: r'C:\f81');
const _anim = bool.fromEnvironment('ANIM', defaultValue: false);
// Frames wider than 1010 logical px are slow on the raster thread (as the
// full Otzaria UI is on a weak machine), smaller frames are cheap.
const _heavy = int.fromEnvironment('HEAVY', defaultValue: 0);
const _quickMs = int.fromEnvironment('QUICK', defaultValue: 1000);

String _sz(Size s) => '${s.width.toInt()}x${s.height.toInt()}';
String _rc(Rect r) => '(${r.left.toInt()},${r.top.toInt()})-(${r.right.toInt()},${r.bottom.toInt()})';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();
  await windowManager.setMinimumSize(const Size(800, 600));
  if (_hidden) {
    await windowManager.setTitleBarStyle(TitleBarStyle.hidden,
        windowButtonVisibility: false);
  }
  runApp(const _Probe());
  unawaited(_run());
}

class _Probe extends StatelessWidget {
  const _Probe();
  @override
  Widget build(BuildContext context) => MediaQuery.fromView(
      view: View.of(context),
      child: Builder(builder: (context) => _body(context)));

  Widget _body(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Container(
          color: const Color(0xFF3366CC),
          child: Stack(children: [
            const Positioned(
                left: 0,
                top: 0,
                child: SizedBox(
                    width: 40,
                    height: 40,
                    child: ColoredBox(color: Color(0xFFFF0000)))),
            const Positioned(
                right: 0,
                bottom: 0,
                child: SizedBox(
                    width: 40,
                    height: 40,
                    child: ColoredBox(color: Color(0xFF00FF00)))),
            if (_heavy > 0 && MediaQuery.sizeOf(context).width > 1010)
              const Positioned.fill(child: CustomPaint(painter: _Heavy())),
            if (_anim)
              const Center(
                  child: SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(color: Colors.white))),
          ]),
        ),
      );
}

class _Heavy extends CustomPainter {
  const _Heavy();
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0x103366CC)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
    for (var i = 0; i < _heavy; i++) {
      canvas.drawCircle(
          Offset(100 + (i * 37) % (size.width - 200),
              100 + (i * 53) % (size.height - 200)),
          40,
          p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Future<void> _pause(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

Future<void> _run() async {
  Directory(_out).createSync(recursive: true);
  final log = File('$_out\\log.txt');
  void w(String s) => log.writeAsStringSync('$s\n', mode: FileMode.append);
  await windowManager.setSize(const Size(1000, 700));
  await windowManager.center();
  await windowManager.show();
  await windowManager.focus();
  await _pause(1500);
  var step = 0;
  Future<void> dump(String label) async {
    await _pause(1200);
    step++;
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    w('== $step $label | view ${_sz(view.physicalSize)} '
        'bounds ${_rc(await windowManager.getBounds())} '
        'fs ${await windowManager.isFullScreen()} '
        'max ${await windowManager.isMaximized()}');
    final r = await Process.run('powershell', [
      '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File',
      r'C:\f81tool\shot.ps1', '$pid',
      '$_out\\shot_${step.toString().padLeft(2, '0')}.png',
    ]);
    w('${r.stdout}${r.stderr}');
  }

  Future<void> enter() async {
    if (_hidden) {
      await windowManager.setTitleBarStyle(TitleBarStyle.hidden,
          windowButtonVisibility: false);
    }
    await windowManager.setFullScreen(true);
  }

  Future<void> leave() async {
    await windowManager.setFullScreen(false);
    if (_hidden) {
      await windowManager.setTitleBarStyle(TitleBarStyle.hidden,
          windowButtonVisibility: false);
    }
  }

  await dump('start');
  for (var i = 1; i <= 6; i++) {
    final ms = i <= 3 ? 1000 : _quickMs;
    await enter();
    await _pause(ms);
    w('-- in full screen round $i: view '
        '${_sz(WidgetsBinding.instance.platformDispatcher.views.first.physicalSize)}');
    await leave();
    await dump('normal round $i: enter, $ms ms, leave');
  }
  await windowManager.setSize(const Size(1001, 701));
  await windowManager.setSize(const Size(1000, 700));
  await dump('after setSize 1001 then 1000');
  await windowManager.maximize();
  await _pause(800);
  await dump('maximized');
  for (var i = 1; i <= 2; i++) {
    await enter();
    await _pause(1000);
    await leave();
    await dump('maximized round $i: enter, 1 s, leave');
  }
  await windowManager.unmaximize();
  await dump('unmaximized');
  w('DONE');
  exit(0);
}
