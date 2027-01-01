// Temporary (full7881): the rerepro0101 test run in a plain template app: כניסה ויציאה ממסך מלא באותו רצף של
// FullscreenHelper, ואחרי כל שלב מלבני החלון הראשי וחלון הילד FLUTTERVIEW + צילום.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:window_manager/window_manager.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('rr7881 fullscreen in and out', (tester) async {
    expect(Platform.isWindows, isTrue);
    Directory(r'C:\f81out').createSync(recursive: true);
    final log = File(r'C:\f81out\log.txt');
    await windowManager.ensureInitialized();
    await windowManager.setMinimumSize(const Size(800, 600));
    await windowManager.setTitleBarStyle(
      TitleBarStyle.hidden,
      windowButtonVisibility: false,
    );
    var taps = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (context, setState) => GestureDetector(
            onTap: () => setState(() => taps++),
            child: Container(
              color: const Color(0xFF3366CC),
              child: Stack(
                children: [
                  const Positioned(
                    left: 0,
                    top: 0,
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: ColoredBox(color: Color(0xFFFF0000)),
                    ),
                  ),
                  const Positioned(
                    right: 0,
                    bottom: 0,
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: ColoredBox(color: Color(0xFF00FF00)),
                    ),
                  ),
                  Center(child: Text('taps $taps')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await windowManager.setSize(const Size(1000, 700));
    await windowManager.center();
    await windowManager.show();
    await windowManager.focus();

    var step = 0;
    Future<void> dump(String label) async {
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      step++;
      final view = tester.view;
      final bounds = await windowManager.getBounds();
      final head =
          '== $step $label | flutter view ${view.physicalSize} dpr ${view.devicePixelRatio} '
          'wm bounds $bounds fullscreen ${await windowManager.isFullScreen()} '
          'maximized ${await windowManager.isMaximized()}';
      final r = await Process.run('powershell', [
        '-NoProfile',
        '-ExecutionPolicy',
        'Bypass',
        '-File',
        r'C:\f81tool\shot.ps1',
        '$pid',
        r'C:\f81out\shot_' + step.toString().padLeft(2, '0') + '.png',
      ]);
      final text = '$head\n${r.stdout}${r.stderr}\n';
      log.writeAsStringSync(text, mode: FileMode.append);
      // ignore: avoid_print
      print(text);
    }

    Future<void> enter() async {
      await windowManager.setTitleBarStyle(
        TitleBarStyle.hidden,
        windowButtonVisibility: false,
      );
      await windowManager.setFullScreen(true);
    }

    Future<void> leave() async {
      await windowManager.setFullScreen(false);
      await windowManager.setTitleBarStyle(
        TitleBarStyle.hidden,
        windowButtonVisibility: false,
      );
    }

    Future<void> reset() async {
      await windowManager.setSize(const Size(1001, 701));
      await windowManager.setSize(const Size(1000, 700));
    }

    await dump('normal start');
    for (final ms in [0, 50, 150, 400, 1000, 2000]) {
      await reset();
      await enter();
      await Future<void>.delayed(Duration(milliseconds: ms));
      await leave();
      await dump('normal: enter, wait $ms ms, leave');
    }
    await windowManager.maximize();
    for (final ms in [0, 150, 1000]) {
      await enter();
      await Future<void>.delayed(Duration(milliseconds: ms));
      await leave();
      await dump('maximized: enter, wait $ms ms, leave');
      await windowManager.unmaximize();
      await reset();
      await windowManager.maximize();
    }
    await windowManager.unmaximize();
    await reset();
    // a distorted state: does a click still hit where Flutter thinks?
    await enter();
    await leave();
    await dump('distorted, before resize');
    await reset();
    await dump('after a resize');
  });
}
