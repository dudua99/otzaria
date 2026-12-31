DONE

# grip8467b real-app shots
- Ubuntu 24.04 native, Flutter 3.50.1, WPE SDK 2.48.7 + lunar libs + libjpeg62, library v44-20261218123905, Xvfb 1920x1080 + openbox, LANG he_IL.UTF-8, window 1280x800 DPR 1
- BEFORE 2084ecc6f, AFTER 18e7b412a; user_state.db removed before each phase. Earlier attempts: run 1 had the indexing toast (fresh prefs) and crashed on a second mouse pointer in the harness; run 2/3 replaced by the final pair below.
- PNGs: qa-shots/8467-grip-real2 @ 5386e899b

## log before
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 center=Offset(1184.0, 149.5) rowRight=1208.0 title=Rect.fromLTRB(1047.2, 131.5, 1136.0, 151.5) color=Color(alpha: 1.0000, red: 0.3373, green: 0.2667, blue: 0.1647, colorSpace: ColorSpace.sRGB) size=24.0
handle לימוד יומי center=Offset(1184.0, 193.5) rowRight=1208.0 title=Rect.fromLTRB(1075.7, 175.5, 1136.0, 195.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=24.0
handle שיעור גמרא center=Offset(1184.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1065.4, 219.5, 1136.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=24.0
handle הכנה לשבת center=Offset(1184.0, 281.5) rowRight=1208.0 title=Rect.fromLTRB(1064.9, 263.5, 1136.0, 283.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=24.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא center=Offset(1184.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1065.4, 219.5, 1136.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=24.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, null, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 center=Offset(1184.0, 149.5) rowRight=1208.0 title=Rect.fromLTRB(1047.2, 131.5, 1136.0, 151.5) color=Color(alpha: 1.0000, red: 0.9843, green: 0.8706, blue: 0.7373, colorSpace: ColorSpace.sRGB) size=24.0
handle לימוד יומי center=Offset(1184.0, 193.5) rowRight=1208.0 title=Rect.fromLTRB(1075.7, 175.5, 1136.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=24.0
handle שיעור גמרא center=Offset(1184.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1065.4, 219.5, 1136.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=24.0
handle הכנה לשבת center=Offset(1184.0, 281.5) rowRight=1208.0 title=Rect.fromLTRB(1064.9, 263.5, 1136.0, 283.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=24.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא center=Offset(1184.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1065.4, 219.5, 1136.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=24.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, null, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
finished
```
## log after
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 center=Offset(1202.0, 149.5) rowRight=1208.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1202.0, 193.5) rowRight=1208.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1202.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1202.0, 281.5) rowRight=1208.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא center=Offset(1202.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 center=Offset(1202.0, 149.5) rowRight=1208.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1202.0, 193.5) rowRight=1208.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1202.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1202.0, 281.5) rowRight=1208.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא center=Offset(1202.0, 237.5) rowRight=1208.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
finished
```
## watch
```
16:50:43 watching /tmp/w/shots_before
16:51:30 captured list wid=8388611 size=1280x800
16:51:35 captured hover wid=8388611 size=1280x800
16:51:40 captured dragging wid=8388611 size=1280x800
16:51:49 captured dark_list wid=8388611 size=1280x800
16:51:54 captured dark_hover wid=8388611 size=1280x800
16:51:56 finished
16:51:56 watching /tmp/w/shots_after
16:52:48 captured list wid=8388611 size=1280x800
16:52:53 captured hover wid=8388611 size=1280x800
16:52:58 captured dragging wid=8388611 size=1280x800
16:53:06 captured dark_list wid=8388611 size=1280x800
16:53:10 captured dark_hover wid=8388611 size=1280x800
16:53:13 finished
```
## harness integration_test/shots_8467b_test.dart (never committed)
```dart
// Local-only helper for the #8467 screenshots (never committed).
// Run: flutter test integration_test/shots_8467b_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/compact_list_row.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/view/workspaces_view.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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
    if ((e.widget as Text).data case final d? when d.isNotEmpty) d,
];

void _logState(String label) {
  final t = _texts();
  final busy = t.where((s) => s.contains('אינדוקס')).toList();
  final rows = [
    for (final e in find
        .descendant(of: find.byType(CompactListRow), matching: find.byType(Text))
        .evaluate())
      (e.widget as Text).data,
  ];
  _note(
    '$label rows=$rows indexingTexts=$busy '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'renameInMenu=${find.text('שנה שם').evaluate().length} '
    'tooltip=${find.text('גרור ושחרר לשינוי סדר').evaluate().length} '
    'moveUp=${find.text('הזז למעלה').evaluate().length} moveDown=${find.text('הזז למטה').evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _logState('state $name');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Finder _row(String name) => find.descendant(
  of: find.byType(CompactListRow),
  matching: find.text(name),
);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('workspaces drag order (#8467) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final bar = tester.element(find.byType(CustomTitleBar).first);
    final workspaces = bar.read<WorkspaceBloc>();
    _note('nav texts: ${_texts().where((s) => RegExp(r'ספרי|חיפוש|כלים|הגדרות').hasMatch(s) && s.length < 12).toSet()}');
    if (_phase == 'restart') {
      await _waitUntil(tester, () => workspaces.state.workspaces.length >= 4);
      _note('after restart workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
      TitleBarFlyoutController.of(bar).open(TitleBarFlyout.workspaces);
      await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
      await _shot(tester, 'list');
      _note('finished');
      File('$_dir/finished.txt').writeAsStringSync('ok');
      return;
    }
    // Same names in both phases; the first run creates them, later runs reuse them.
    const names = ['לימוד יומי', 'שיעור גמרא', 'הכנה לשבת'];
    for (final name in names) {
      if (workspaces.state.workspaces.any((w) => w.name == name)) continue;
      workspaces.add(AddWorkspace(name: name, tabs: const [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
    final settings = bar.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    TitleBarFlyoutController.of(bar).open(TitleBarFlyout.workspaces);
    await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
    await _pumpFor(tester, const Duration(seconds: 2));
    final handle = find.byIcon(FluentIcons.re_order_dots_vertical_24_regular);
    _note('handles=${handle.evaluate().length}');
    Element handleEl(String name) {
      final y = tester.getCenter(_row(name)).dy;
      for (final e in handle.evaluate()) {
        final box = e.renderObject! as RenderBox;
        final c = box.localToGlobal(box.size.center(Offset.zero));
        if ((c.dy - y).abs() < 20) return e;
      }
      throw StateError('no handle for $name');
    }
    Offset handleOf(String name) {
      final box = handleEl(name).renderObject! as RenderBox;
      return box.localToGlobal(box.size.center(Offset.zero));
    }
    void logHandle(String name) {
      final rowRect = tester.getRect(find.ancestor(of: _row(name), matching: find.byType(CompactListRow)));
      final icon = handleEl(name).widget as Icon;
      _note('handle $name center=${handleOf(name)} rowRight=${rowRect.right} title=${tester.getRect(_row(name))} color=${icon.color} size=${icon.size}');
    }
    for (final name in ['שולחן עבודה 1', 'לימוד יומי', 'שיעור גמרא', 'הכנה לשבת']) {
      logHandle(name);
    }
    await _shot(tester, 'list');

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: handleOf('שיעור גמרא'));
    await mouse.moveTo(handleOf('שיעור גמרא') + const Offset(1, 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    logHandle('שיעור גמרא');
    await _shot(tester, 'hover');
    await mouse.moveTo(const Offset(5, 790));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await mouse.removePointer();

    // Drag "הכנה לשבת" by its handle over "לימוד יומי" and hold it there.
    final gesture = await tester.startGesture(
      handleOf('הכנה לשבת'),
      kind: PointerDeviceKind.mouse,
    );
    await _pumpFor(tester, const Duration(milliseconds: 200));
    await gesture.moveBy(const Offset(0, -6));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.moveTo(tester.getCenter(_row('לימוד יומי')) + const Offset(-40, 0));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    _note('feedback copies of name=${find.text('הכנה לשבת').evaluate().length}');
    await _shot(tester, 'dragging');
    await gesture.moveTo(handleOf('הכנה לשבת'));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.up();
    await gesture.moveTo(const Offset(5, 790));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('after drag back workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');

    settings.add(const UpdateDarkMode(true));
    await _pumpFor(tester, const Duration(seconds: 3));
    for (final name in ['שולחן עבודה 1', 'לימוד יומי', 'שיעור גמרא', 'הכנה לשבת']) {
      logHandle(name);
    }
    await _shot(tester, 'dark_list');
    await gesture.moveTo(handleOf('שיעור גמרא'));
    await gesture.moveTo(handleOf('שיעור גמרא') + const Offset(1, 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    logHandle('שיעור גמרא');
    await _shot(tester, 'dark_hover');
    await gesture.moveTo(const Offset(5, 790));
    await gesture.removePointer();
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

```
