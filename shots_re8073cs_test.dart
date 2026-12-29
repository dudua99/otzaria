// Local-only helper for the re8073cs real-app shots (never committed).
// Scenario: disable dialog with (1) unsaved changes in a plugin tab, (2) unreadable saved workspaces.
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
import 'package:otzaria/plugins/view/plugin_actions.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/plugins/services/plugin_unsaved_changes_registry.dart';
import 'package:otzaria/plugins/plugin_constants.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/workspaces/workspace_repository.dart';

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

List<String> _dialogTexts() {
  final out = <String>[];
  for (final d in find.byType(Dialog).evaluate()) {
    for (final e in find.descendant(of: find.byWidget(d.widget), matching: find.byType(RichText)).evaluate()) {
      final t = (e.widget as RichText).text.toPlainText().trim();
      if (t.isNotEmpty) out.add(t.replaceAll('\n', ' | '));
    }
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('re8073cs $_phase', timeout: Timeout.none, (tester) async {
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
    _note('start workspaces=${workspaces.state.workspaces.map((w) => '${w.name}:${w.tabs.length}').toList()} tabs=${tabs.state.tabs.length}');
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
    Future<void> ensureEnabled() async {
      if (!currentPlugin().savedEnabled) {
        plugins.add(EnablePluginRequested(_pid));
        await _waitUntil(tester, () => currentPlugin().savedEnabled,
            timeout: const Duration(seconds: 30));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
    }
    await ensureEnabled();
    var p = currentPlugin();
    _note('plugin ${p.pluginId} name=${p.name} enabled=${p.enabled} savedEnabled=${p.savedEnabled}');

    final library = await DataRepository.instance.library;
    final berachot = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == 'ברכות');

    void logState(String label) {
      final st = tabs.state;
      _note('$label tabs=${st.tabs.map(_desc).toList()} '
          'otherWindows=${InProcessTabDrops.current.peers(AppWindowId.primary).map((x) => x.tabCount).toList()} '
          'unsavedInRegistry=${_key == null ? '-' : PluginUnsavedChangesRegistry.instance.hasUnsavedChanges(_key!)} '
          'plugin.savedEnabled=${currentPlugin().savedEnabled} '
          'workspaces=${workspaces.state.workspaces.map((w) => '${w.name}${w.id == workspaces.state.activeWorkspaceId ? '*' : ''}:${w.tabs.map(_desc).toList()}').toList()}');
    }

    // ===== scenario 1: plugin tab with unsaved changes (reported by the plugin itself)
    tabs.add(AddTab(TextBookTab(book: berachot, index: 0, commentators: const [], splitedView: false)));
    await _pumpFor(tester, const Duration(seconds: 2));
    final pluginTab = ToolTab(toolId: _pid, title: p.name);
    tabs.add(AddTab(pluginTab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final key = (pluginId: _pid, instanceId: pluginTab.instanceId);
    _key = key;
    final reg = PluginUnsavedChangesRegistry.instance;
    final viaBridge = await _waitUntil(tester, () => reg.hasUnsavedChanges(key),
        timeout: const Duration(seconds: 45), throwOnTimeout: false);
    _note('unsaved via plugin JS ui.setUnsavedChanges: $viaBridge message=${reg.messageFor(key)}');
    if (!viaBridge) _abort('plugin did not report unsaved changes', 5);
    await _pumpFor(tester, const Duration(seconds: 3));
    logState('scenario1 before disable');

    final actionCtx = tester.element(find.byType(Scaffold).first);
    final dynamic disabling1 = (togglePluginEnabled as dynamic)(actionCtx, p);
    await _pumpFor(tester, const Duration(seconds: 3));
    var dialogs = find.byType(Dialog).evaluate().length;
    _note('scenario1 dialog: dialogs=$dialogs texts=${_dialogTexts()}');
    await _shot(tester, '1_disable_unsaved', dialogs: dialogs);
    if (dialogs > 0) {
      await tester.tap(find.text('ביטול').last);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('scenario1: tapped ביטול');
    }
    if (disabling1 is Future) await disabling1;
    await _pumpFor(tester, const Duration(seconds: 4));
    logState('scenario1 after');

    // ===== scenario 2: no plugin tab open, saved workspaces unreadable
    await ensureEnabled();
    reg.set(key, hasChanges: false);
    tabs.add(RemoveTabs([for (final t in tabs.state.tabs) if (t is ToolTab) t]));
    await _pumpFor(tester, const Duration(seconds: 3));
    final store = UserStateListStore();
    final original = await store.readDecoded<String?>(WorkspaceRepository.boxName, WorkspaceRepository.workspacesKey, (s) => s);
    _note('scenario2 original workspaces payload length=${original?.length}');
    await UserStateDatabase.instance.enqueueWrite([
      UserStateListStore.upsertStatement(WorkspaceRepository.boxName, WorkspaceRepository.workspacesKey, '[{"damaged'),
    ]);
    Object? readError;
    try {
      await store.read(WorkspaceRepository.boxName, WorkspaceRepository.workspacesKey);
    } catch (e) {
      readError = e;
    }
    _note('scenario2 workspaces row damaged; read error=${readError?.runtimeType}');
    p = currentPlugin();
    logState('scenario2 before disable');
    final dynamic disabling2 = (togglePluginEnabled as dynamic)(actionCtx, p);
    await _pumpFor(tester, const Duration(seconds: 3));
    dialogs = find.byType(Dialog).evaluate().length;
    _note('scenario2 dialog: dialogs=$dialogs texts=${_dialogTexts()}');
    await _shot(tester, '2_disable_workspaces_unreadable', dialogs: dialogs);
    if (dialogs > 0) {
      await tester.tap(find.text('ביטול').last);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('scenario2: tapped ביטול');
    }
    if (disabling2 is Future) await disabling2;
    await _pumpFor(tester, const Duration(seconds: 3));
    if (original != null) {
      await UserStateDatabase.instance.enqueueWrite([
        UserStateListStore.upsertStatement(WorkspaceRepository.boxName, WorkspaceRepository.workspacesKey, original),
      ]);
    }
    _note('scenario2 payload restored readable=${(await store.read(WorkspaceRepository.boxName, WorkspaceRepository.workspacesKey)).length}');
    logState('scenario2 after');
    await ensureEnabled();

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

PluginInstanceKey? _key;
