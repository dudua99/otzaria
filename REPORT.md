DONE

# Real-app shots 7922 (tap on the empty background leaves a tools folder)

Env: same machine/setup as prbody/7847-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62, he_IL locale, Xvfb 1920x1080 + openbox, library v41 DB + index installed and sha-verified, RUST_BACKTRACE unset). Window 1280x800 at (0,0), DPR 1.0 (shot 3 only: 1280x520, see below).
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = feat/tools-group-leave-on-background-tap-7922 @ b913c7b4c (4 commits 83c406e80, 47f194040, ec8959ca7, b913c7b4c directly on the same dev — checked out as is, no cherry-pick needed). No app code changed.

Folder: a tools-section group 'כלי עזר' with 6 built-in tools (גימטריה, מילון ארמי-עברי, ראשי תיבות, ביוגרפיות, מדות ושיעורים, תיקון קוראים), created once through `PluginSystemBloc.add(CreatePluginGroupRequested(section: tools))` — the same event the app's own group editor (plugin_group_dialog.dart) sends — and stored in the app DB; both final phases loaded the stored group ('group already stored from an earlier run'). The panel was opened by tapping the 'כלים' nav-rail item (icon apps_24_regular), the folder by tapping its tile.

## Result (widget tree, every shot)
| shot | BEFORE | AFTER |
|---|---|---|
| 1_folder_open | back arrow 'חזרה לכל הכלים' = true, 6 member tiles | same (pixel AE=0 vs BEFORE) |
| 2_after_background_tap (one mouse tap at (975,742), bottom-centre of the grid, hit path RenderPointerListener → … → _RenderScrollbarGutter, no tile) | back arrow = **true** (still in the folder) | back arrow = **false**, tiles = [לוח שנה, שמור וזכור, הערות אישיות, כלי עזר] (all-tools grid) |
| 3_after_thumb_click (AFTER only) | — | back arrow = true (still in the folder) |

Shot 3: with 6 tiles the folder does not scroll at 1280x800 (maxScrollExtent=0, no thumb), so for this shot only the window was set to 1280x520 (maxScrollExtent=96). Then one mouse click with no drag at (1174,250), inside the 14 px scrollbar strip on the physical right of the grid (kToolGridScrollbarGutter), at the top where the thumb sits at offset 0. The folder stayed open and the offset stayed at 0.
No 'אינדוקס' text in any shot; nav labels Hebrew; no FLUTTER ERROR lines in the final runs.

Images:
- before_1_folder_open: https://raw.githubusercontent.com/dudua99/otzaria/086415e76abc9dd1c9a795819633d1648b83bddd/before_1_folder_open.png
- after_1_folder_open: https://raw.githubusercontent.com/dudua99/otzaria/086415e76abc9dd1c9a795819633d1648b83bddd/after_1_folder_open.png
- before_2_after_background_tap: https://raw.githubusercontent.com/dudua99/otzaria/086415e76abc9dd1c9a795819633d1648b83bddd/before_2_after_background_tap.png
- after_2_after_background_tap: https://raw.githubusercontent.com/dudua99/otzaria/086415e76abc9dd1c9a795819633d1648b83bddd/after_2_after_background_tap.png
- after_3_after_thumb_click: https://raw.githubusercontent.com/dudua99/otzaria/086415e76abc9dd1c9a795819633d1648b83bddd/after_3_after_thumb_click.png

## What did not go as planned
- The first probes waited for PluginSystemLoaded.groupsLoaded before opening the launcher. Groups load only when the launcher opens (LoadPluginGroups in ToolsLauncherPanel.initState), so the wait timed out. Tapping the nav text 'כלים' did not open the panel; the icon did. A failed probe left the app process alive and blocked the next run (Hive lock); I killed it. Only the final BEFORE and AFTER runs are used.

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav tools: text=1 icon=1
after tap כלים: panel=1 pluginState=PluginSystemLoaded groupsLoaded=true
pluginState=PluginSystemLoaded groupsLoaded=true
group already stored from an earlier run
group "כלי עזר" section=tools members=[builtin.gematria, builtin.aramaic_dictionary, builtin.acronyms_dictionary, builtin.biographies, builtin.measurements, builtin.tikkun_korim]
panel_open: backArrow(חזרה לכל הכלים)=false panel=1 tiles=[לוח שנה, שמור וזכור, הערות אישיות, כלי עזר]
1_folder_open: backArrow(חזרה לכל הכלים)=true panel=1 tiles=[גימטריה, מילון ארמי-עברי, ראשי תיבות, ביוגרפיות, מדות ושיעורים, תיקון קוראים, כלי עזר]
1_folder_open: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_folder_open window=1280x800
grid rect=Rect.fromLTRB(771.0, 235.0, 1179.0, 772.0) maxScrollExtent=0.0 axis=AxisDirection.down
background tap at Offset(975.0, 742.0) hit path head=[RenderPointerListener, RenderSemanticsGestureHandler, RenderPointerListener, _RenderScrollSemantics, _RenderScrollbarGutter, RenderRepaintBoundary]
2_after_background_tap: backArrow(חזרה לכל הכלים)=true panel=1 tiles=[גימטריה, מילון ארמי-עברי, ראשי תיבות, ביוגרפיות, מדות ושיעורים, תיקון קוראים, כלי עזר]
2_after_background_tap: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_after_background_tap window=1280x800
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
nav tools: text=1 icon=1
after tap כלים: panel=1 pluginState=PluginSystemLoaded groupsLoaded=true
pluginState=PluginSystemLoaded groupsLoaded=true
group already stored from an earlier run
group "כלי עזר" section=tools members=[builtin.gematria, builtin.aramaic_dictionary, builtin.acronyms_dictionary, builtin.biographies, builtin.measurements, builtin.tikkun_korim]
panel_open: backArrow(חזרה לכל הכלים)=false panel=1 tiles=[לוח שנה, שמור וזכור, הערות אישיות, כלי עזר]
1_folder_open: backArrow(חזרה לכל הכלים)=true panel=1 tiles=[גימטריה, מילון ארמי-עברי, ראשי תיבות, ביוגרפיות, מדות ושיעורים, תיקון קוראים, כלי עזר]
1_folder_open: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_folder_open window=1280x800
grid rect=Rect.fromLTRB(771.0, 235.0, 1179.0, 772.0) maxScrollExtent=0.0 axis=AxisDirection.down
background tap at Offset(975.0, 742.0) hit path head=[RenderPointerListener, RenderSemanticsGestureHandler, RenderPointerListener, _RenderScrollSemantics, _RenderScrollbarGutter, RenderRepaintBoundary]
2_after_background_tap: backArrow(חזרה לכל הכלים)=false panel=1 tiles=[לוח שנה, שמור וזכור, הערות אישיות, כלי עזר]
2_after_background_tap: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_after_background_tap window=1280x800
thumb check: inFolder=true maxScrollExtent=96.0
clicked at Offset(1174.0, 250.0) (gutter strip), offset now 0.0
3_after_thumb_click: backArrow(חזרה לכל הכלים)=true panel=1 tiles=[גימטריה, מילון ארמי-עברי, ראשי תיבות, ביוגרפיות, מדות ושיעורים, תיקון קוראים, כלי עזר]
3_after_thumb_click: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 3_after_thumb_click window=1280x520
finished
```
## watch.log
```
16:59:26 watching /tmp/shots_before
17:01:45 captured 1_folder_open wid=8388611 size=1280x800
17:01:49 captured 2_after_background_tap wid=8388611 size=1280x800
17:01:50 finished
16:57:17 watching /tmp/shots_after
16:58:32 captured 1_folder_open wid=8388611 size=1280x800
16:58:36 captured 2_after_background_tap wid=8388611 size=1280x800
16:58:44 captured 3_after_thumb_click wid=8388611 size=1280x520
16:58:44 finished
```
## PNGs (qa-shots/7922-real @ 086415e76abc9dd1c9a795819633d1648b83bddd)
```
after_1_folder_open.png 1280x800 90934BB
after_2_after_background_tap.png 1280x800 85411BB
after_3_after_thumb_click.png 1280x520 68644BB
before_1_folder_open.png 1280x800 90934BB
before_2_after_background_tap.png 1280x800 90246BB
```

## Harness (integration_test/shots_7922_test.dart, local only; flutter test integration_test/shots_7922_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after)
```dart
// Local-only helper for the #7922 screenshots (never committed).
import 'dart:io';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/plugin_group.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tools/view/tools_launcher_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _groupName = 'כלי עזר';
const _members = [
  'builtin.gematria',
  'builtin.aramaic_dictionary',
  'builtin.acronyms_dictionary',
  'builtin.biographies',
  'builtin.measurements',
  'builtin.tikkun_korim',
];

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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

bool _inFolder() => find.byTooltip('חזרה לכל הכלים').evaluate().isNotEmpty;

Finder _grid() {
  final all = find.descendant(
    of: find.byType(ToolsLauncherPanel),
    matching: find.byType(Scrollable),
  );
  Element? best;
  double bestH = -1;
  for (final e in all.evaluate()) {
    final w = e.widget as Scrollable;
    if (w.axisDirection != AxisDirection.down) continue;
    final box = e.renderObject as RenderBox;
    if (box.size.height > bestH) {
      bestH = box.size.height;
      best = e;
    }
  }
  return find.byElementPredicate((e) => identical(e, best));
}

void _state(String name) {
  final texts = _texts();
  final tiles = [
    for (final l in ['גימטריה', 'מילון ארמי-עברי', 'ראשי תיבות', 'ביוגרפיות', 'מדות ושיעורים', 'תיקון קוראים', 'לוח שנה', 'שמור וזכור', 'הערות אישיות', _groupName])
      if (texts.contains(l)) l,
  ];
  _note('$name: backArrow(חזרה לכל הכלים)=${_inFolder()} panel=${find.byType(ToolsLauncherPanel).evaluate().length} tiles=$tiles');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  _state(name);
  final texts = _texts();
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _openFolder(WidgetTester tester) async {
  await tester.tap(find.descendant(of: find.byType(ToolsLauncherPanel), matching: find.text(_groupName)).first);
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tools folder background tap (#7922)', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    final plugins = ctx.read<PluginSystemBloc>();
    // פתיחת המשגר טוענת את הקבוצות (LoadPluginGroups ב-initState שלו).
    final toolsText = find.text('כלים');
    final toolsIcon = find.byIcon(FluentIcons.apps_24_regular);
    _note('nav tools: text=${toolsText.evaluate().length} icon=${toolsIcon.evaluate().length}');
    await tester.tap(toolsIcon.evaluate().isNotEmpty ? toolsIcon.first : toolsText.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('after tap כלים: panel=${find.byType(ToolsLauncherPanel).evaluate().length} '
        'pluginState=${plugins.state.runtimeType} '
        'groupsLoaded=${plugins.state is PluginSystemLoaded ? (plugins.state as PluginSystemLoaded).groupsLoaded : null}');
    for (var i = 0; i < 300; i++) {
      final s = plugins.state;
      if (s is PluginSystemLoaded && s.groupsLoaded) break;
      if (i == 50) {
        _note('groups not loaded after 10s: state=${s.runtimeType}; adding LoadPluginGroups');
        plugins.add(const LoadPluginGroups());
      }
      await tester.pump(const Duration(milliseconds: 200));
    }
    _note('pluginState=${plugins.state.runtimeType} '
        'groupsLoaded=${plugins.state is PluginSystemLoaded ? (plugins.state as PluginSystemLoaded).groupsLoaded : null}');
    var groups = (plugins.state as PluginSystemLoaded).groups;
    if (!groups.any((g) => g.name == _groupName)) {
      // אותו אירוע ששולח עורך הקבוצות של האפליקציה (plugin_group_dialog.dart).
      plugins.add(const CreatePluginGroupRequested(
        name: _groupName,
        pluginIds: _members,
        section: PluginGroupSection.tools,
      ));
      await _waitUntil(tester, () =>
          (plugins.state as PluginSystemLoaded).groups.any((g) => g.name == _groupName),
          timeout: const Duration(seconds: 30));
      groups = (plugins.state as PluginSystemLoaded).groups;
      _note('group created via CreatePluginGroupRequested');
    } else {
      _note('group already stored from an earlier run');
    }
    final g = groups.firstWhere((g) => g.name == _groupName);
    _note('group "${g.name}" section=${g.section.name} members=${g.pluginIds}');

    await _pumpFor(tester, const Duration(seconds: 2));
    _state('panel_open');
    await _openFolder(tester);
    await _shot(tester, '1_folder_open');

    final gridRect = tester.getRect(_grid().first);
    final pos = tester.widget<Scrollable>(_grid().first);
    final sp = tester.state<ScrollableState>(_grid().first).position;
    _note('grid rect=$gridRect maxScrollExtent=${sp.maxScrollExtent} axis=${pos.axisDirection}');
    final tapAt = Offset(gridRect.center.dx, gridRect.bottom - 30);
    final hits = tester.hitTestOnBinding(tapAt).path.map((e) => e.target.runtimeType.toString()).take(6).toList();
    _note('background tap at $tapAt hit path head=$hits');
    await tester.tapAt(tapAt, kind: PointerDeviceKind.mouse);
    await _pumpFor(tester, const Duration(seconds: 1));
    await _shot(tester, '2_after_background_tap');

    if (_phase == 'after') {
      if (!_inFolder()) await _openFolder(tester);
      // רק כאן: חלון נמוך יותר, כדי שתוכן התיקייה ייגלל ויהיה אגודל.
      await windowManager.setSize(const Size(1280, 520));
      await _pumpFor(tester, const Duration(seconds: 2));
      final sp2 = tester.state<ScrollableState>(_grid().first).position;
      final r = tester.getRect(_grid().first);
      _note('thumb check: inFolder=${_inFolder()} maxScrollExtent=${sp2.maxScrollExtent}');
      // אגודל הפס בראש רצועת הפס בימין הפיזי (offset 0).
      final thumbAt = Offset(r.right - 5, r.top + 15);
      await tester.tapAt(thumbAt, kind: PointerDeviceKind.mouse);
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('clicked at $thumbAt (gutter strip), offset now ${sp2.pixels}');
      await _shot(tester, '3_after_thumb_click');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
