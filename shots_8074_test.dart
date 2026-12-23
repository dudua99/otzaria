// Local-only helper for the #8074 screenshots (never committed).
// Run: flutter test integration_test/shots_8074_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PLUGIN_DIR=<dir>

import 'dart:io';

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
import 'package:otzaria/plugins/models/plugin_permission_labels.dart';
import 'package:otzaria/plugins/repository/plugin_registry_repository.dart';
import 'package:otzaria/plugins/view/plugin_settings_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _pluginDir = String.fromEnvironment('PLUGIN_DIR');
const _pluginId = 'com.otzaria.design-gallery';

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
  final busy = find.textContaining('אינדוקס').evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note('ready $name window=${size.width.round()}x${size.height.round()} '
      'dpr=${tester.view.devicePixelRatio} indexing/progress widgets=$busy');
  for (final e in find.textContaining('אינדוקס').evaluate()) {
    _note('  indexing text: ${(e.widget as Text).data}');
  }
  for (final e in find.byType(LinearProgressIndicator).evaluate()) {
    _note('  progress at ${tester.getRect(find.byWidget(e.widget)).toString()}');
  }
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

void _logRow(WidgetTester tester, String name, String label) {
  final text = find.text(label);
  _note('$name label "$label" found=${text.evaluate().length}');
  if (text.evaluate().isEmpty) return;
  final row = find.ancestor(of: text.first, matching: find.byType(ListTile));
  final rowRect = row.evaluate().isEmpty
      ? tester.getRect(text.first)
      : tester.getRect(row.first);
  final labelRect = tester.getRect(text.first);
  _note('$name row rect=${rowRect.left.round()},${rowRect.top.round()},'
      '${rowRect.width.round()}x${rowRect.height.round()} '
      'label height=${labelRect.height.round()}');
  File('$_dir/rect_$name.txt').writeAsStringSync(
    '${rowRect.left.round()} ${rowRect.top.round()} '
    '${rowRect.width.round()} ${rowRect.height.round()}',
  );
  final description = getPermissionInfo('app.startup_contributions').description;
  _note('$name description shown=${find.text(description).evaluate().length} '
      'len=${description.length}: $description');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('startup contributions permission wording (#8074)',
      timeout: Timeout.none, (tester) async {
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
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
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
    await windowManager.setSize(const Size(1280, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final rail = <String>[
      for (final l in ['ספרייה', 'חיפוש', 'הגדרות'])
        '$l=${find.text(l).evaluate().length}',
    ];
    _note('rail labels $rail');

    final ctx = tester.element(find.byType(App));
    final bloc = ctx.read<PluginSystemBloc>();
    final repo = PluginRegistryRepository();
    // A previous run may have left the dev plugin registered.
    if (await repo.getPlugin(_pluginId) != null) {
      _note('removing previous dev plugin');
      bloc.add(const DetachDevelopmentPluginRequested(_pluginId));
      await _pumpFor(tester, const Duration(seconds: 4));
    }
    _note('requesting dev install from $_pluginDir');
    bloc.add(const LoadDevelopmentPluginRequested(_pluginDir));
    final label = getPermissionInfo('app.startup_contributions').label;
    await _waitUntil(tester, () => find.text(label).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 2));
    _logRow(tester, 'install', label);
    await _shot(tester, 'install');

    // Confirm with the default choices.
    final confirm = find.text('התקן');
    _note('confirm buttons: ${confirm.evaluate().length}');
    await tester.tap(confirm.last);
    await _pumpFor(tester, const Duration(seconds: 4));
    final installed = await repo.getPlugin(_pluginId);
    _note('installed=${installed != null}');
    if (installed == null) throw StateError('not installed');
    final settingsCtx = tester.element(find.byType(App));
    // ignore: unawaited_futures
    showPluginSettingsDialog(
      tester.element(find.byType(Navigator).first),
      installed,
    );
    await _waitUntil(tester, () => find.text(label).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 2));
    final scrollable = find.byType(Scrollable);
    if (scrollable.evaluate().isNotEmpty) {
      await tester.ensureVisible(find.text(label).first);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _logRow(tester, 'permissions', label);
    await _shot(tester, 'permissions');
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    settingsCtx.read<PluginSystemBloc>().add(
      const DetachDevelopmentPluginRequested(_pluginId),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
