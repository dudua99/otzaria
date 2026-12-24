DONE

# Real-app QA #7883 (7883t)

Ubuntu 24.04 native, Flutter 3.50.1, CI Build (Linux) deps + clang-14, WPE 2.48.7 + lunar libs + libjpeg.so.62; Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8, RUST_BACKTRACE unset. Library v41-20261126162443 DB (sha256 OK), no index. Window 1400x900. Code: fix/close-disabled-plugin-tabs-7883 @ ce1425b0a (lib = 5c7ca496e). Plugin: design-gallery packed like 7883s.

PNGs qa-shots/7883t-real @ 8d2058c99302b18c4f5bda0e8ffb2a2a578d4941:
7883t_2_disable_dialog.png 1400x900
7883t_3_after_restart_reenable_workspace.png 1400x900
7883t_1_safe_mode_tab_kept.png 1400x900

## [SHOTS] setup
```
phase=setup lib=/root/.local/share/otzaria/books archive=/tmp/w/pkg/design-gallery.otzplugin
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
setup/start safeMode=false plugin=not installed tabs=[] closedHistory=[] workspaces=[שולחן עבודה 1*:[]]
setup/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
setup done safeMode=false plugin=enabled=true savedEnabled=true tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
finished
01:03:59 watching /tmp/shots_setup
01:06:28 finished
```

## [SHOTS] safemode
```
phase=safemode lib=/root/.local/share/otzaria/books archive=/tmp/w/pkg/design-gallery.otzplugin
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
safemode/start safeMode=true plugin=enabled=false savedEnabled=true tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
safemode/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
safe mode after 10 s safeMode=true plugin=enabled=false savedEnabled=true tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
pre-shot 7883t_1_safe_mode_tab_kept navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7883t_1_safe_mode_tab_kept window=1400x900 errorWidgets=0
finished
01:13:13 watching /tmp/shots_safemode
01:14:40 captured 7883t_1_safe_mode_tab_kept wid=8388611 size=1400x900
01:14:41 finished
```

## [SHOTS] disable
```
phase=disable lib=/root/.local/share/otzaria/books archive=/tmp/w/pkg/design-gallery.otzplugin
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
disable/start safeMode=false plugin=enabled=true savedEnabled=true tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
disable/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
normal start, before disable safeMode=false plugin=enabled=true savedEnabled=true tabs=[ToolTab:גלריית עיצוב(pinned)] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[ToolTab:גלריית עיצוב, TextBookTab:שבת]]
disable dialog: dialogs=1 warningTexts=1 title=1
pre-shot 7883t_2_disable_dialog navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready 7883t_2_disable_dialog window=1400x900 errorWidgets=0
after disable safeMode=false plugin=enabled=false savedEnabled=false tabs=[] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[TextBookTab:שבת]]
finished
01:14:41 watching /tmp/shots_disable
01:16:08 captured 7883t_2_disable_dialog wid=8388611 size=1400x900
01:16:14 finished
```

## [SHOTS] restart
```
phase=restart lib=/root/.local/share/otzaria/books archive=/tmp/w/pkg/design-gallery.otzplugin
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
restart/start safeMode=false plugin=enabled=false savedEnabled=false tabs=[] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[TextBookTab:שבת]]
restart/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
restart, plugin still disabled safeMode=false plugin=enabled=false savedEnabled=false tabs=[] closedHistory=[] workspaces=[שולחן עבודה 1*:[], ש-7883t:[TextBookTab:שבת]]
re-enabled after restart, switched to ש-7883t safeMode=false plugin=enabled=true savedEnabled=true tabs=[TextBookTab:שבת] closedHistory=[] workspaces=[שולחן עבודה 1:[], ש-7883t*:[TextBookTab:שבת]]
pre-shot 7883t_3_after_restart_reenable_workspace navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7883t_3_after_restart_reenable_workspace window=1400x900 errorWidgets=0
finished
01:16:14 watching /tmp/shots_restart
01:17:45 captured 7883t_3_after_restart_reenable_workspace wid=8388611 size=1400x900
01:17:45 finished
```

## Harness (local only, never committed)
```dart
// Local-only QA helper for #7883 round 2 (7883t), never committed.
// Phases: setup | safemode | disable | restart (one app launch each, same data root).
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
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/utils/plugin_safe_mode.dart';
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


const _wsName = 'ש-7883t';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('7883t $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(_phase == 'safemode' ? const ['--safe-mode'] : const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath archive=$_archive');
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
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode}');
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _waitUntil(tester, () => plugins.state is PluginSystemLoaded);
    await _waitUntil(tester, () => !workspaces.state.isLoading);
    await _pumpFor(tester, const Duration(seconds: 3));

    InstalledPluginView? plugin() {
      final s = plugins.state;
      if (s is! PluginSystemLoaded) return null;
      for (final p in s.plugins) {
        if (p.pluginId == _pid) {
          return (enabled: p.enabled, savedEnabled: p.savedEnabled, name: p.name, raw: p);
        }
      }
      return null;
    }

    void logState(String label) {
      final p = plugin();
      _note('$label safeMode=${PluginSafeMode.isActive} plugin=${p == null ? 'not installed' : 'enabled=${p.enabled} savedEnabled=${p.savedEnabled}'} '
          'tabs=${tabs.state.tabs.map(_desc).toList()} closedHistory=${tabs.recentlyClosedTabs.map(_desc).toList()} '
          'workspaces=${workspaces.state.workspaces.map((w) => '${w.name}${w.id == workspaces.state.activeWorkspaceId ? '*' : ''}${w.isPinned ? '(pinned)' : ''}:${w.tabs.map(_desc).toList()}').toList()}');
    }

    logState('$_phase/start');
    _uiCheck('$_phase/startup');

    if (_phase == 'setup') {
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
      if (plugin() == null) {
        plugins.add(InstallPluginRequested(_archive, isUserInitiated: true));
        final screen = find.byType(PluginInstallScreen);
        final ok = await _waitUntil(tester, () => screen.evaluate().isNotEmpty,
            timeout: const Duration(seconds: 60), throwOnTimeout: false);
        if (!ok) _abort('install dialog did not open', 4);
        await _pumpFor(tester, const Duration(seconds: 2));
        await tester.tap(find.descendant(of: screen, matching: find.text('התקן')).last);
        await _waitUntil(tester, () => plugin() != null,
            timeout: const Duration(seconds: 60));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      if (!plugin()!.savedEnabled) {
        plugins.add(EnablePluginRequested(_pid));
        await _waitUntil(tester, () => plugin()!.savedEnabled);
      }
      final name = plugin()!.name;
      final library = await DataRepository.instance.library;
      final shabbat = library.getAllBooks().whereType<TextBook>()
          .firstWhere((b) => b.title == 'שבת');
      workspaces.add(AddWorkspace(
        name: _wsName,
        tabs: [
          ToolTab(toolId: _pid, title: name),
          TextBookTab(book: shabbat, index: 0, commentators: const [], splitedView: false),
        ],
        currentTabIndex: 1,
      ));
      await _pumpFor(tester, const Duration(seconds: 2));
      tabs.add(AddTab(ToolTab(toolId: _pid, title: name, isPinned: true)));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 6));
      logState('setup done');
    } else if (_phase == 'safemode') {
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 6));
      logState('safe mode after 10 s');
      await _shot(tester, '7883t_1_safe_mode_tab_kept');
    } else if (_phase == 'disable') {
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      logState('normal start, before disable');
      final actionCtx = tester.element(find.byType(Scaffold).first);
      final disabling = togglePluginEnabled(actionCtx, plugin()!.raw);
      await _pumpFor(tester, const Duration(seconds: 2));
      final dialogs = find.byType(Dialog).evaluate().length;
      _note('disable dialog: dialogs=$dialogs warningTexts=${find.textContaining('נמצאו כרטיסיות פתוחות').evaluate().length} title=${find.text('להשבית את התוסף?').evaluate().length}');
      if (dialogs > 0) {
        await _shot(tester, '7883t_2_disable_dialog', dialogs: dialogs);
        await tester.tap(find.text('השבת').last);
      }
      await disabling;
      await _waitUntil(tester, () => plugin()?.savedEnabled == false,
          timeout: const Duration(seconds: 30));
      await _pumpFor(tester, const Duration(seconds: 5));
      logState('after disable');
    } else if (_phase == 'restart') {
      logState('restart, plugin still disabled');
      plugins.add(EnablePluginRequested(_pid));
      await _waitUntil(tester, () => plugin()?.savedEnabled == true,
          timeout: const Duration(seconds: 30));
      await _pumpFor(tester, const Duration(seconds: 3));
      final w = workspaces.state.workspaces.lastWhere((w) => w.name == _wsName);
      workspaces.add(SwitchToWorkspace(
        sourceWorkspaceId: workspaces.state.activeWorkspaceId,
        targetWorkspaceId: w.id,
        readCurrentTabs: () => (
          tabs: tabs.state.tabs,
          activeTabIndex: tabs.state.currentTabIndex,
          activePane: tabs.state.activePaneSide,
        ),
      ));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 6));
      logState('re-enabled after restart, switched to $_wsName');
      await _shot(tester, '7883t_3_after_restart_reenable_workspace');
    }

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

typedef InstalledPluginView = ({bool enabled, bool savedEnabled, String name, InstalledPlugin raw});
```
