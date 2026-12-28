// Local-only helper for the re8299 (#8277) screenshots (never committed).

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:flutter/services.dart';
import 'package:otzaria/library/view/library_panel.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';


const _dir = String.fromEnvironment('SHOTS_DIR');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = [
    for (final e in find.byType(RichText).evaluate())
      if (RegExp('אינדוקס|Index').hasMatch((e.widget as RichText).text.toPlainText()))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'englishUi=${en.values.where((c) => c > 0).length >= 5 && !he.values.any((c) => c > 0)} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${(view.physicalSize.width / view.devicePixelRatio).round()}x'
    '${(view.physicalSize.height / view.devicePixelRatio).round()} '
    'dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}




List<String> _rows(WidgetTester tester) {
  final results = find.byKey(const ValueKey('library-results'));
  if (results.evaluate().isEmpty) return const ['<no library-results>'];
  final items = <(double, double, String)>[];
  for (final e in find
      .descendant(of: results, matching: find.byType(Text))
      .evaluate()) {
    final t = (e.widget as Text).data ?? '';
    if (t.trim().isEmpty) continue;
    final box = e.renderObject as RenderBox;
    if (!box.hasSize || !box.attached) continue;
    final p = box.localToGlobal(Offset.zero);
    if (p.dy > 800) continue;
    items.add((p.dy, -p.dx, t.replaceAll('\n', ' / ')));
  }
  items.sort((a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2));
  return [for (final i in items) '${i.$1.round()}:${i.$3}'];
}

Future<void> _query(WidgetTester tester, String q, String phase, String name) async {
  final field = find.descendant(
      of: find.byType(LibraryPanel), matching: find.byType(TextField));
  _note('[$name] fields=${field.evaluate().length}');
  await tester.enterText(field.first, q);
  await _pumpFor(tester, const Duration(seconds: 6));
  _note('[$name] query="$q" rows (y:text, top to bottom):');
  for (final r in _rows(tester)) {
    _note('  $r');
  }
  await _shot(tester, '${phase}_$name');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('library panel shelf order (#8277)', timeout: Timeout.none,
      (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    final expected = '$home/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.textContaining('דלג');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    const theme = String.fromEnvironment('THEME', defaultValue: 'light');
    settings.add(UpdateThemeMode(theme == 'dark' ? ThemeMode.dark : ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 3));
    const phase = String.fromEnvironment('PHASE');
    _note('phase=$phase theme=$theme LANG=${Platform.environment['LANG']} '
        'platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final screenCtx = tester.element(find.byType(MainWindowScreen).first);
    SidePanelsController.of(screenCtx).open(SidePanel.library);
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('library panel shown=${find.byType(LibraryPanel).evaluate().length}');

    await _query(tester, 'פלא', phase, 'pele');
    await _query(tester, 'משנה', phase, 'mishna');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
