// Local-only helper for the #7883 screenshots (never committed).
// Drives the real Otzaria Linux app: builds a real .otzplugin from
// docs/plugin-sdk/examples/design-gallery, dispatches InstallPluginRequested
// (user initiated) and captures the PluginInstallScreen dialog.
// Run: flutter test integration_test/shots_7673c_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after> --dart-define=ARCHIVE=<path>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/plugins/view/plugin_install_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _archive = String.fromEnvironment('ARCHIVE');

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

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label, {int expectDialogs = 0}) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && snacks == 0 &&
      dialogs == expectDialogs;
}


const _pid = 'com.otzaria.design-gallery';

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()} errorWidgets=${find.byType(ErrorWidget).evaluate().length}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('disable plugin closes its tabs (#7883) $_phase',
      timeout: Timeout.none, (tester) async {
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath archive=$_archive exists=${File(_archive).existsSync()}');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final plugins = ctx.read<PluginSystemBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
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
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} platform=$defaultTargetPlatform');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    // CloseAllTabs keeps pinned tabs: start every phase from an empty strip.
    _note('leftover tabs: ${tabs.state.tabs.map((t) => t.title).toList()}');
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs at start: ${tabs.state.tabs.length}');
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _uiCheck('$_phase/startup');
    plugins.stream.listen((s) => _note('pluginState -> ${s.runtimeType}'));
    await _waitUntil(tester, () => plugins.state is PluginSystemLoaded);

    bool installed() => (plugins.state as PluginSystemLoaded)
        .plugins
        .any((p) => p.pluginId == _pid);
    if (!installed()) {
      plugins.add(InstallPluginRequested(_archive, isUserInitiated: true));
      final screen = find.byType(PluginInstallScreen);
      final ok = await _waitUntil(tester, () => screen.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 60), throwOnTimeout: false);
      if (!ok) _abort('install dialog did not open', 4);
      await _pumpFor(tester, const Duration(seconds: 2));
      await tester.tap(find.descendant(of: screen, matching: find.text('התקן')).last);
      await _waitUntil(tester,
          () => plugins.state is PluginSystemLoaded && installed(),
          timeout: const Duration(seconds: 60));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('installed via InstallPluginRequested + התקן');
    }
    var p = (plugins.state as PluginSystemLoaded)
        .plugins
        .firstWhere((p) => p.pluginId == _pid);
    if (!p.savedEnabled) {
      plugins.add(EnablePluginRequested(_pid));
      await _pumpFor(tester, const Duration(seconds: 4));
    }
    p = (plugins.state as PluginSystemLoaded)
        .plugins
        .firstWhere((p) => p.pluginId == _pid);
    _note('plugin ${p.pluginId} name=${p.name} enabled=${p.enabled} savedEnabled=${p.savedEnabled}');

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == 'ברכות');
    tabs.add(AddTab(TextBookTab(book: book, index: 0, commentators: const [], splitedView: false)));
    await _pumpFor(tester, const Duration(seconds: 3));
    final toolTab = ToolTab(toolId: _pid, title: p.name, isPinned: true);
    tabs.add(AddTab(toolTab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 8));

    void logTabs(String label) {
      final st = tabs.state;
      _note('$label tabs=${st.tabs.map((t) => '${t.runtimeType}:${t.title}${t.isPinned ? '(pinned)' : ''}').toList()} current=${st.currentTabIndex} '
          'galleryTitleTexts=${find.text(p.name).evaluate().length} '
          'disabledMsg=${find.textContaining('מושבת').evaluate().length} '
          'closeTabBtn=${find.text('סגור כרטיסייה').evaluate().length}');
    }

    logTabs('enabled');
    await _shot(tester, '${_phase}_1_pinned_enabled');

    plugins.add(DisablePluginRequested(_pid));
    await _waitUntil(tester, () {
      final s = plugins.state;
      return s is PluginSystemLoaded &&
          s.plugins.any((x) => x.pluginId == _pid && !x.savedEnabled);
    }, timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 4));
    // the pinned plugin tab, if still open, is the one the user looks at
    final idx = tabs.state.tabs.indexWhere((t) => t is ToolTab && t.toolId == _pid);
    _note('after disable: plugin tab index=$idx');
    if (idx >= 0) tabs.add(SetCurrentTab(idx));
    await _pumpFor(tester, const Duration(seconds: 3));
    logTabs('disabled');
    await _shot(tester, '${_phase}_2_after_disable');

    // leave the data root as it was: tabs closed, plugin enabled
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    plugins.add(EnablePluginRequested(_pid));
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
