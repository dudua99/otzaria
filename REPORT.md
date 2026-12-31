DONE

# #8467 real-app shots
- OS: Ubuntu 24.04.5 LTS, native build (no chroot), x86_64, nproc 4
- Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62) in /opt/wpe-sdk/lib
- Library: SeforimLibrary v44-20261218123905 (seforim-schema7.db, 8,372 books), no prebuilt index; auto index update turned off by the first BEFORE run, so the shot runs had no indexing toast (logged indexingTexts=[] progress=0)
- BEFORE = upstream/dev aa70ad07f2c609afd540f12a14b915027275ab53; AFTER = feat/workspaces-drag-order-8467 320292a861717d64d906b33d0d014a2ceb35c648 (dev + 3 commits)
- Window 1280x800, DPR 1, Xvfb 1920x1080x24 + openbox, LANG=he_IL.UTF-8; nav labels logged in Hebrew
- user_state.db removed before each phase (same 4 workspaces created by the harness); 'restart' = second AFTER start without removing it
- PNGs: qa-shots/drag8467-real @ 7fb090b9c2e68fbd908cbeab4332295386db889d

Did not go as planned: first BEFORE run failed to compile (wrong import path in the harness); second BEFORE run had the indexing toast (fresh preferences) and a post-test IndexingBloc error; those PNGs were replaced by the third BEFORE run (EXIT 0). Two watchers ran in the second run (stale one from the first); fixed with pkill before each phase. AFTER log has one 'File modified during build. Build must be rerun.' line; the build reran by itself, EXIT 0.

## PNGs
- after_dragging.png 1280x800
- after_dropped.png 1280x800
- after_list.png 1280x800
- after_menu.png 1280x800
- before_dragging.png 1280x800
- before_dropped.png 1280x800
- before_list.png 1280x800
- before_menu.png 1280x800
- compare_dropped.png 2560x800
- compare_menu.png 2560x800
- restart_list.png 1280x800

## [SHOTS] log before
```
[SHOTS] phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav texts: {ספרייה, חיפוש, כלים, הגדרות}
[SHOTS] workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
[SHOTS] state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 moveUp=0 moveDown=0
[SHOTS] ready list window=1280x800
[SHOTS] state menu rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 moveUp=0 moveDown=0
[SHOTS] ready menu window=1280x800
[SHOTS] state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 moveUp=0 moveDown=0
[SHOTS] ready dragging window=1280x800
[SHOTS] after drop workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
[SHOTS] state dropped rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 moveUp=0 moveDown=0
[SHOTS] ready dropped window=1280x800
[SHOTS] finished
```
watch.log before:
```
08:04:09 watching /tmp/shots_before
08:04:50 captured list wid=8388611 size=1280x800
08:04:54 captured menu wid=8388611 size=1280x800
08:04:58 captured dragging wid=8388611 size=1280x800
08:05:03 captured dropped wid=8388611 size=1280x800
08:05:04 finished
```

## [SHOTS] log after
```
[SHOTS] phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav texts: {ספרייה, חיפוש, כלים, הגדרות}
[SHOTS] workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
[SHOTS] state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
[SHOTS] ready list window=1280x800
[SHOTS] state menu rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=1 moveUp=1 moveDown=1
[SHOTS] ready menu window=1280x800
[SHOTS] state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
[SHOTS] ready dragging window=1280x800
[SHOTS] after drop workspaces=[שולחן עבודה 1, הכנה לשבת, לימוד יומי, שיעור גמרא]
[SHOTS] state dropped rows=[שולחן עבודה 1, ריק, הכנה לשבת, ריק, לימוד יומי, ריק, שיעור גמרא, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
[SHOTS] ready dropped window=1280x800
[SHOTS] finished
```
watch.log after:
```
08:08:17 watching /tmp/shots_after
08:11:10 captured list wid=8388611 size=1280x800
08:11:14 captured menu wid=8388611 size=1280x800
08:11:18 captured dragging wid=8388611 size=1280x800
08:11:23 captured dropped wid=8388611 size=1280x800
08:11:24 finished
```

## [SHOTS] log restart
```
[SHOTS] phase=restart paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav texts: {ספרייה, חיפוש, כלים, הגדרות}
[SHOTS] after restart workspaces=[שולחן עבודה 1, הכנה לשבת, לימוד יומי, שיעור גמרא]
[SHOTS] state list rows=[שולחן עבודה 1, ריק, הכנה לשבת, ריק, לימוד יומי, ריק, שיעור גמרא, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
[SHOTS] ready list window=1280x800
[SHOTS] finished
```
watch.log restart:
```
08:14:30 watching /tmp/shots_restart
08:16:20 captured list wid=8388611 size=1280x800
08:16:21 finished
```

## Harness (integration_test/shots_8467_test.dart, never committed)
```dart
// Local-only helper for the #8467 screenshots (never committed).
// Run: flutter test integration_test/shots_8467_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
    TitleBarFlyoutController.of(bar).open(TitleBarFlyout.workspaces);
    await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
    await _pumpFor(tester, const Duration(seconds: 2));
    await _shot(tester, 'list');

    // Row menu (right click) on the second workspace.
    await tester.tapAt(
      tester.getCenter(_row('שיעור גמרא')),
      buttons: kSecondaryButton,
      kind: PointerDeviceKind.mouse,
    );
    await _pumpFor(tester, const Duration(seconds: 1));
    await _shot(tester, 'menu');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));

    // Drag "הכנה לשבת" over "לימוד יומי" and hold it there.
    final gesture = await tester.startGesture(
      tester.getCenter(_row('הכנה לשבת')),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    await gesture.moveBy(const Offset(0, -6));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.moveTo(tester.getCenter(_row('לימוד יומי')) + const Offset(-40, 0));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _shot(tester, 'dragging');
    await gesture.up();
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('after drop workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
    await _shot(tester, 'dropped');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
