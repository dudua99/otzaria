DONE

# 7333s14q — real-app shots (QA)

Environment: Ubuntu 24.04 native (x86_64, 4 cpu), Flutter 3.50.1, WPE 2.48.7 SDK (+ lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5 WITH_SIMD=OFF), Xvfb 1920x1080 + openbox, he_IL.UTF-8, RUST_BACKTRACE unset, DPR 1, window 1280x800, font Noto Sans Hebrew.
Library: v43-20261212161059 seforim-schema7.db (deviation from v41: already downloaded for 6967bq; the rail does not depend on library content). No prebuilt index (indexing toast in the BEFORE shots, corner, unrelated).
Platform: the confined rail tooltip (_railTooltipPosition) runs only when theme.platform == windows, so the local-only test sets debugDefaultTargetPlatformOverride = TargetPlatform.windows (Dart side only; logged theme.platform=windows). Fonts are Linux fonts (no Segoe UI).
BEFORE = upstream/dev 8e7cad385; AFTER = f7ab03107 + aabb84557 + 548257477 cherry-picked onto it (8d3ef718e, 8efd75e14, ea030fc9a).

## PNGs (qa-shots/7333-real @ 3387fde54)
- after_hover.png 1280x800
- after_hover_compact.png 1280x800
- before_hover.png 1280x800
- before_hover_compact.png 1280x800
- compare_hover.png 2560x800
- compare_hover_compact.png 2560x800
- crop_hover.png 400x420
- crop_hover_compact.png 400x420

## [SHOTS] BEFORE
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
compact=false rail items: [ספרייה[CTRL + L], איתור[CTRL + O], עיון[CTRL + R], חיפוש[CTRL + SHIFT + F], כלים[CTRL + M], הגדרות[CTRL + ,‎]]
theme.platform=TargetPlatform.windows
hover point=Offset(1243.0, 262.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1208.0, 160.0, 1278.0, 238.0) lines=[4, 4]
  עיון rect=Rect.fromLTRB(1206.0, 172.0, 1280.0, 238.0) overlaps=true overlapHeight=66.0
  חיפוש rect=Rect.fromLTRB(1206.0, 238.0, 1280.0, 304.0) overlaps=false overlapHeight=0.0
  כלים rect=Rect.fromLTRB(1206.0, 304.0, 1280.0, 370.0) overlaps=false overlapHeight=0
hover indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=0
ready hover window=1280x800
compact=true rail items: [ספרייה[CTRL + L](c), איתור[CTRL + O](c), עיון[CTRL + R](c), חיפוש[CTRL + SHIFT + F](c), כלים[CTRL + M](c), הגדרות[CTRL + ,‎](c)]
theme.platform=TargetPlatform.windows
hover point=Offset(1254.0, 240.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1230.0, 19.0, 1278.0, 216.0) lines=[11, 11]
  עיון rect=Rect.fromLTRB(1228.0, 156.0, 1280.0, 218.0) overlaps=true overlapHeight=60.0
  חיפוש rect=Rect.fromLTRB(1228.0, 218.0, 1280.0, 280.0) overlaps=false overlapHeight=0
  כלים rect=Rect.fromLTRB(1228.0, 280.0, 1280.0, 342.0) overlaps=false overlapHeight=0
hover_compact indexing texts: [אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=0
ready hover_compact window=1280x800
finished
13:19:51 watching /tmp/shots_before
13:22:39 captured hover wid=8388611 size=1280x800
13:22:48 captured hover_compact wid=8388611 size=1280x800
13:22:51 finished
```
## [SHOTS] AFTER
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
compact=false rail items: [ספרייה[CTRL + L], איתור[CTRL + O], עיון[CTRL + R], חיפוש[CTRL + SHIFT + F], כלים[CTRL + M], הגדרות[CTRL + ,‎]]
theme.platform=TargetPlatform.windows
hover point=Offset(1243.0, 262.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1208.0, 223.0, 1278.0, 301.0) lines=[4, 4]
  עיון rect=Rect.fromLTRB(1206.0, 172.0, 1280.0, 238.0) overlaps=true overlapHeight=15.0
  חיפוש rect=Rect.fromLTRB(1206.0, 238.0, 1280.0, 304.0) overlaps=true overlapHeight=63.0
  כלים rect=Rect.fromLTRB(1206.0, 304.0, 1280.0, 370.0) overlaps=false overlapHeight=0
hover indexing texts: [] progress=0
ready hover window=1280x800
compact=true rail items: [ספרייה[CTRL + L](c), איתור[CTRL + O](c), עיון[CTRL + R](c), חיפוש[CTRL + SHIFT + F](c), כלים[CTRL + M](c), הגדרות[CTRL + ,‎](c)]
theme.platform=TargetPlatform.windows
hover point=Offset(1254.0, 240.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1230.0, 141.5, 1278.0, 338.5) lines=[11, 11]
  עיון rect=Rect.fromLTRB(1228.0, 156.0, 1280.0, 218.0) overlaps=true overlapHeight=62.0
  חיפוש rect=Rect.fromLTRB(1228.0, 218.0, 1280.0, 280.0) overlaps=true overlapHeight=62.0
  כלים rect=Rect.fromLTRB(1228.0, 280.0, 1280.0, 342.0) overlaps=true overlapHeight=58.5
hover_compact indexing texts: [] progress=0
ready hover_compact window=1280x800
finished
13:23:02 watching /tmp/shots_after
13:24:59 captured hover wid=8388611 size=1280x800
13:25:09 captured hover_compact wid=8388611 size=1280x800
13:25:12 finished
```
## [SHOTS] AFTER (re-run with label/icon rects, no new PNGs used)
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
compact=false rail items: [ספרייה[CTRL + L], איתור[CTRL + O], עיון[CTRL + R], חיפוש[CTRL + SHIFT + F], כלים[CTRL + M], הגדרות[CTRL + ,‎]]
theme.platform=TargetPlatform.windows
hover point=Offset(1243.0, 262.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1208.0, 223.0, 1278.0, 301.0) lines=[4, 4] tooltipTheme.padding=null textStyle.fontSize=null text=Rect.fromLTRB(1225.0, 228.0, 1261.0, 296.0)
  עיון rect=Rect.fromLTRB(1206.0, 172.0, 1280.0, 238.0) overlaps=true overlapHeight=15.0
    label=Rect.fromLTRB(1233.7, 218.0, 1252.3, 234.0) labelCovered=true icon=Rect.fromLTRB(1216.4, 177.0, 1269.6, 215.0) iconCovered=false
  חיפוש rect=Rect.fromLTRB(1206.0, 238.0, 1280.0, 304.0) overlaps=true overlapHeight=63.0
    label=Rect.fromLTRB(1227.6, 284.0, 1258.4, 300.0) labelCovered=true icon=Rect.fromLTRB(1216.4, 243.0, 1269.6, 281.0) iconCovered=true
  כלים rect=Rect.fromLTRB(1206.0, 304.0, 1280.0, 370.0) overlaps=false overlapHeight=0
    label=Rect.fromLTRB(1231.1, 350.0, 1254.9, 366.0) labelCovered=false icon=Rect.fromLTRB(1216.4, 309.0, 1269.6, 347.0) iconCovered=false
hover indexing texts: [] progress=0
ready hover window=1280x800
compact=true rail items: [ספרייה[CTRL + L](c), איתור[CTRL + O](c), עיון[CTRL + R](c), חיפוש[CTRL + SHIFT + F](c), כלים[CTRL + M](c), הגדרות[CTRL + ,‎](c)]
theme.platform=TargetPlatform.windows
hover point=Offset(1254.0, 240.0) tooltip="CTRL + SHIFT + F" found=1
bubble=Rect.fromLTRB(1230.0, 141.5, 1278.0, 338.5) lines=[11, 11] tooltipTheme.padding=null textStyle.fontSize=null text=Rect.fromLTRB(1247.0, 146.5, 1261.0, 333.5)
  עיון rect=Rect.fromLTRB(1228.0, 156.0, 1280.0, 218.0) overlaps=true overlapHeight=62.0
    label=Rect.fromLTRB(1244.7, 200.0, 1263.3, 216.0) labelCovered=true icon=Rect.fromLTRB(1235.0, 159.0, 1273.0, 197.0) iconCovered=true
  חיפוש rect=Rect.fromLTRB(1228.0, 218.0, 1280.0, 280.0) overlaps=true overlapHeight=62.0
    label=Rect.fromLTRB(1238.6, 262.0, 1269.4, 278.0) labelCovered=true icon=Rect.fromLTRB(1235.0, 221.0, 1273.0, 259.0) iconCovered=true
  כלים rect=Rect.fromLTRB(1228.0, 280.0, 1280.0, 342.0) overlaps=true overlapHeight=58.5
    label=Rect.fromLTRB(1242.1, 324.0, 1265.9, 340.0) labelCovered=true icon=Rect.fromLTRB(1235.0, 283.0, 1273.0, 321.0) iconCovered=true
hover_compact indexing texts: [] progress=0
ready hover_compact window=1280x800
finished
```
## Test file (local only, integration_test/shots_7333_test.dart)
```dart
// Local-only helper for the #7333 screenshots (never committed).
// The nav-rail tooltip is confined to the rail only when theme.platform is
// Windows, so the Dart target platform is overridden to Windows for the run.

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note('$name indexing texts: $busy progress=${find.byType(LinearProgressIndicator).evaluate().length}');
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

  testWidgets('nav rail tooltip (#7333)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath !=
        '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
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
    ctx.read<TabsBloc>().add(CloseAllTabs());
    ctx.read<SettingsBloc>().add(const UpdateThemeMode(ThemeMode.light));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(640, 400));

    for (final compact in [false, true]) {
      ctx.read<SettingsBloc>().add(UpdateCompactMenuMode(compact));
      await mouse.moveTo(const Offset(640, 400));
      await _pumpFor(tester, const Duration(seconds: 3));
      final items = [
        for (final e in find.byType(NavRailItem).evaluate())
          (e.widget as NavRailItem),
      ];
      _note('compact=$compact rail items: ${[for (final i in items) '${i.label}${i.tooltip == null ? '' : '[${i.tooltip}]'}${i.compact ? '(c)' : ''}']}');
      _note('theme.platform=${Theme.of(tester.element(find.byType(NavRailItem).first)).platform}');
      Rect itemRect(String label) =>
          tester.getRect(find.widgetWithText(NavRailItem, label).first);
      final searchItem = find.widgetWithText(NavRailItem, 'חיפוש').first;
      final icon = tester.getCenter(
        find.descendant(of: searchItem, matching: find.byType(IconButton)).first,
      );
      await mouse.moveTo(icon);
      await _pumpFor(tester, const Duration(seconds: 3));
      final tooltip = (tester.widget(searchItem) as NavRailItem).tooltip ?? '';
      final msg = find.text(tooltip);
      _note('hover point=$icon tooltip="$tooltip" found=${msg.evaluate().length}');
      if (msg.evaluate().isNotEmpty) {
        final bubble = tester.getRect(
          find.ancestor(of: msg.first, matching: find.byType(Container)).first,
        );
        final lines = tester.allRenderObjects
            .whereType<RenderParagraph>()
            .where((p) => p.text.toPlainText() == tooltip)
            .map((p) => (p.size.height / p.getFullHeightForCaret(const TextPosition(offset: 0))).round())
            .toList();
        final tt = Theme.of(tester.element(msg.first)).tooltipTheme;
        _note('bubble=$bubble lines=$lines tooltipTheme.padding=${tt.padding} textStyle.fontSize=${tt.textStyle?.fontSize} text=${tester.getRect(msg.first)}');
        for (final l in ['עיון', 'חיפוש', 'כלים']) {
          final r = itemRect(l);
          _note('  $l rect=$r overlaps=${bubble.overlaps(r)} overlapHeight=${bubble.intersect(r).height.clamp(0, 999)}');
          final lt = tester.getRect(find.descendant(of: find.widgetWithText(NavRailItem, l).first, matching: find.text(l)).first);
          final ic = tester.getRect(find.descendant(of: find.widgetWithText(NavRailItem, l).first, matching: find.byType(IconButton)).first);
          _note('    label=$lt labelCovered=${bubble.overlaps(lt)} icon=$ic iconCovered=${bubble.overlaps(ic)}');
        }
      }
      await _shot(tester, compact ? 'hover_compact' : 'hover');
    }
    await mouse.moveTo(const Offset(640, 400));
    await mouse.removePointer();
    ctx.read<SettingsBloc>().add(const UpdateCompactMenuMode(null));
    await _pumpFor(tester, const Duration(seconds: 2));
    debugDefaultTargetPlatformOverride = null;
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
