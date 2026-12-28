// Local-only helper for the 8372 screenshots (never committed).

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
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
// The shots are of the ENGLISH UI (issue #8372): the rail must be English.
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




Future<void> _x(List<String> args) async {
  final r = await Process.run('xdotool', args);
  if (r.exitCode != 0) _note('xdotool $args -> ${r.exitCode} ${r.stderr}');
}

void _logTitles(WidgetTester tester, String label) {
  final out = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final s = (e.widget as RichText).text.toPlainText();
    if (!RegExp(r"[֐-׿]").hasMatch(s)) continue;
    final r = tester.getRect(find.byWidget(e.widget).first);
    if (r.top > 60) continue; // title bar only
    final cps = s.runes
        .where((c) => c == 0x2066 || c == 0x2067 || c == 0x2068 || c == 0x2069)
        .map((c) => c.toRadixString(16))
        .toList();
    out.add('"${s.replaceAll(RegExp('[\u2066-\u2069]'), '')}" isolates=$cps @${r.left.round()},${r.top.round()}-${r.right.round()}');
  }
  _note('$label title-bar Hebrew texts: $out');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('Hebrew titles in the English UI (8372)', timeout: Timeout.none,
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
    settings.add(const UpdateSettingsLanguageCode('en'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} '
        'platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode}');
    const phase = String.fromEnvironment('PHASE');
    _note('phase=$phase');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);

    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final screen = tester.state<MainWindowScreenState>(
        find.byType(MainWindowScreen).first);
    for (final id in [3192, 3542, 7279]) {
      final ok = await screen.handleInternalDeepLink('otzaria://open/book/$id');
      _note('open book $id handled=$ok');
      await _pumpFor(tester, const Duration(seconds: 5));
    }
    _note('tabs=${[for (final t in tabs.state.tabs) t.title]} current=${tabs.state.currentTabIndex}');

    final ws = ctx.read<WorkspaceBloc>();
    await _waitUntil(tester, () => !ws.state.isLoading,
        timeout: const Duration(seconds: 20), throwOnTimeout: false);
    final active = ws.state.activeWorkspace;
    _note('workspaces before=${[for (final w in ws.state.workspaces) w.name]} active=${active?.name}');
    if (active != null) {
      ws.add(RenameWorkspace(workspaceId: active.id, newName: "סדר א'"));
    }
    if (!ws.state.workspaces.any((w) => w.name == "סדר ב'")) {
      ws.add(const AddWorkspace(name: "סדר ב'", tabs: [], currentTabIndex: 0));
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('workspaces after=${[for (final w in ws.state.workspaces) w.name]} active=${ws.state.activeWorkspace?.name}');

    await _pumpFor(tester, const Duration(seconds: 3));
    _logTitles(tester, phase);
    await _x(['mousemove', '640', '500']);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _shot(tester, '${phase}_title_bar');

    // Hover the last tab: its tooltip / preview.
    final lastTitle = tabs.state.tabs.isEmpty ? null : tabs.state.tabs.last.title;
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    // Leave the workspaces as they were for the next phase.
    if (lastTitle == null) _note('no tabs');
  });
}
