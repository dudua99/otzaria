// Local-only helper for the #7883 real-app screenshots (never committed).
// Drives the real Otzaria Linux app with two windows: a tab of the plugin in
// the main window and one in a second window, then the disable / delete flow.
// Runs INSIDE the real app (real binding, so multi-window works):
// flutter build linux --debug -t integration_test/shots_7883_main.dart
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>
//   --dart-define=ARCHIVE=<path>   then run build/linux/x64/debug/bundle/otzaria

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart' show find, Finder;
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/core/windowing/multiview/view_window_registry.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/services/plugin_unsaved_changes_registry.dart';
import 'package:otzaria/plugins/view/plugin_actions.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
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
import 'package:otzaria/widgets/dialogs/app_dialogs.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _archive = String.fromEnvironment('ARCHIVE');
const _after = _phase == 'after';
const _out = String.fromEnvironment('OUT_DIR');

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


Future<void> _pumpFor(Object? _, Duration d) => Future<void>.delayed(d);

Future<bool> _waitUntil(
  Object? _,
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
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  return true;
}

int _pointer = 500;

/// A touch tap through the real gesture system, in the view of the element
/// (the same events WidgetTester.tap dispatches).
Future<void> _tapFinder(Finder f) async {
  final el = f.evaluate().last;
  final box = el.renderObject! as RenderBox;
  final center = box.localToGlobal(box.size.center(Offset.zero));
  final viewId = View.of(el).viewId;
  final p = _pointer++;
  GestureBinding.instance.handlePointerEvent(PointerDownEvent(
      pointer: p, position: center, viewId: viewId, kind: PointerDeviceKind.touch));
  await Future<void>.delayed(const Duration(milliseconds: 80));
  GestureBinding.instance.handlePointerEvent(PointerUpEvent(
      pointer: p, position: center, viewId: viewId, kind: PointerDeviceKind.touch));
}

Future<String> _sh(String cmd) async {
  final r = await Process.run('bash', ['-c', cmd]);
  return '${r.stdout}${r.stderr}'.trim();
}

/// X window id of the window whose left edge is at [x0] (the main one at 0).
Future<String?> _xWindowAt(int maxX) async {
  final ids = (await _sh('xdotool search --onlyvisible --classname otzaria')).split('\n');
  for (final id in ids) {
    if (id.trim().isEmpty) continue;
    final g = await _sh('xdotool getwindowgeometry --shell $id');
    final x = int.tryParse(RegExp(r'X=(-?\d+)').firstMatch(g)?.group(1) ?? '');
    if (x != null && x < maxX) return id.trim();
  }
  return null;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=${_busyTexts()} '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(AppDialog).evaluate().length}',
  );
}

const _pid = 'com.otzaria.design-gallery';

Future<void> _shot(Object? _, String name) async {
  await Future<void>.delayed(const Duration(milliseconds: 1500));
  // every view composites in each frame: push fresh frames so the last
  // state is swapped to the screen before the capture
  for (var i = 0; i < 6; i++) {
    WidgetsBinding.instance.scheduleForcedFrame();
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'windows=${AppWindowKeys.registered.length} '
    'errorWidgets=${find.byType(ErrorWidget).evaluate().length}',
  );
  final geo = await _sh('for i in \$(xdotool search --onlyvisible --classname otzaria); do xdotool getwindowgeometry \$i | tr "\\n" " "; echo; done');
  _note('xwindows: ${geo.replaceAll('\n', ' || ')}');
  final out = await _sh('import -window root $_out/$name.png && identify -format "%wx%h" $_out/$name.png');
  _note('captured $name $out');
}

List<String> _dialogTexts() {
  final out = <String>[];
  for (final d in find.byType(AppDialog).evaluate()) {
    for (final e in find
        .descendant(of: find.byWidget(d.widget), matching: find.byType(RichText))
        .evaluate()) {
      final t = (e.widget as RichText).text.toPlainText().trim();
      if (t.isNotEmpty) out.add(t.replaceAll('\n', ' | '));
    }
  }
  return out;
}

void main() {
  app.main(const <String>[]);
  unawaited(_run().catchError((Object e, StackTrace st) {
    _note('EXCEPTION $e\n$st');
    File('$_dir/finished.txt').writeAsStringSync('fail');
    exit(9);
  }));
}

Future<void> _run() async {
    const tester = null;
    await _waitUntil(tester, () {
      try {
        return find.byType(App).evaluate().isNotEmpty;
      } catch (_) {
        return false;
      }
    });
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath archive=$_archive exists=${File(_archive).existsSync()}');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = find.byType(App).evaluate().first;
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final plugins = ctx.read<PluginSystemBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await _tapFinder(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('dialogs at start: ${find.byType(AppDialog).evaluate().length}');
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} platform=$defaultTargetPlatform');
    _note('windows at start: ${AppWindowKeys.registered.map((w) => w.id).toList()}');
    // windows restored from an earlier run: close them, start from one window
    for (final w in ViewWindowRegistry.instance.windows) {
      await w.requestClose();
    }
    await _waitUntil(tester, () => AppWindowKeys.registered.length == 1,
        timeout: const Duration(seconds: 20), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('windows after closing restored ones: ${AppWindowKeys.registered.map((w) => w.id).toList()}');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs at start: ${tabs.state.tabs.length}');
    await windowManager.setSize(const Size(960, 1000));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _uiCheck('$_phase/startup');
    plugins.stream.listen((s) {
      final saved = s is PluginSystemLoaded
          ? s.plugins.where((p) => p.pluginId == _pid).map((p) => p.savedEnabled).firstOrNull
          : null;
      _note('pluginState -> ${s.runtimeType} savedEnabled=$saved');
    });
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
      await _tapFinder(find.descendant(of: screen, matching: find.text('התקן')).last);
      await _waitUntil(tester,
          () => plugins.state is PluginSystemLoaded && installed(),
          timeout: const Duration(seconds: 60));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('installed via InstallPluginRequested + התקן');
    }
    dynamic plugin() => (plugins.state as PluginSystemLoaded)
        .plugins
        .firstWhere((p) => p.pluginId == _pid);
    bool savedEnabled() => plugin().savedEnabled as bool;
    if (!savedEnabled()) {
      plugins.add(EnablePluginRequested(_pid));
      await _waitUntil(tester, savedEnabled, timeout: const Duration(seconds: 20));
    }
    final name = plugin().name as String;
    _note('plugin $_pid name=$name enabled=${plugin().enabled} savedEnabled=${savedEnabled()}');

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == 'ברכות');
    tabs.add(AddTab(TextBookTab(book: book, index: 0, commentators: const [], splitedView: false)));
    await _pumpFor(tester, const Duration(seconds: 3));
    tabs.add(AddTab(ToolTab(toolId: _pid, title: name)));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 6));

    // the second window, with its own tab of the plugin, to the right
    final opened = await WindowOpener.current.openWindow(
      tab: ToolTab(toolId: _pid, title: name),
      bounds: (left: 960, top: 0, width: 960, height: 1000),
      inheritPlacement: false,
    );
    _note('second window opened=$opened');
    await _waitUntil(tester, () => AppWindowKeys.registered.length >= 2,
        timeout: const Duration(seconds: 30), throwOnTimeout: false);
    await _pumpFor(tester, const Duration(seconds: 8));
    final second = AppWindowKeys.registered
        .where((w) => w.id != AppWindowId.primary)
        .where((w) => w.navigator.currentContext?.read<TabsBloc>().state.tabs
            .any((t) => t is ToolTab && t.toolId == _pid) ?? false)
        .firstOrNull;
    if (second == null) _abort('no second window: ${AppWindowKeys.registered.map((w) => w.id).toList()}', 5);
    final tabs2 = second.navigator.currentContext!.read<TabsBloc>();

    ToolTab? pluginTab(TabsBloc b) => b.state.tabs
        .whereType<ToolTab>()
        .where((t) => t.toolId == _pid)
        .firstOrNull;
    void logTabs(String label) {
      String list(TabsBloc b) => b.state.tabs
          .map((t) => '${t.runtimeType}:${t.title}')
          .toList()
          .toString();
      _note('$label main=${list(tabs)} second=${list(tabs2)} '
          'savedEnabled=${savedEnabled()} '
          'disabledMsg=${find.textContaining('מושבת').evaluate().length} '
          'closeTabBtn=${find.text('סגור כרטיסייה').evaluate().length}');
    }

    final mainKey = (pluginId: _pid, instanceId: pluginTab(tabs)!.instanceId);
    final secondKey = (pluginId: _pid, instanceId: pluginTab(tabs2)!.instanceId);
    _note('instances main=${mainKey.instanceId} second=${secondKey.instanceId}');
    logTabs('two windows');
    await _shot(tester, '${_phase}_0_two_windows');

    BuildContext navCtx() => AppWindowKeys.registered
        .firstWhere((w) => w.id == AppWindowId.primary)
        .navigator
        .currentContext!;
    final dialog = find.byType(AppDialog);
    // dialog shots with the book tab active in the main window (the plugin
    // tab stays open there), so the dialog reads over the book text
    tabs.add(SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 3));
    logTabs('book tab active in main, current=${tabs.state.currentTabIndex}');
    Future<void> openToggle(String label) async {
      unawaited(Future.sync(() => togglePluginEnabled(navCtx(), plugin())));
      await _waitUntil(tester, () => dialog.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$label dialogs=${dialog.evaluate().length} texts=${_dialogTexts()}');
    }

    Future<void> tapButton(String text) async {
      final f = find.descendant(of: dialog, matching: find.text(text));
      _note('tap "$text" found=${f.evaluate().length}');
      await _tapFinder(f.last);
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    final registry = PluginUnsavedChangesRegistry.instance;
    if (_after) {
      // (1) the switch "disable": one warning with both tabs
      await openToggle('A disable warning');
      await _shot(tester, 'after_1_disable_warning');
      await tapButton('ביטול');
      logTabs('A after cancel');

      // (2) the same, when the plugin reported unsaved edits (the exact call
      // the bridge makes for ui.setUnsavedChanges)
      registry.set(mainKey, hasChanges: true, message: 'טיוטת הערה בגלריה עדיין לא נשמרה');
      await openToggle('B warning with unsaved');
      await _shot(tester, 'after_2_warning_unsaved');
      await tapButton('ביטול');
      logTabs('B after cancel');
      registry.set(mainKey, hasChanges: false);

      // (3) the delete dialog with the lines of the tabs
      unawaited(showDeletePluginDialog(navCtx(), plugin()));
      await _waitUntil(tester, () => dialog.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('C delete dialog texts=${_dialogTexts()}');
      await _shot(tester, 'after_3_delete_dialog');
      await tapButton('ביטול');
      logTabs('C after cancel installed=${installed()}');

      // an edit made while the warning is open stops the action
      await openToggle('D warning before the late edit');
      registry.set(secondKey, hasChanges: true, message: 'עריכה בחלון השני');
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await tapButton('המשך');
      await _pumpFor(tester, const Duration(seconds: 2));
      final snackTexts = [
        for (final s in find.byType(SnackBar).evaluate())
          for (final e in find
              .descendant(of: find.byWidget(s.widget), matching: find.byType(RichText))
              .evaluate())
            (e.widget as RichText).text.toPlainText().replaceAll('\n', ' | '),
      ];
      _note('D snack=$snackTexts stoppedText=${[for (final e in find.textContaining('לא בוצע').evaluate()) (e.widget is Text ? (e.widget as Text).data : (e.widget as RichText).text.toPlainText())?.replaceAll('\n', ' | ')]}');
      logTabs('D after late edit');
      await _shot(tester, 'after_3b_late_edit_stopped');
      registry.set(secondKey, hasChanges: false);
      // the "stopped" message is a list (has a line break), so it stays until
      // the user closes it: close it, as the user would, before the next step
      UiSnack.hide();
      final gone = await _waitUntil(tester,
          () => find.textContaining('לא בוצע').evaluate().isEmpty,
          timeout: const Duration(seconds: 60), throwOnTimeout: false);
      _note('D stopped message gone=$gone');
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    if (!_after) {
      unawaited(showDeletePluginDialog(navCtx(), plugin()));
      await _waitUntil(tester, () => dialog.evaluate().isNotEmpty,
          timeout: const Duration(seconds: 20), throwOnTimeout: false);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('C delete dialog texts=${_dialogTexts()}');
      await _shot(tester, 'before_3_delete_dialog');
      await tapButton('ביטול');
      logTabs('C after cancel installed=${installed()}');
    }

    // (4) continue: disable for real. Record the saved choice in the database
    // at the moment each window removes its tab.
    final events = <String>[];
    StreamSubscription<dynamic> watch(TabsBloc b, String w) => b.stream.listen((s) {
          if (pluginTab(b) == null && !events.any((e) => e.startsWith(w))) {
            plugins.repository.getPlugin(_pid).then((p) {
              final e = '$w tab gone; database savedEnabled=${p?.savedEnabled}';
              events.add(e);
              _note('E $e');
            });
          }
        });
    final s1 = watch(tabs, 'main');
    final s2 = watch(tabs2, 'second');
    if (_after) {
      await openToggle('E disable warning');
      await tapButton('המשך');
    } else {
      togglePluginEnabled(navCtx(), plugin());
    }
    await _waitUntil(tester, () => !savedEnabled(), timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 5));
    _note('E events=$events');
    logTabs('E after disable');
    // on dev the tabs stay: show the plugin tab in each window
    for (final b in [tabs, tabs2]) {
      final i = b.state.tabs.indexWhere((t) => t is ToolTab && t.toolId == _pid);
      if (i >= 0) b.add(SetCurrentTab(i));
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    await _shot(tester, '${_phase}_4_after_disable');
    await s1.cancel();
    await s2.cancel();

    if (_after) {
      // Ctrl+Shift+T does not bring the closed plugin tab back
      final before = tabs.state.tabs.length;
      final mainWid = await _xWindowAt(100);
      _note('F main X window=$mainWid');
      _note('F xdotool: ' + await _sh('xdotool windowactivate --sync $mainWid; sleep 1; xdotool key --clearmodifiers ctrl+shift+t'));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('F ctrl+shift+T tabs $before -> ${tabs.state.tabs.length} pluginTab=${pluginTab(tabs) != null}');
      for (final w in AppWindowKeys.registered) {
        final b = w.navigator.currentContext?.read<TabsBloc>();
        _note('F window ${w.id} tabs=${b?.state.tabs.map((t) => '${t.runtimeType}:${t.title}').toList()}');
      }
      _note('F disabledMsg=${find.textContaining('מושבת').evaluate().length}');
      logTabs('F after ctrl+shift+T');
      // positive control: a tab the user closes IS brought back by the same keys
      final book2 = tabs.state.tabs.first;
      tabs.add(RemoveTab(book2));
      await _pumpFor(tester, const Duration(seconds: 2));
      final n0 = tabs.state.tabs.length;
      _note('F2 xdotool: ' + await _sh('xdotool windowactivate --sync $mainWid; sleep 1; xdotool key --clearmodifiers ctrl+shift+t'));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('F2 control: user-closed "${book2.title}" then ctrl+shift+T: tabs $n0 -> ${tabs.state.tabs.length}');
      logTabs('F2 after control');

      // enable again works
      unawaited(Future.sync(() => togglePluginEnabled(navCtx(), plugin())));
      await _waitUntil(tester, savedEnabled, timeout: const Duration(seconds: 30));
      await _pumpFor(tester, const Duration(seconds: 3));
      tabs.add(AddTab(ToolTab(toolId: _pid, title: name)));
      await _pumpFor(tester, const Duration(seconds: 6));
      logTabs('G enabled again, new tab');
      await _shot(tester, 'after_5_enabled_again');
    }

    // leave the data root as it was: tabs closed, plugin enabled
    tabs2.add(RemoveTabs(List.of(tabs2.state.tabs)));
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    if (!savedEnabled()) plugins.add(EnablePluginRequested(_pid));
    await _pumpFor(tester, const Duration(seconds: 4));
    for (final w in ViewWindowRegistry.instance.windows) {
      await w.requestClose();
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('windows at end: ${AppWindowKeys.registered.map((w) => w.id).toList()}');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await Future<void>.delayed(const Duration(seconds: 1));
    exit(0);
}
