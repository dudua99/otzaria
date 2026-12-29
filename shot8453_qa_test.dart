import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_report/services/app_report_capture_coordinator.dart';
import 'package:otzaria/app_report/services/app_report_capture_encoder.dart';
import 'package:otzaria/app_report/services/app_report_capture_frame.dart';
import 'package:otzaria/app_report/services/app_report_screen_recorder.dart';
import 'package:otzaria/app_report/view/widgets/app_report_capture_host.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';

class _InlineEncoder extends AppReportCaptureEncoder {
  @override
  Future<R> run<M, R>(R Function(M) encode, M message) async => encode(message);
  @override
  Future<void>? cancel() => null;
}

CapturedRgbaFrame _frame() {
  final rgba = Uint8List(8 * 6 * 4)..fillRange(0, 8 * 6 * 4, 255);
  return CapturedRgbaFrame(rgba: rgba, width: 8, height: 6);
}

const _desktop = TargetPlatformVariant(<TargetPlatform>{
  TargetPlatform.windows,
  TargetPlatform.linux,
  TargetPlatform.macOS,
});

Widget _app(AppWindowKeys keys, Widget body) => MaterialApp(
  localizationsDelegates: const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: const [Locale('he', 'IL')],
  locale: const Locale('he', 'IL'),
  builder: (context, child) =>
      AppReportCaptureHost(windowKeys: keys, child: child!),
  home: Scaffold(body: Center(child: body)),
);

AppWindowKeys _keys(String id) {
  final keys = AppWindowKeys(id: AppWindowId(id));
  AppWindowKeys.register(keys);
  addTearDown(() => AppWindowKeys.unregister(keys));
  return keys;
}

Future<void> _shot(WidgetTester tester, AppWindowKeys keys) async {
  final capture = runAppReportScreenCapture(
    windowKeys: keys,
    mode: AppReportCaptureMode.screenshot,
    maxBudgetBytes: 1024 * 1024,
    encoderOverride: _InlineEncoder(),
    captureFrameOverride: ({maxWidth, maxHeight}) async => _frame(),
  );
  await tester.pump();
  await tester.tap(find.byKey(const ValueKey('app-report-capture-confirm')));
  await tester.pump();
  await tester.pump();
  expect(await capture, isNotNull);
}

Future<void> _dialogAfterShot(WidgetTester tester, Finder list) async {
  var pressed = 0;
  showDialog<void>(
    context: tester.element(find.byType(Scaffold)),
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      content: TextButton(
        onPressed: () => pressed++,
        child: const Text('כפתור בדיאלוג'),
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(list.hitTestable(), findsNothing, reason: 'הרשימה מעל הדיאלוג');
  await tester.tap(find.text('כפתור בדיאלוג'));
  await tester.pumpAndSettle();
  expect(pressed, 1);
}

void main() {
  testWidgets('context menu after shot does not sit above the returning dialog', (tester) async {
    final keys = _keys('qa-ctx');
    await tester.pumpWidget(_app(keys, SizedBox(width: 300, child: TextField(controller: TextEditingController(text: 'שלום')))));
    await tester.tap(find.byType(TextField), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(find.byType(AdaptiveTextSelectionToolbar), findsOneWidget);
    await _shot(tester, keys);
    await _dialogAfterShot(tester, find.byType(AdaptiveTextSelectionToolbar));
  }, variant: _desktop);

  testWidgets('MenuAnchor after shot does not sit above the returning dialog', (tester) async {
    final keys = _keys('qa-menu');
    await tester.pumpWidget(_app(keys, MenuAnchor(
      menuChildren: [MenuItemButton(onPressed: () {}, child: const Text('פריט'))],
      builder: (c, controller, _) => TextButton(onPressed: controller.open, child: const Text('פתח')),
    )));
    await tester.tap(find.text('פתח'));
    await tester.pumpAndSettle();
    await _shot(tester, keys);
    expect(find.text('פריט'), findsOneWidget);
    await _dialogAfterShot(tester, find.text('פריט'));
  }, variant: _desktop);

  testWidgets('autocomplete field keeps keyboard focus after the shot', (tester) async {
    final keys = _keys('qa-focus');
    final focus = FocusNode();
    addTearDown(focus.dispose);
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(_app(keys, SizedBox(width: 300, child: RawAutocomplete<String>(
      focusNode: focus,
      textEditingController: controller,
      optionsBuilder: (v) => v.text.isEmpty ? const <String>[] : const ['הצעה'],
      optionsViewBuilder: (c, onSelected, options) => Material(child: Text(options.first)),
      fieldViewBuilder: (c, ctl, f, onSubmit) => TextField(controller: ctl, focusNode: f),
    ))));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'ה');
    await tester.pumpAndSettle();
    await _shot(tester, keys);
    await tester.pumpAndSettle();
    expect(focus.hasFocus, isTrue);
    expect(find.text('הצעה'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
    await tester.enterText(find.byType(TextField), 'הא');
    expect(controller.text, 'הא');
  }, variant: _desktop);

  testWidgets('video recording: the menu stays in every frame and stop works', (tester) async {
    final keys = _keys('qa-gif');
    await tester.pumpWidget(_app(keys, MenuAnchor(
      menuChildren: [MenuItemButton(onPressed: () {}, child: const Text('פריט'))],
      builder: (c, controller, _) => TextButton(onPressed: controller.open, child: const Text('פתח')),
    )));
    await tester.tap(find.text('פתח'));
    await tester.pumpAndSettle();
    final seen = <bool>[];
    final capture = runAppReportScreenCapture(
      windowKeys: keys,
      mode: AppReportCaptureMode.recordGif,
      maxBudgetBytes: 4 * 1024 * 1024,
      recorder: AppReportScreenRecorder(maxDuration: const Duration(seconds: 5)),
      encoderOverride: _InlineEncoder(),
      captureFrameOverride: ({maxWidth, maxHeight}) async {
        seen.add(find.text('פריט').evaluate().isNotEmpty);
        return _frame();
      },
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    await tester.tap(find.byKey(const ValueKey('app-report-capture-confirm')));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final image = await capture;
    expect(image, isNotNull);
    expect(seen, isNotEmpty);
    expect(seen.every((s) => s), isTrue, reason: '$seen');
    expect(find.text('פריט'), findsOneWidget);
  }, variant: _desktop);

  testWidgets('second window: a shot in B does not touch the menu in A', (tester) async {
    final a = _keys('qa-a');
    final b = _keys('qa-b');
    Widget menu() => MenuAnchor(
      menuChildren: [MenuItemButton(onPressed: () {}, child: const Text('פריט'))],
      builder: (c, controller, _) => TextButton(onPressed: controller.open, child: const Text('פתח')),
    );
    await tester.pumpWidget(Directionality(textDirection: TextDirection.rtl, child: Row(children: [
      Expanded(child: _app(a, menu())),
      Expanded(child: _app(b, menu())),
    ])));
    await tester.tap(find.text('פתח').first);
    await tester.tap(find.text('פתח').last);
    await tester.pumpAndSettle();
    expect(find.text('פריט'), findsNWidgets(2));
    await _shot(tester, b);
    expect(find.text('פריט'), findsNWidgets(2));
  }, variant: _desktop);
}
