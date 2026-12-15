DONE

# 7339r2s — real-app shots for 7339r2 (fix/plugin-entrypoint-missing-message-7339)

- Ubuntu 24.04 native, 4 CPU, Flutter 3.50.1, rustc 1.100.1, WPE 2.48.7 + lunar libs + libjpeg62 (SHOTS.md recipe, nothing new); Xvfb 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1280x800 DPR 1
- BEFORE upstream/dev 1b20b60960734116b1d5e9aa710216046c51c59b; AFTER branch head 51ede00560a030241d9c6495326badc75739ed21 (6 commits on that same dev sha)
- Library v41-20261126162443 (sha256 verified), no search index
- Plugin: /root/shots/plug_entry (manifest id local.shots.entry, no permissions, network disabled, entrypoint index.html) packed with PluginPackager.packDirectory, installed via InstallPluginRequested + tapping 'התקן' in the real install dialog (source=packaged)
- Shots: qa-shots/7339r2-real @ a792943ffc5e4f5ddbdac7942e2a035cef47af53 (parent c9cdc1e9f is an empty-tree commit from a path mistake; fixed on top, no force push)
- Extra run 'after2' = AFTER build with debugForcePluginWebViewFailureFileLog=true only to capture the errors.txt section (debug builds only debugPrint); its PNGs were not pushed

## before log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 1
packed /root/shots/local.shots.entry-1.0.0.otzplugin files=2
install dialog: [התקנת תוסף: תוסף לדוגמה@621,167,219x23, התקנת תוסף: תוסף לדוגמה@621,167,219x23]
plugin installed id=local.shots.entry source=packaged dev=false installPath=/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW entry=/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
entry exists=true
ok tab=local.shots.entry webview rect=0,40,1205x760
ok_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=2 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=1 missingTitle=[] reinstallHint=[]
ready ok_light window=1280x800
deleted /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html; exists=false releaseDirExists=true
missing_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=2 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=0 missingTitle=[] reinstallHint=[]
ready missing_light window=1280x800
missing_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=2 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=0 missingTitle=[] reinstallHint=[]
ready missing_dark window=1280x800
finished

21:37:12 watching /tmp/shots_before
21:38:43 captured ok_light wid=8388611 size=1280x800
21:38:59 captured missing_light wid=8388611 size=1280x800
21:39:13 captured missing_dark wid=8388611 size=1280x800
21:39:18 finished

```
## after log
```
paths lib=/root/.local/share/otzaria/books expected=/root/.local/share/otzaria/books
tour visible: 0
plugin installed id=local.shots.entry source=packaged dev=false installPath=/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW entry=/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
restored entry from previous phase
entry exists=true
ok tab=local.shots.entry webview rect=0,40,1205x760
ok_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=0 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=1 missingTitle=[] reinstallHint=[]
ready ok_light window=1280x800
deleted /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html; exists=false releaseDirExists=true
missing_light: screen=Screen.reading brightness=Brightness.light railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=0 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=0 missingTitle=[קובץ הפתיחה של התוסף חסר@496,420,213x24, קובץ הפתיחה של התוסף חסר@496,420,213x24] reinstallHint=[⁦/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html⁩
אפשר להסיר את התוסף ולהתקין אותו מחדש.@299,452,606x40, ⁦/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html⁩
אפשר להסיר את התוסף ולהתקין אותו מחדש.@299,452,606x40]
ready missing_light window=1280x800
missing_dark: screen=Screen.reading brightness=Brightness.dark railLabels=[ספרייה, איתור, עיון*, חיפוש, כלים, הגדרות] indexingTexts=0 progress=0 snackbars=0 dialogs=0 pluginTabPages=1 inAppWebViews=0 missingTitle=[קובץ הפתיחה של התוסף חסר@496,420,213x24, קובץ הפתיחה של התוסף חסר@496,420,213x24] reinstallHint=[⁦/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html⁩
אפשר להסיר את התוסף ולהתקין אותו מחדש.@299,452,606x40, ⁦/root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html⁩
אפשר להסיר את התוסף ולהתקין אותו מחדש.@299,452,606x40]
ready missing_dark window=1280x800
finished

21:40:01 watching /tmp/shots_after
21:41:56 captured ok_light wid=8388611 size=1280x800
21:42:12 captured missing_light wid=8388611 size=1280x800
21:42:26 captured missing_dark wid=8388611 size=1280x800
21:42:30 finished

```
## console (after): Plugin WebView failure lines
```
Plugin WebView failure [Plugin entrypoint missing]: Entrypoint file not found: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
Plugin WebView failure [Plugin entrypoint missing]: Entrypoint file not found: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html

```
## errors.txt new sections (after2)
```
=== Plugin entrypoint missing 2026-12-15T21:45:33.047182 ===
Version: 0.9.98+99803
Exception: Entrypoint file not found: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
Plugin: local.shots.entry
Version: 1.0.0
Source: packaged
StorageOrigin: isolated
InstallPath: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW
ReleaseDir: .release-LEIHMW
InstallDirExists: true
UpdatedAt: 2026-12-15T21:38:21.558785

=== Plugin entrypoint missing 2026-12-15T21:45:46.652177 ===
Version: 0.9.98+99803
Exception: Entrypoint file not found: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
Plugin: local.shots.entry
Version: 1.0.0
Source: packaged
StorageOrigin: isolated
InstallPath: /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW
ReleaseDir: .release-LEIHMW
InstallDirExists: true
UpdatedAt: 2026-12-15T21:38:21.558785


```
## OCR / pixel checks
```
before_ok_light / after_ok_light: 'תוסף לדוגמה הדף של התוסף נטען כרגיל.' ; diff only in a 350x142 box (first-run indexing toast in BEFORE)
before_missing_*: content area OCR = only the indexing toast; crop 760x260 stddev 0 (blank)
after_missing_light/dark: 'קובץ הפתיחה של התוסף חסר /root/.local/share/otzaria/plugins/installed/local.shots.entry/.release-LEIHMW/index.html אפשר להסיר את התוסף ולהתקין אותו מחדש.'
```
## PNGs
```
after_missing_dark.png 1280x800
after_missing_light.png 1280x800
after_ok_light.png 1280x800
before_missing_dark.png 1280x800
before_missing_light.png 1280x800
before_ok_light.png 1280x800
crop_after_missing_dark.png 760x260
crop_after_missing_light.png 760x260
crop_before_missing_dark.png 760x260
crop_before_missing_light.png 760x260
missing_before_left_after_right_dark.png 1520x260
missing_before_left_after_right_light.png 1520x260

```
## Not as planned
- debug build (flutter test -d linux), not 'flutter build linux --release' as notes/7339r2s.md says; same as every SHOTS.md run. Hence the extra after2 run for errors.txt.
- PluginRuntimeDispatcher.controllerOf no longer exists on dev; the test waits for the InAppWebView widget instead and the plugin page text is verified by OCR.
- BEFORE was the first app start: indexing toast visible in the BEFORE full shots (indexingTexts=2), outside the plugin message area.

## Test file (shots_7339_test.dart, local only; after2 added `debugForcePluginWebViewFailureFileLog = true;` and its import)
```dart
// Local-only helper for the #7339 real-app screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/services/plugin_packager.dart';
import 'package:otzaria/plugins/view/plugin_tab_page.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:path/path.dart' as p;
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _pid = 'local.shots.entry';
const _plugDir = '/root/shots/plug_entry';

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

String _r(Rect r) =>
    '${r.left.round()},${r.top.round()},${r.width.round()}x${r.height.round()}';

List<String> _texts(String needle) => [
  for (final e in find
      .byWidgetPredicate(
        (w) =>
            (w is Text && (w.data ?? '').contains(needle)) ||
            (w is RichText && w.text.toPlainText().contains(needle)),
      )
      .evaluate())
    '${e.widget is Text ? (e.widget as Text).data : (e.widget as RichText).text.toPlainText()}'
        '@${e.renderObject is RenderBox && (e.renderObject as RenderBox).hasSize ? _r((e.renderObject as RenderBox).localToGlobal(Offset.zero) & (e.renderObject as RenderBox).size) : '?'}',
];

void _state(WidgetTester tester, String name) {
  final items = find.byType(NavRailItem).evaluate().toList();
  final labels = [
    for (final e in items)
      '${(e.widget as NavRailItem).label}${(e.widget as NavRailItem).isSelected ? '*' : ''}',
  ];
  final indexing = find
      .byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('אינדוקס'))
      .evaluate()
      .length;
  final nav = tester.element(find.byType(App)).read<NavigationBloc>().state;
  final dark = Theme.of(
    tester.element(find.byType(NavRailItem).first),
  ).brightness;
  _note(
    '$name: screen=${nav.currentScreen} brightness=$dark railLabels=$labels '
    'indexingTexts=$indexing progress=${find.byType(ProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(Dialog).evaluate().length} '
    'pluginTabPages=${find.byType(PluginTabPage).evaluate().length} '
    'inAppWebViews=${find.byType(InAppWebView).evaluate().length} '
    'missingTitle=${_texts('קובץ הפתיחה')} reinstallHint=${_texts('להתקין אותו מחדש')}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin entrypoint missing (#7339)', timeout: Timeout.none, (
    tester,
  ) async {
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('paths lib=$libPath expected=$expected');
    if (libPath != expected) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final navBloc = ctx.read<NavigationBloc>();
    final plugins = ctx.read<PluginSystemBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));

    InstalledPlugin? plugin() {
      final s = plugins.state;
      if (s is! PluginSystemLoaded) return null;
      for (final x in s.plugins) {
        if (x.pluginId == _pid) return x;
      }
      return null;
    }

    if (plugin() == null) {
      final pkg = await PluginPackager.packDirectory(
        directoryPath: _plugDir,
        outputPath: '/root/shots/$_pid-1.0.0.otzplugin',
        force: true,
      );
      _note('packed ${pkg.outputPath} files=${pkg.fileCount}');
      plugins.add(InstallPluginRequested(pkg.outputPath));
      final install = find.text('התקן');
      await _waitUntil(
        tester,
        () => install.evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60),
      );
      _note('install dialog: ${_texts('התקנת תוסף')}');
      await tester.tap(install.last);
      await _waitUntil(
        tester,
        () => plugin() != null,
        timeout: const Duration(seconds: 60),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
    }
    final pl = plugin()!;
    final entry = File(p.join(pl.installPath, pl.entrypointPath));
    _note(
      'plugin installed id=${pl.pluginId} source=${pl.sourceType} '
      'dev=${pl.isDevelopment} installPath=${pl.installPath} entry=${entry.path}',
    );
    if (!entry.existsSync()) {
      File(p.join(_plugDir, 'index.html')).copySync(entry.path);
      _note('restored entry from previous phase');
    }
    _note('entry exists=${entry.existsSync()}');

    Future<ToolTab> open() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = ToolTab(toolId: _pid, title: 'תוסף לדוגמה');
      tabs.add(AddTab(tab));
      navBloc.add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      return tab;
    }

    // shot 0: the installed plugin opens normally.
    final t0 = await open();
    await _waitUntil(
      tester,
      () => find.byType(InAppWebView).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 90),
    );
    await _pumpFor(tester, const Duration(seconds: 8));
    _note('ok tab=${t0.toolId} webview rect=${_r(tester.getRect(find.byType(InAppWebView).first))}');
    await _shot(tester, 'ok_light');

    // the entry file goes missing, then the tab is opened again.
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    entry.deleteSync();
    _note(
      'deleted ${entry.path}; exists=${entry.existsSync()} '
      'releaseDirExists=${Directory(pl.installPath).existsSync()}',
    );
    for (final dark in [false, true]) {
      settings.add(UpdateDarkMode(dark));
      await open();
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'missing_${dark ? 'dark' : 'light'}');
    }
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

```