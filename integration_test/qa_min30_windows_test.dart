import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:window_manager/window_manager.dart';

// QA of min30 (not for the PR): more window paths on the real runner.
void main() {
  final b = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // engine-driven frames are drawn as in the app (default policy skips them)
  b.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final binding = SchedulerBinding.instance;

  Future<void> waitFor(bool Function() done, String what) async {
    final clock = Stopwatch()..start();
    while (!done()) {
      if (clock.elapsed > const Duration(seconds: 10)) {
        fail(
          '$what: lifecycle=${binding.lifecycleState} frames=${binding.framesEnabled}',
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  bool visible() => binding.lifecycleState != AppLifecycleState.hidden;
  bool hidden() => binding.lifecycleState == AppLifecycleState.hidden;
  void log(String m) => stdout.writeln(
    'QA $m lifecycle=${binding.lifecycleState} frames=${binding.framesEnabled}',
  );

  testWidgets('QA min30 window paths', (tester) async {
    expect(Platform.isWindows, isTrue);
    await windowManager.ensureInitialized();
    final focus = FocusNode();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TextField(focusNode: focus, autofocus: true)),
      ),
    );
    await windowManager.show();
    await windowManager.focus();
    await waitFor(visible, 'shown');
    await tester.pump();
    log('shown focus=${focus.hasFocus}');

    // 1. resize while visible: never hidden
    await windowManager.setSize(const Size(900, 600));
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(visible(), isTrue);
    log('after resize');

    // 2. timers run while minimised; endOfFrame waits for the restore
    var ticks = 0;
    final timer = Timer.periodic(
      const Duration(milliseconds: 100),
      (_) => ticks++,
    );
    await windowManager.minimize();
    await waitFor(hidden, 'minimised');
    var frameDone = false;
    unawaited(binding.endOfFrame.then((_) => frameDone = true));
    final before = ticks;
    await Future<void>.delayed(const Duration(seconds: 2));
    log('minimised ticks=${ticks - before} endOfFrameDone=$frameDone');
    expect(ticks - before, greaterThan(10));
    await windowManager.restore();
    await windowManager.focus();
    await waitFor(visible, 'restored');
    await waitFor(() => frameDone, 'endOfFrame after restore');
    timer.cancel();
    await tester.pump();
    log('restored focus=${focus.hasFocus}');

    // 3. maximised -> minimised -> restored stays maximised and visible
    await windowManager.maximize();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await windowManager.minimize();
    await waitFor(hidden, 'minimised from maximised');
    await windowManager.restore();
    await waitFor(visible, 'restored to maximised');
    log('maximised again=${await windowManager.isMaximized()}');
    await windowManager.unmaximize();

    // 4. hide (tray) / show
    await windowManager.hide();
    await waitFor(hidden, 'hidden window');
    await windowManager.show();
    await windowManager.focus();
    await waitFor(visible, 'shown again');
    log('after hide/show');

    // 5. full screen -> minimise -> restore
    await windowManager.setFullScreen(true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    await windowManager.minimize();
    await waitFor(hidden, 'minimised from full screen');
    await windowManager.restore();
    await windowManager.focus();
    await waitFor(visible, 'restored from full screen');
    log(
      'fullscreen=${await windowManager.isFullScreen()} size=${await windowManager.getSize()}',
    );
    await windowManager.setFullScreen(false);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(visible(), isTrue);
    expect(binding.framesEnabled, isTrue);
    await tester.pump();
    log('end focus=${focus.hasFocus}');
  });
}
