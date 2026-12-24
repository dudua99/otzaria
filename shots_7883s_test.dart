// Local-only helper for the #7883 round-2 real-app check (never committed).
// Scenario: two windows, two workspaces, Ctrl+Shift+T.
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
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/multiview/in_process_tab_drop.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/plugins/view/plugin_actions.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';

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

Future<void> _shot(WidgetTester tester, String name, {int dialogs = 0}) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _uiCheck('pre-shot $name', expectDialogs: dialogs);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()} errorWidgets=${find.byType(ErrorWidget).evaluate().length}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

String _desc(OpenedTab t) =>
    '${t is ToolTab ? 'ToolTab' : t.runtimeType}:${t.title}${t.isPinned ? '(pinned)' : ''}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7883 round 2 $_phase', timeout: Timeout.none, (tester) async {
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
    final workspaces = ctx.read<WorkspaceBloc>();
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
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _waitUntil(tester, () => plugins.state is PluginSystemLoaded);
    plugins.stream.listen((s) => _note('pluginState -> ${s.runtimeType}'));

    // --- clean start: one workspace, no tabs, no closed-tab history
    await _waitUntil(tester, () => !workspaces.state.isLoading);
    for (final w in List.of(workspaces.state.workspaces)) {
      if (w.id == workspaces.state.activeWorkspaceId) continue;
      workspaces.add(RemoveWorkspace(w.id,
          targetWorkspaceId: workspaces.state.activeWorkspaceId!));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(const ClearRecentlyClosedTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('start workspaces=${workspaces.state.workspaces.map((w) => '${w.name}:${w.tabs.length}').toList()} tabs=${tabs.state.tabs.length} closed=${tabs.recentlyClosedTabs.length} otherWindows=${InProcessTabDrops.current.peers(AppWindowId.primary).map((p) => p.tabCount).toList()}');
    _uiCheck('$_phase/startup');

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
    currentPlugin() => (plugins.state as PluginSystemLoaded)
        .plugins
        .firstWhere((p) => p.pluginId == _pid);
    if (!currentPlugin().savedEnabled) {
      plugins.add(EnablePluginRequested(_pid));
      await _pumpFor(tester, const Duration(seconds: 4));
    }
    final p = currentPlugin();
    _note('plugin ${p.pluginId} name=${p.name} enabled=${p.enabled} savedEnabled=${p.savedEnabled}');

    final library = await DataRepository.instance.library;
    TextBook bookOf(String title) => library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == title);
    TextBookTab bookTab(String title) => TextBookTab(
        book: bookOf(title), index: 0, commentators: const [], splitedView: false);

    // --- workspace ב (saved, not active) with a plugin tab and a book
    workspaces.add(AddWorkspace(
      name: 'ב-7883',
      tabs: [ToolTab(toolId: _pid, title: p.name), bookTab('שבת')],
      currentTabIndex: 0,
    ));
    await _pumpFor(tester, const Duration(seconds: 2));

    // --- window 2 with a plugin tab and a book
    final opened = await WindowOpener.current.openWindow(
      tab: ToolTab(toolId: _pid, title: p.name),
      tabs: [ToolTab(toolId: _pid, title: p.name), bookTab('עירובין')],
    ).catchError((Object e) { _note('openWindow error $e'); return false; });
    await _pumpFor(tester, const Duration(seconds: 6));
    _note('second window opened=$opened peers=${InProcessTabDrops.current.peers(AppWindowId.primary).map((x) => 'slot${x.slot}:${x.tabCount}').toList()}');

    // --- window 1: book + pinned plugin tab, then close the book by hand
    final berachot = bookTab('ברכות');
    tabs.add(AddTab(berachot));
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(AddTab(ToolTab(toolId: _pid, title: p.name, isPinned: true)));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 6));
    tabs.add(RemoveTab(tabs.state.tabs.firstWhere((t) => t is TextBookTab)));
    await _pumpFor(tester, const Duration(seconds: 2));

    void logState(String label) {
      final st = tabs.state;
      _note('$label window1 tabs=${st.tabs.map(_desc).toList()} closedHistory=${tabs.recentlyClosedTabs.map(_desc).toList()} '
          'window2 tabCounts=${InProcessTabDrops.current.peers(AppWindowId.primary).map((x) => x.tabCount).toList()} '
          'workspaces=${workspaces.state.workspaces.map((w) => '${w.name}${w.id == workspaces.state.activeWorkspaceId ? '*' : ''}:${w.tabs.map(_desc).toList()}').toList()}');
    }

    logState('before disable');

    // --- disable from window 1 through the real action (dialog when tabs open)
    final actionCtx = tester.element(find.byType(Scaffold).first);
    final disabling = togglePluginEnabled(actionCtx, p);
    await _pumpFor(tester, const Duration(seconds: 2));
    final dialogs = find.byType(Dialog).evaluate().length;
    final warn = find.textContaining('נמצאו כרטיסיות פתוחות').evaluate().length;
    _note('disable dialog: dialogs=$dialogs warningTexts=$warn');
    if (dialogs > 0) {
      await _shot(tester, '${_phase}_1_disable_dialog', dialogs: dialogs);
      await tester.tap(find.text('השבת').last);
    }
    await disabling;
    await _waitUntil(tester, () {
      final s = plugins.state;
      return s is PluginSystemLoaded &&
          s.plugins.any((x) => x.pluginId == _pid && !x.savedEnabled);
    }, timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 5));
    logState('after disable');

    // --- Ctrl+Shift+T, twice
    for (var i = 1; i <= 2; i++) {
      final open0 = tabs.state.tabs.length;
      final closed0 = tabs.recentlyClosedTabs.length;
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyT);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await _pumpFor(tester, const Duration(seconds: 2));
      if (tabs.state.tabs.length == open0 &&
          tabs.recentlyClosedTabs.length == closed0) {
        // the synthetic key did not reach the shortcut handler; send the same
        // event it sends (keyboard_shortcuts.dart: RestoreLastClosedTab)
        _note('Ctrl+Shift+T #$i: key had no effect, sending RestoreLastClosedTab');
        tabs.add(const RestoreLastClosedTab());
      }
      await _pumpFor(tester, const Duration(seconds: 4));
      logState('after Ctrl+Shift+T #$i');
      if (i == 1) await _shot(tester, '${_phase}_2_after_ctrl_shift_t');
    }

    // --- enable again, then switch to workspace ב
    plugins.add(EnablePluginRequested(_pid));
    await _waitUntil(tester, () => currentPlugin().savedEnabled,
        timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 3));
    final b = workspaces.state.workspaces.lastWhere((w) => w.name == 'ב-7883');
    workspaces.add(SwitchToWorkspace(
      sourceWorkspaceId: workspaces.state.activeWorkspaceId,
      targetWorkspaceId: b.id,
      readCurrentTabs: () => (
        tabs: tabs.state.tabs,
        activeTabIndex: tabs.state.currentTabIndex,
        activePane: tabs.state.activePaneSide,
      ),
    ));
    await _pumpFor(tester, const Duration(seconds: 6));
    final idx = tabs.state.tabs.indexWhere((t) => t is ToolTab && t.toolId == _pid);
    if (idx >= 0) tabs.add(SetCurrentTab(idx));
    await _pumpFor(tester, const Duration(seconds: 3));
    logState('re-enabled, switched to ב-7883');
    await _shot(tester, '${_phase}_3_workspace_b_after_reenable');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
