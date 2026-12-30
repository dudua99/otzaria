import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:window_manager/window_manager.dart';

/// רץ באפליקציית Windows האמיתית (`flutter test <file> -d windows`), עם ה-runner
/// ו-window_manager האמיתיים: חלון ממוזער חייב להיות מוסתר בעיני המנוע, אחרת
/// כל אנימציה שרצה ממשיכה לצייר פריימים בחלון שאיש אינו רואה.
void main() {
  // כל פריים שהמסגרת מבקשת מוצג, כמו באפליקציה, ולא רק פריימים של pump.
  IntegrationTestWidgetsFlutterBinding.ensureInitialized().framePolicy =
      LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  Future<void> waitFor(bool Function() done, String what) async {
    final clock = Stopwatch()..start();
    while (!done()) {
      if (clock.elapsed > const Duration(seconds: 10)) {
        fail('$what: lifecycle=${SchedulerBinding.instance.lifecycleState}');
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<int> framesDuring(Duration window) async {
    var frames = 0;
    var counting = true;
    void count(Duration _) {
      if (counting) frames++;
    }

    SchedulerBinding.instance.addPersistentFrameCallback(count);
    await Future<void>.delayed(window);
    counting = false;
    return frames;
  }

  testWidgets('a minimised window hides the app and stops animation frames', (
    tester,
  ) async {
    expect(Platform.isWindows, isTrue, reason: 'Run with -d windows.');
    await windowManager.ensureInitialized();
    await tester.pumpWidget(const SizedBox());
    await windowManager.show();
    await windowManager.focus();
    final binding = SchedulerBinding.instance;
    await waitFor(
      () => binding.lifecycleState != AppLifecycleState.hidden,
      'shown window is visible',
    );

    // אנימציה אחת שרצה בלי סוף, כמו מחוון התקדמות.
    final ticker = Ticker((_) {})..start();
    addTearDown(ticker.dispose);
    expect(await framesDuring(const Duration(seconds: 1)), greaterThan(10));

    await windowManager.minimize();
    await waitFor(
      () => binding.lifecycleState == AppLifecycleState.hidden,
      'minimised window is hidden',
    );
    expect(binding.framesEnabled, isFalse);
    expect(await framesDuring(const Duration(seconds: 2)), lessThan(3));

    await windowManager.restore();
    await windowManager.focus();
    await waitFor(
      () => binding.lifecycleState != AppLifecycleState.hidden,
      'restored window is visible',
    );
    expect(binding.framesEnabled, isTrue);
    expect(await framesDuring(const Duration(seconds: 1)), greaterThan(10));
  });
}
