// Local-only helper for the 8387 screenshots (never committed).

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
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
      if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'hebrewUi=${he.values.where((c) => c > 0).length >= 5 && !en.values.any((c) => c > 0)} '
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





Future<void> _x(List<String> args) async {
  final r = await Process.run('xdotool', args);
  if (r.exitCode != 0) _note('xdotool $args -> ${r.exitCode} ${r.stderr}');
}

void _logBar(WidgetTester tester, String label) {
  final bar = find.byType(NavigationBar);
  if (bar.evaluate().isEmpty) {
    _note('$label NO NavigationBar');
    return;
  }
  final nb = tester.widget<NavigationBar>(bar);
  final out = <String>[];
  for (final e in find
      .descendant(of: bar, matching: find.byType(RichText))
      .evaluate()) {
    final t = (e.widget as RichText).text.toPlainText();
    if (!RegExp('[A-Za-z\u05D0-\u05EA]').hasMatch(t)) continue;
    final p = e.renderObject! as RenderParagraph;
    final op = tester
        .widget<FadeTransition>(find
            .ancestor(of: find.byWidget(e.widget), matching: find.byType(FadeTransition))
            .first)
        .opacity
        .value;
    out.add('$t h=${p.size.height} w=${p.size.width.toStringAsFixed(1)} '
        'cut=${p.didExceedMaxLines} visible=${op > 0.5}');
  }
  final icons = [
    for (final e in find.descendant(of: bar, matching: find.byType(Icon)).evaluate())
      tester.getRect(find.byWidget(e.widget).first).top.round(),
  ];
  _note('$label bar width=${tester.getSize(bar).width} behavior=${nb.labelBehavior} '
      'selected=${nb.selectedIndex} labels=$out iconTops=$icons');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('bottom bar labels in a narrow window (8387)', timeout: Timeout.none,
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
    for (final t in ['דלג — אגלה לבד', 'Skip — I\'ll explore']) {
      final skip = find.text(t);
      if (skip.evaluate().isNotEmpty) {
        await tester.tap(skip.first);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    // A narrow window is compact (no labels) unless the user chose "regular".
    settings.add(const UpdateCompactMenuMode(false));
    settings.add(const UpdateBuiltInToolsPinnedToNavRail({
      'builtin.calendar',
      'builtin.measurements',
      'builtin.notes',
      'builtin.aramaic_dictionary',
      'builtin.biographies',
    }));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} '
        'platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'compact=${settings.state.compactMenuMode} isSet=${settings.state.compactMenuModeIsSet} '
        'pinned=${settings.state.builtInToolsPinnedToNavRail}');
    const phase = String.fromEnvironment('PHASE');
    _note('phase=$phase');
    await windowManager.setSize(const Size(432, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 4));
    final libStart = find.descendant(
        of: find.byType(NavigationBar), matching: find.text('ספרייה'));
    if (libStart.evaluate().isNotEmpty) {
      final r = tester.getRect(libStart.first);
      await tester.tapAt(Offset(r.center.dx, r.top - 20));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    _logBar(tester, '$phase library');
    await _x(['mousemove', '200', '300']);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _shot(tester, '${phase}_library');

    // Select the pinned Aramaic dictionary (long two-word label).
    final dict = find.descendant(
        of: find.byType(NavigationBar), matching: find.text('מילון ארמי-עברי'));
    if (dict.evaluate().isNotEmpty) {
      final r = tester.getRect(dict.first);
      await tester.tapAt(Offset(r.center.dx, r.top - 20));
      await _pumpFor(tester, const Duration(seconds: 4));
      _logBar(tester, '$phase dictionary');
      await _x(['mousemove', '200', '300']);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await _shot(tester, '${phase}_dictionary');
    } else {
      _note('$phase no dictionary label');
    }
    // Back to the library for the next phase.
    final lib = find.descendant(
        of: find.byType(NavigationBar), matching: find.text('ספרייה'));
    if (lib.evaluate().isNotEmpty) {
      final r = tester.getRect(lib.first);
      await tester.tapAt(Offset(r.center.dx, r.top - 20));
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
