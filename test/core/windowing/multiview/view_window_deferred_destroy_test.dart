import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/window_persistence.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/multiview/multi_view_host.dart';

import '../../../test_helpers/fake_view_window.dart';

/// הריסת חלון נוסף מיידית בכל הפלטפורמות, גם ב-Linux: התיקון של
/// flutter#192873 נכנס ל-Flutter 3.50.0 (flutter 71876e6231d).
void main() {
  tearDown(() {
    AppWindowKeys.resetForTest();
  });

  Future<FakeViewWindows> pumpHost(WidgetTester tester) async {
    final windows = FakeViewWindows(tester);
    await tester.pumpWidget(
      MultiViewHost(
        registry: windows.registry,
        contentBuilder: (context, entry) => const SizedBox.shrink(),
        child: const SizedBox.shrink(),
      ),
    );
    return windows;
  }

  testWidgets('חלון נוסף נפתח עם אותו גודל מינימלי של החלון הראשי (#7182)', (
    tester,
  ) async {
    final windows = await pumpHost(tester);
    final entry = windows.registry.open(size: const Size(800, 600))!;

    final constraints = windows.stubOf(entry).constraints;
    expect(constraints?.minWidth, WindowPersistence.minSize.width);
    expect(constraints?.minHeight, WindowPersistence.minSize.height);
  });

  testWidgets('הריסה מיידית, גם ב-Linux, ובלי הסתרה', (tester) async {
    final windows = await pumpHost(tester);
    final entry = windows.registry.open(size: const Size(800, 600))!;
    await tester.pump();
    final stub = windows.stubOf(entry);

    entry.handle.destroy();

    expect(stub.destroyed, isTrue);
    expect(windows.native.hidden, isEmpty);
    expect(windows.registry.windows, isEmpty);
    await tester.pump();
    expect(stub.disposed, isTrue);
  });
}
