DONE

# 7577s — real shots of the whole calendar events panel (PR #7577, issue #7558)

## Environment
Ubuntu 24.04.5 LTS native (cloud), 4 cores, 15 GiB; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE 2.48.7 SDK + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5 WITH_SIMD=OFF); Xvfb :99 3000x2000 + openbox; LANG=he_IL.UTF-8; GDK_SCALE=2 (view 2560x1600, dpr=2.0); RUST_BACKTRACE unset; font NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular".
Library: SeforimLibrary v41-20261126162443 (DB + search index, sha256 verified).
BEFORE = 6693398b7 (PR merge-base on upstream/dev). AFTER = ccdf63b6b (PR head; 4 commits on top of 6693398b7). No code changes; the test below lived only in the local checkout.

Panel rect: closest Material ancestor of CalendarEventsPanel (AdaptiveSidePane shell): narrow L12 T110 R372 B790 (360 wide; CalendarEventsPanel itself 340), wide L12 T110 R532 B790 (520; panel 500 = SidePaneSpecs.calendar.maxPaneWidth, reached by dragging the ResizableDragHandle past the max). Crop = pane rect + 24 logical px, clipped to the window, in physical px x2.

Not as planned: run 1 had the indexing toast (no index) — killed, index extracted, rerun clean. Wide drag first converged to 498 (drag slop); final run drags past the 520 max so it clamps exactly at 500.

## compose.sh output
```
1_narrow_light scale=2.0 crop(px)=792x1428+0+172 -> 1608x1524
  pixels differing OUTSIDE the panel crop: 0
  pixels differing INSIDE the panel crop: 36425
2_narrow_dark scale=2.0 crop(px)=792x1428+0+172 -> 1608x1524
  pixels differing OUTSIDE the panel crop: 0
  pixels differing INSIDE the panel crop: 36423
3_wide_light scale=2.0 crop(px)=1112x1428+0+172 -> 2248x1524
  pixels differing OUTSIDE the panel crop: 0
  pixels differing INSIDE the panel crop: 0
outline rect px L24 T220 R743 B1579 stroke=4 -> 2560x1600
```

## PNGs (qa-shots/7558-panel @ bc839e4b131f)
```
after_1_narrow_light.png 2560x1600
after_2_narrow_dark.png 2560x1600
after_3_wide_light.png 2560x1600
after_full_window_panel_outlined_1_narrow_light.png 2560x1600
before_1_narrow_light.png 2560x1600
before_2_narrow_dark.png 2560x1600
before_3_wide_light.png 2560x1600
crop_after_1_narrow_light.png 792x1428
crop_after_2_narrow_dark.png 792x1428
crop_after_3_wide_light.png 1112x1428
crop_before_1_narrow_light.png 792x1428
crop_before_2_narrow_dark.png 792x1428
crop_before_3_wide_light.png 1112x1428
panel_before_left_after_right_1_narrow_light.png 1608x1524
panel_before_left_after_right_2_narrow_dark.png 1608x1524
panel_before_left_after_right_3_wide_light.png 2248x1524
```

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
events buttons=1
pre-shot 1_narrow_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
1_narrow_light panel(CalendarEventsPanel)=L28.0 T110.0 R368.0 B358.0 w=340.0 h=248.0
1_narrow_light paneShell=L12.0 T110.0 R372.0 B790.0 w=360.0 materialAncestors=[L12.0 T110.0 R372.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
1_narrow_light panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
1_narrow_light "צור אירוע" count=1 rects=[L257.9 T184.0 R314.0 B204.0]
1_narrow_light "יום" count=1 rects=[L289.9 T224.0 R308.0 B244.0]
1_narrow_light "קרובים" count=1 rects=[L183.8 T224.0 R225.9 B244.0]
1_narrow_light "הכל" count=1 rects=[L98.9 T224.0 R122.5 B244.0]
ready 1_narrow_light window=1280x800 view=2560x1600 dpr=2.0
dark=true
pre-shot 2_narrow_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
2_narrow_dark panel(CalendarEventsPanel)=L28.0 T110.0 R368.0 B358.0 w=340.0 h=248.0
2_narrow_dark paneShell=L12.0 T110.0 R372.0 B790.0 w=360.0 materialAncestors=[L12.0 T110.0 R372.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
2_narrow_dark panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
2_narrow_dark "צור אירוע" count=1 rects=[L257.9 T184.0 R314.0 B204.0]
2_narrow_dark "יום" count=1 rects=[L289.9 T224.0 R308.0 B244.0]
2_narrow_dark "קרובים" count=1 rects=[L183.8 T224.0 R225.9 B244.0]
2_narrow_dark "הכל" count=1 rects=[L98.9 T224.0 R122.5 B244.0]
ready 2_narrow_dark window=1280x800 view=2560x1600 dpr=2.0
dark=false
handle rect=L368.0 T110.0 R382.0 B790.0 dist=7.0
drag 0 panel w=340.0 delta=160.0
drag 1 panel w=500.0 delta=0.0
wide panel w=500.0
pre-shot 3_wide_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
3_wide_light panel(CalendarEventsPanel)=L28.0 T110.0 R528.0 B318.0 w=500.0 h=208.0
3_wide_light paneShell=L12.0 T110.0 R532.0 B790.0 w=520.0 materialAncestors=[L12.0 T110.0 R532.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
3_wide_light panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
3_wide_light "צור אירוע" count=1 rects=[L417.9 T184.0 R474.0 B204.0]
3_wide_light "יום" count=1 rects=[L256.3 T184.0 R274.3 B204.0]
3_wide_light "קרובים" count=1 rects=[L150.1 T184.0 R192.2 B204.0]
3_wide_light "הכל" count=1 rects=[L65.3 T184.0 R88.9 B204.0]
ready 3_wide_light window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
20:42:09 watching /root/work/s_before
20:43:07 captured 1_narrow_light wid=8388611 size=2560x1600
20:43:14 captured 2_narrow_dark wid=8388611 size=2560x1600
20:43:28 captured 3_wide_light wid=8388611 size=2560x1600
20:43:29 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 GDK_SCALE=2 platformLocale=he settingsLanguage=he dark=false
events buttons=1
pre-shot 1_narrow_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
1_narrow_light panel(CalendarEventsPanel)=L28.0 T110.0 R368.0 B358.0 w=340.0 h=248.0
1_narrow_light paneShell=L12.0 T110.0 R372.0 B790.0 w=360.0 materialAncestors=[L12.0 T110.0 R372.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
1_narrow_light panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
1_narrow_light "צור אירוע" count=1 rects=[L161.0 T184.0 R217.0 B204.0]
1_narrow_light "יום" count=1 rects=[L273.1 T224.0 R291.2 B244.0]
1_narrow_light "קרובים" count=1 rects=[L166.9 T224.0 R209.1 B244.0]
1_narrow_light "הכל" count=1 rects=[L82.1 T224.0 R105.7 B244.0]
ready 1_narrow_light window=1280x800 view=2560x1600 dpr=2.0
dark=true
pre-shot 2_narrow_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
2_narrow_dark panel(CalendarEventsPanel)=L28.0 T110.0 R368.0 B358.0 w=340.0 h=248.0
2_narrow_dark paneShell=L12.0 T110.0 R372.0 B790.0 w=360.0 materialAncestors=[L12.0 T110.0 R372.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
2_narrow_dark panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
2_narrow_dark "צור אירוע" count=1 rects=[L161.0 T184.0 R217.0 B204.0]
2_narrow_dark "יום" count=1 rects=[L273.1 T224.0 R291.2 B244.0]
2_narrow_dark "קרובים" count=1 rects=[L166.9 T224.0 R209.1 B244.0]
2_narrow_dark "הכל" count=1 rects=[L82.1 T224.0 R105.7 B244.0]
ready 2_narrow_dark window=1280x800 view=2560x1600 dpr=2.0
dark=false
handle rect=L368.0 T110.0 R382.0 B790.0 dist=7.0
drag 0 panel w=340.0 delta=160.0
drag 1 panel w=500.0 delta=0.0
wide panel w=500.0
pre-shot 3_wide_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
3_wide_light panel(CalendarEventsPanel)=L28.0 T110.0 R528.0 B318.0 w=500.0 h=208.0
3_wide_light paneShell=L12.0 T110.0 R532.0 B790.0 w=520.0 materialAncestors=[L12.0 T110.0 R532.0 B790.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T40.0 R1205.0 B800.0, L0.0 T0.0 R1280.0 B800.0]
3_wide_light panel texts=[חפש אירועים..., , , , צור אירוע, , יום, , קרובים, , הכל, , אין אירועים ביום זה]
3_wide_light "צור אירוע" count=1 rects=[L417.9 T184.0 R474.0 B204.0]
3_wide_light "יום" count=1 rects=[L256.3 T184.0 R274.3 B204.0]
3_wide_light "קרובים" count=1 rects=[L150.1 T184.0 R192.2 B204.0]
3_wide_light "הכל" count=1 rects=[L65.3 T184.0 R88.9 B204.0]
ready 3_wide_light window=1280x800 view=2560x1600 dpr=2.0
finished
```
watch.log:
```
20:43:34 watching /root/work/s_after
20:45:35 captured 1_narrow_light wid=8388611 size=2560x1600
20:45:43 captured 2_narrow_dark wid=8388611 size=2560x1600
20:45:56 captured 3_wide_light wid=8388611 size=2560x1600
20:45:57 finished
```

## Test file (integration_test/shots_7577s_test.dart, local only)
```dart
// Local-only helper for the #7577 / #7558 whole-panel screenshots (never committed).
// Run: flutter test integration_test/shots_7577s_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tools/calendar/widgets/calendar_events_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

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
    await tester.pump(const Duration(milliseconds: 100));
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
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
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
  return heOk && !enAny && busy.isEmpty && snacks == 0 && dialogs == 0;
}

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

final _panel = find.byType(CalendarEventsPanel);

Rect _panelRect() => _rectOf(_panel.evaluate().single)!;

/// The pane shell: the closest Material ancestor of the events panel that is
/// wider than the panel (the AdaptiveSidePane shell with the pane colour).
Rect _paneRect() {
  final p = _panelRect();
  final mats = find
      .ancestor(of: _panel, matching: find.byType(Material))
      .evaluate()
      .toList();
  for (final m in mats) {
    final r = _rectOf(m);
    if (r != null && r.width > p.width + 4 && r.width < p.width + 80) return r;
  }
  return p;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

void _logPanel(String name) {
  final p = _panelRect();
  final pane = _paneRect();
  final mats = [
    for (final m
        in find.ancestor(of: _panel, matching: find.byType(Material)).evaluate())
      _rectOf(m),
  ].whereType<Rect>().take(4).map(_r).toList();
  _note('$name panel(CalendarEventsPanel)=${_r(p)} w=${p.width.toStringAsFixed(1)} h=${p.height.toStringAsFixed(1)}');
  _note('$name paneShell=${_r(pane)} w=${pane.width.toStringAsFixed(1)} materialAncestors=$mats');
  final texts = [
    for (final e in find
        .descendant(of: _panel, matching: find.byType(RichText))
        .evaluate())
      (e.widget as RichText).text.toPlainText().trim(),
  ].where((t) => t.isNotEmpty).toList();
  _note('$name panel texts=$texts');
  for (final t in ['צור אירוע', 'יום', 'קרובים', 'הכל']) {
    final f = find.descendant(of: _panel, matching: find.text(t));
    _note(
      '$name "$t" count=${f.evaluate().length} rects=${f.evaluate().map(_rectOf).whereType<Rect>().map(_r).toList()}',
    );
  }
  File('$_dir/rect_$name.txt').writeAsStringSync(
    '${pane.left} ${pane.top} ${pane.right} ${pane.bottom} ${p.left} ${p.top} ${p.right} ${p.bottom}\n',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _note('WARNING: UI not clean before shot $name (continuing)');
  _logPanel(name);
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('calendar events panel whole (#7558) $_phase', timeout: Timeout.none, (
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} GDK_SCALE=${Platform.environment['GDK_SCALE']} platformLocale=${PlatformDispatcher.instance.locale} settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    tabs.add(
      OpenOrFocusTab(ToolTab(toolId: 'builtin.calendar', title: 'לוח שנה')),
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final eventsBtn = find.byTooltip('אירועים');
    await _waitUntil(
      tester,
      () => eventsBtn.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('events buttons=${eventsBtn.evaluate().length}');
    await tester.tap(eventsBtn.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(
      tester,
      () => _panel.evaluate().isNotEmpty && _panelRect().width > 100,
      timeout: const Duration(seconds: 30),
    );
    // move the mouse away from the panel/buttons (no hover / tooltip)
    final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await g.addPointer(location: const Offset(640, 600));
    await g.moveTo(const Offset(640, 600));
    await _pumpFor(tester, const Duration(seconds: 2));

    await _shot(tester, '1_narrow_light');
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode}');
    await _shot(tester, '2_narrow_dark');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('dark=${settings.state.isDarkMode}');

    // widen the panel to 500 by dragging its handle
    final handles = find.byType(ResizableDragHandle);
    final p0 = _panelRect();
    Element? handle;
    double best = 1e9;
    for (final h in handles.evaluate()) {
      final r = _rectOf(h);
      if (r == null || r.width == 0) continue;
      final d = [
        (r.center.dx - p0.left).abs(),
        (r.center.dx - p0.right).abs(),
      ].reduce((a, b) => a < b ? a : b);
      _note('handle rect=${_r(r)} dist=$d');
      if (d < best) {
        best = d;
        handle = h;
      }
    }
    if (handle == null) _abort('no resize handle', 10);
    final hr = _rectOf(handle)!;
    // the handle is on the inner edge; dragging away from the panel widens it
    final towardsContent = hr.center.dx > p0.center.dx ? 1.0 : -1.0;
    for (var i = 0; i < 4; i++) {
      final w = _panelRect().width;
      final delta = 500 - w;
      _note('drag $i panel w=${w.toStringAsFixed(1)} delta=$delta');
      if (delta.abs() < 0.5) break;
      final hrect = _rectOf(handle)!;
      final dg = await tester.startGesture(
        hrect.center,
        kind: PointerDeviceKind.mouse,
      );
      await _pumpFor(tester, const Duration(milliseconds: 300));
      // overshoot past the maximum
      for (var s = 1; s <= 10; s++) {
        await dg.moveBy(Offset(towardsContent * (delta + 30) / 10, 0));
        await tester.pump(const Duration(milliseconds: 50));
      }
      // maxPaneWidth 520 (SidePaneSpecs.calendar) = panel 500: the overshoot
      // clamps exactly there.
      await dg.up();
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    await g.moveTo(const Offset(640, 600));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('wide panel w=${_panelRect().width.toStringAsFixed(1)}');
    await _shot(tester, '3_wide_light');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
  });
}
```

## compose.sh
```bash
#!/bin/bash
# compose.sh: crops + side-by-side + outline. Uses rect_<name>.txt (logical px) from each phase.
set -e
O=/root/work/out; F=/root/work/final; mkdir -p $F
lab() { # $1 = visual-order text (reversed Hebrew), $2 width, $3 bg, $4 fg, $5 out
  convert -size ${2}x96 xc:"$3" -font Noto-Sans-Hebrew-Bold -pointsize 56 -fill "$4" -gravity center -annotate +0+0 "$1" "$5"; }
for n in 1_narrow_light 2_narrow_dark 3_wide_light; do
  b=$O/before_$n.png; a=$O/after_$n.png
  W=$(identify -format %w $a); S=$(python3 -c "print($W/1280)")
  read bl bt br bb _ < /root/work/s_before/rect_$n.txt
  read al at ar ab _ < /root/work/s_after/rect_$n.txt
  # union of both pane rects + 24 logical px, clipped to the window (1280x800)
  read x y w h < <(python3 - "$bl" "$bt" "$br" "$bb" "$al" "$at" "$ar" "$ab" "$S" <<'PY'
import sys,math
v=list(map(float,sys.argv[1:9])); s=float(sys.argv[9])
l=max(0,min(v[0],v[4])-24); t=max(0,min(v[1],v[5])-24); r=min(1280,max(v[2],v[6])+24); b=min(800,max(v[3],v[7])+24)
L=math.floor(l*s); T=math.floor(t*s); R=math.ceil(r*s); B=math.ceil(b*s)
print(L,T,R-L,B-T)
PY
)
  up=""; if [ "$(python3 -c "print(int($S<1.5))")" = 1 ]; then up="-filter point -resize 200%"; fi
  convert $b -crop ${w}x${h}+${x}+${y} +repage $up $F/crop_before_$n.png
  convert $a -crop ${w}x${h}+${x}+${y} +repage $up $F/crop_after_$n.png
  cw=$(identify -format %w $F/crop_after_$n.png)
  case $n in *dark*) bg='#202124'; fg='#ffffff';; *) bg='#ffffff'; fg='#000000';; esac
  lab "ינפל" $cw "$bg" "$fg" /tmp/lb.png; lab "ירחא" $cw "$bg" "$fg" /tmp/la.png
  convert /tmp/lb.png $F/crop_before_$n.png -append /tmp/cb.png
  convert /tmp/la.png $F/crop_after_$n.png -append /tmp/ca.png
  convert /tmp/cb.png -size 24x1 xc:'#888888' /tmp/ca.png -gravity north +append $F/panel_before_left_after_right_$n.png
  echo "$n scale=$S crop(px)=${w}x${h}+${x}+${y} -> $(identify -format %wx%h $F/panel_before_left_after_right_$n.png)"
  # outside-the-pane diff check (mask the union rect)
  convert $b -fill black -draw "rectangle $x,$y $((x+w)),$((y+h))" /tmp/mb.png
  convert $a -fill black -draw "rectangle $x,$y $((x+w)),$((y+h))" /tmp/ma.png
  echo "  pixels differing OUTSIDE the panel crop: $(compare -metric AE /tmp/mb.png /tmp/ma.png null: 2>&1)"
  echo "  pixels differing INSIDE the panel crop: $(compare -metric AE $F/crop_before_$n.png $F/crop_after_$n.png null: 2>&1)"
done
# full window, after, narrow light, pane outlined (2 logical px)
n=1_narrow_light; a=$O/after_$n.png; W=$(identify -format %w $a); S=$(python3 -c "print($W/1280)")
read al at ar ab _ < /root/work/s_after/rect_$n.txt
read L T R B SW < <(python3 -c "s=$S;print(round($al*s),round($at*s),round($ar*s)-1,round($ab*s)-1,max(2,round(2*s)))")
convert $a -fill none -stroke '#e0201b' -strokewidth $SW -draw "rectangle $((L+SW/2)),$((T+SW/2)) $((R-SW/2)),$((B-SW/2))" $F/after_full_window_panel_outlined_$n.png
echo "outline rect px L$L T$T R$R B$B stroke=$SW -> $(identify -format %wx%h $F/after_full_window_panel_outlined_$n.png)"
```
