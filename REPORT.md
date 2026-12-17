DONE

# 7673b — real-app shots: plugin UI components sub-menu (issue #7673 part 2)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores, 15 GiB; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF, built from the github release tarball — the /archive/ URL is 403); Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (window 1280x800, view 2560x1600, dpr 2.0); RUST_BACKTRACE unset; font NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library: SeforimLibrary v41-20261126162443 (DB + search index, all sha256 verified).
BEFORE = upstream/dev e0293da15. AFTER = the branch's 2 commits cherry-picked on e0293da15 (c3877dba8 = 759402b84 + 706685465 of feat/plugin-ui-component-permissions-7673). The screenshot test lived only in the local checkout.

Demo plugin (saved by the test through PluginRegistryRepository, removed at the end): id demo.ui.components, permissions app.startup_contributions + reader.toolbar + reader.context_menu (all granted), contributes.startup: 2 toolbar buttons (פקד ראשון / פקד שני, openPlugin) + 1 context menu item. Reader: ברכות, section 10.

Not as planned: run 1 of BEFORE failed opening the dialog (context above the Navigator) — fixed in the test (context of the nav rail label) and re-run; the watcher of the failed run stayed alive, so watch.log of BEFORE has every line twice (same file captured twice, harmless).

## Programmatic checks (ImageMagick compare, no image viewing)
- before_2_toolbar vs after_2_toolbar: 0 px differ, diff bbox 1x1-1-1
- after_2_toolbar vs after_4_toolbar_component_off: 8330 px differ, diff bbox 1664x48+220+112
- after_4_toolbar_component_off vs after_6_toolbar_area_off: 8366 px differ, diff bbox 1665x48+131+112
- before_1_dialog vs after_1_dialog: 950786 px differ, diff bbox 1120x1360+720+120
- after_1_dialog vs after_3_dialog_component_off: 9138 px differ, diff bbox 1664x1024+220+112
- after_3_dialog_component_off vs after_5_dialog_area_off: 668301 px differ, diff bbox 1637x1123+131+112

## PNGs (qa-shots/7673b-real @ 801c80bd8)
```
after_1_dialog.png 2560x1600
after_2_toolbar.png 2560x1600
after_3_dialog_component_off.png 2560x1600
after_4_toolbar_component_off.png 2560x1600
after_5_dialog_area_off.png 2560x1600
after_6_toolbar_area_off.png 2560x1600
before_1_dialog.png 2560x1600
before_2_toolbar.png 2560x1600
crop_after_2_toolbar.png 2560x260
crop_after_4_toolbar_component_off.png 2560x260
crop_after_6_toolbar_area_off.png 2560x260
dialog_before_left_after_right.png 5120x1600
toolbar_states_both_component_off_area_off.png 2560x780
```

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 settingsLanguage=null
tour visible: 0
2_toolbar toolbarRegistry=[demo.ui.components/first, demo.ui.components/second] tooltipFirst=1 tooltipSecond=1
pre-shot 2_toolbar navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=0
ready 2_toolbar window=1280x800 view=2560x1600 dpr=2.0
1_dialog dialog cards: requested=true uiCard=false switches={הוספת רכיבים לתוכנה: true, פקדים בשורת העיון: true, פריטים בתפריט הטקסט: true}
pre-shot 1_dialog navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=1
ready 1_dialog window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
13:10:28 watching /root/work/s_before
13:11:29 captured 2_toolbar wid=12582915 size=2560x1600
13:11:29 captured 2_toolbar wid=12582915 size=2560x1600
13:11:39 captured 1_dialog wid=12582915 size=2560x1600
13:11:39 captured 1_dialog wid=12582915 size=2560x1600
13:11:42 finished
13:11:42 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
env LANG=he_IL.UTF-8 GDK_SCALE=2 settingsLanguage=null
tour visible: 0
2_toolbar toolbarRegistry=[demo.ui.components/first, demo.ui.components/second] tooltipFirst=1 tooltipSecond=1
pre-shot 2_toolbar navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=0
ready 2_toolbar window=1280x800 view=2560x1600 dpr=2.0
1_dialog dialog cards: requested=true uiCard=true switches={הוספת רכיבים לתוכנה: true, פקדים בשורת העיון: true, פריטים בתפריט הטקסט: true, פקד ראשון: true, פקד שני: true}
pre-shot 1_dialog navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=1
ready 1_dialog window=1280x800 view=2560x1600 dpr=2.0
3_dialog_component_off dialog cards: requested=true uiCard=true switches={הוספת רכיבים לתוכנה: true, פקדים בשורת העיון: true, פריטים בתפריט הטקסט: true, פקד ראשון: false, פקד שני: true}
pre-shot 3_dialog_component_off navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=1
ready 3_dialog_component_off window=1280x800 view=2560x1600 dpr=2.0
4_toolbar_component_off toolbarRegistry=[demo.ui.components/second] tooltipFirst=0 tooltipSecond=1
pre-shot 4_toolbar_component_off navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=0
ready 4_toolbar_component_off window=1280x800 view=2560x1600 dpr=2.0
5_dialog_area_off dialog cards: requested=true uiCard=true switches={הוספת רכיבים לתוכנה: true, פקדים בשורת העיון: false, פריטים בתפריט הטקסט: true}
pre-shot 5_dialog_area_off navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=1
ready 5_dialog_area_off window=1280x800 view=2560x1600 dpr=2.0
6_toolbar_area_off toolbarRegistry=[] tooltipFirst=0 tooltipSecond=0
pre-shot 6_toolbar_area_off navRail he={ספרייה: 1, עיון: 1, חיפוש: 1, הגדרות: 1} indexing=[] progress=0 snackbars=0 dialogs=0
ready 6_toolbar_area_off window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
13:12:14 watching /root/work/s_after
13:15:12 captured 2_toolbar wid=12582915 size=2560x1600
13:15:22 captured 1_dialog wid=12582915 size=2560x1600
13:15:31 captured 3_dialog_component_off wid=12582915 size=2560x1600
13:15:39 captured 4_toolbar_component_off wid=12582915 size=2560x1600
13:15:55 captured 5_dialog_area_off wid=12582915 size=2560x1600
13:16:05 captured 6_toolbar_area_off wid=12582915 size=2560x1600
13:16:06 finished
```

## Test file (integration_test/shots_7673b_test.dart, AFTER variant; BEFORE = same without the setUiComponentBlocked cleanup call)
```dart
// Local-only helper for the #7673 (part 2) screenshots (never committed).
// Run: flutter test integration_test/shots_7673b_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/services/plugin_toolbar_registry.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _pluginId = 'demo.ui.components';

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

List<String> _texts() => [
  for (final e in find.byType(Text).evaluate())
    if ((e.widget as Text).data case final String d) d,
];

void _preShot(String name) {
  final t = _texts();
  final he = {
    for (final l in ['ספרייה', 'עיון', 'חיפוש', 'הגדרות'])
      l: t.where((x) => x == l).length,
  };
  _note(
    'pre-shot $name navRail he=$he indexing=${t.where((x) => x.contains('אינדוקס')).toList()} '
    'progress=${find.byType(CircularProgressIndicator).evaluate().length + find.byType(LinearProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(PluginSettingsScreen).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _preShot(name);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

InstalledPlugin _plugin(String installPath) {
  final manifest = PluginManifest.fromJson({
    'schemaVersion': 1,
    'id': _pluginId,
    'name': 'תוסף הדגמה',
    'version': '1.0.0',
    'description': 'תוסף להדגמת רכיבי ממשק',
    'author': 'הדגמה',
    'entrypoint': 'index.html',
    'permissions': [
      'app.startup_contributions',
      'reader.toolbar',
      'reader.context_menu',
    ],
    'contributes': {
      'startup': {
        'toolbarItems': [
          {
            'id': 'first',
            'title': 'פקד ראשון',
            'icon': 'bookmark_24_regular',
            'openPlugin': true,
          },
          {
            'id': 'second',
            'title': 'פקד שני',
            'icon': 'star_24_regular',
            'openPlugin': true,
          },
        ],
        'contextMenuItems': [
          {'id': 'only', 'title': 'פריט הדגמה', 'openPlugin': true},
        ],
      },
    },
  });
  return InstalledPlugin(
    pluginId: _pluginId,
    name: manifest.name,
    version: manifest.version,
    installPath: installPath,
    entrypointPath: '$installPath/index.html',
    enabled: true,
    pinned: false,
    manifest: manifest,
    installedAt: DateTime.utc(2026, 12, 17),
    updatedAt: DateTime.utc(2026, 12, 17),
  );
}

void _logToolbar(String name) {
  final items = PluginToolbarRegistry.instance
      .getAll()
      .map((r) => '${r.$1}/${r.$2.id}')
      .toList();
  _note(
    '$name toolbarRegistry=$items tooltipFirst=${find.byTooltip('פקד ראשון').evaluate().length} '
    'tooltipSecond=${find.byTooltip('פקד שני').evaluate().length}',
  );
}

void _logDialog(String name) {
  final t = _texts();
  bool has(String s) => t.contains(s);
  final switches = <String, bool>{};
  for (final label in [
    'הוספת רכיבים לתוכנה',
    'פקדים בשורת העיון',
    'פריטים בתפריט הטקסט',
    'פקד ראשון',
    'פקד שני',
  ]) {
    final f = find.ancestor(
      of: find.text(label),
      matching: find.byType(ListTile),
    );
    final s = find.descendant(of: f, matching: find.byType(Switch));
    if (s.evaluate().isNotEmpty) {
      switches[label] = (s.evaluate().first.widget as Switch).value;
    }
  }
  _note(
    '$name dialog cards: requested=${has('הרשאות מבוקשות')} uiCard=${has('רכיבי ממשק')} switches=$switches',
  );
}

Future<void> _openDialog(WidgetTester tester, BuildContext ctx) async {
  final plugin = await PluginRegistryRepository().getPlugin(_pluginId);
  // A context below the app's Navigator (the navigation rail label).
  final navCtx = tester.element(find.text('ספרייה').first);
  showPluginSettingsDialog(navCtx, plugin!);
  await _pumpFor(tester, const Duration(seconds: 3));
  final anchor = find.text('פקדים בשורת העיון');
  if (anchor.evaluate().isNotEmpty) {
    await tester.ensureVisible(anchor.first);
    await _pumpFor(tester, const Duration(seconds: 1));
  }
}

Future<void> _closeDialog(WidgetTester tester) async {
  await tester.sendKeyEvent(LogicalKeyboardKey.escape);
  await _pumpFor(tester, const Duration(seconds: 2));
}

Future<void> _toggle(WidgetTester tester, String label) async {
  final tile = find.ancestor(
    of: find.text(label),
    matching: find.byType(ListTile),
  );
  final s = find.descendant(of: tile, matching: find.byType(Switch));
  await tester.ensureVisible(s.first);
  await tester.tap(s.first);
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin UI components (#7673)', timeout: Timeout.none, (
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
    final root = await AppPaths.getDataRootPath();
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=$root lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    _note(
      'env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} '
      'settingsLanguage=${Settings.getValue<String>(SettingsRepository.keySettingsLanguage)}',
    );
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // A demo plugin with two toolbar buttons and one context-menu item.
    final dir = Directory('$home/demo_plugin')..createSync(recursive: true);
    File('${dir.path}/index.html').writeAsStringSync('<html></html>');
    final repo = PluginRegistryRepository();
    await repo.savePluginWithPermissions(_plugin(dir.path), {
      'app.startup_contributions': true,
      'reader.toolbar': true,
      'reader.context_menu': true,
    });
    final plugins = ctx.read<PluginSystemBloc>();
    plugins.add(LoadPlugins());
    await _pumpFor(tester, const Duration(seconds: 4));

    final berachot = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == 'ברכות',
    );
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    tabs.add(
      AddTab(
        TextBookTab(
          book: berachot,
          index: 10,
          commentators: const [],
          splitedView: false,
        ),
      ),
    );
    await _pumpFor(tester, const Duration(seconds: 12));

    _logToolbar('2_toolbar');
    await _shot(tester, '2_toolbar');
    await _openDialog(tester, ctx);
    _logDialog('1_dialog');
    await _shot(tester, '1_dialog');

    if (_phase == 'after') {
      await _toggle(tester, 'פקד ראשון');
      _logDialog('3_dialog_component_off');
      await _shot(tester, '3_dialog_component_off');
      await _closeDialog(tester);
      _logToolbar('4_toolbar_component_off');
      await _shot(tester, '4_toolbar_component_off');

      await _openDialog(tester, ctx);
      await _toggle(tester, 'פקדים בשורת העיון');
      await _pumpFor(tester, const Duration(seconds: 2));
      _logDialog('5_dialog_area_off');
      await _shot(tester, '5_dialog_area_off');
      await _closeDialog(tester);
      await _pumpFor(tester, const Duration(seconds: 3));
      _logToolbar('6_toolbar_area_off');
      await _shot(tester, '6_toolbar_area_off');
      // Leave the profile as found: area on, component on.
      await repo.setPermission(_pluginId, 'reader.toolbar', true);
      await repo.setUiComponentBlocked(
        _pluginId,
        'reader.toolbar',
        'first',
        false,
      );
    } else {
      await _closeDialog(tester);
    }
    await repo.deletePlugin(_pluginId);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
