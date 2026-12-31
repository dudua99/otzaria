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
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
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
    await _waitUntil(tester, () => workspaces.state.workspaces.isNotEmpty);
    final keep = workspaces.state.workspaces.first.id;
    for (final w in [...workspaces.state.workspaces]) {
      if (w.name.startsWith('נושא')) {
        workspaces.add(RemoveWorkspace(w.id, targetWorkspaceId: keep));
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
    }
    const names = ['לימוד יומי', 'שיעור גמרא', 'הכנה לשבת'];
    for (final name in names) {
      if (workspaces.state.workspaces.any((w) => w.name == name)) continue;
      workspaces.add(AddWorkspace(name: name, tabs: const [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
    final flyout = TitleBarFlyoutController.of(bar);
    flyout.open(TitleBarFlyout.workspaces);
    await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
    await _pumpFor(tester, const Duration(seconds: 2));
    final settings = bar.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    void logGeom(String label) {
      final handles = find.byIcon(FluentIcons.re_order_dots_vertical_24_regular);
      final rows = find.byType(CompactListRow);
      if (handles.evaluate().isEmpty || rows.evaluate().isEmpty) {
        _note('$label geom: handles=${handles.evaluate().length}');
        return;
      }
      final h = tester.getRect(handles.first);
      final r = tester.getRect(rows.first);
      _note('$label geom: dpr=${tester.view.devicePixelRatio} dotsBox=$h row=$r handles=${handles.evaluate().length} docked=${flyout.isPinned}');
    }

    Finder handleOf(String name) {
      final y = tester.getCenter(_row(name).first).dy;
      final all = find.byIcon(FluentIcons.re_order_dots_vertical_24_regular);
      final hit = all.evaluate().where((e) {
        final box = e.renderObject! as RenderBox;
        final c = box.localToGlobal(box.size.center(Offset.zero));
        return (c.dy - y).abs() < 12;
      }).first;
      return find.byElementPredicate((e) => identical(e, hit));
    }

    var device = 20;
    Future<void> lightAndDarkStates(String theme) async {
      logGeom(theme);
      await _shot(tester, '${theme}_list');
      final mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        pointer: device++,
      );
      await mouse.addPointer(location: tester.getCenter(handleOf('לימוד יומי')));
      await mouse.moveBy(const Offset(0, 1));
      await _pumpFor(tester, const Duration(milliseconds: 600));
      await _shot(tester, '${theme}_hover');
      await mouse.removePointer();
      await _pumpFor(tester, const Duration(milliseconds: 600));
    }

    await lightAndDarkStates('light');

    // Drag from the handle of "הכנה לשבת" and hold above "לימוד יומי".
    final from = tester.getCenter(handleOf('הכנה לשבת'));
    final gesture = await tester.startGesture(
      from,
      kind: PointerDeviceKind.mouse,
      pointer: device++,
    );
    await _pumpFor(tester, const Duration(milliseconds: 200));
    await gesture.moveBy(const Offset(0, -6));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.moveTo(Offset(from.dx - 60, tester.getRect(_row('לימוד יומי')).top));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await _shot(tester, 'light_dragging');
    await gesture.moveTo(from);
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.up();
    await gesture.removePointer();
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('after drag workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');

    settings.add(const UpdateDarkMode(true));
    await _pumpFor(tester, const Duration(seconds: 2));
    await lightAndDarkStates('dark');
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    flyout.togglePin();
    await _pumpFor(tester, const Duration(seconds: 2));
    logGeom('docked');
    await _shot(tester, 'light_docked');
    flyout.togglePin();
    await _pumpFor(tester, const Duration(seconds: 1));
    flyout.open(TitleBarFlyout.workspaces);
    await _pumpFor(tester, const Duration(seconds: 1));

    for (var i = 1; i <= 12; i++) {
      final name = 'נושא $i';
      if (workspaces.state.workspaces.any((w) => w.name == name)) continue;
      workspaces.add(AddWorkspace(name: name, tabs: const [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    flyout.open(TitleBarFlyout.workspaces);
    await _pumpFor(tester, const Duration(seconds: 2));
    logGeom('long');
    await _shot(tester, 'light_long');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
