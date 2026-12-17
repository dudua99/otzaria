// Local-only helper for the #7727 round-2 screenshots (never committed).
// Run: flutter test integration_test/shots_7727b_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';

import 'package:flutter/foundation.dart';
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
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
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

String _r(Rect r) =>
    'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} '
    'R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)}';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('nav rail shortcut tooltip (#7727)', timeout: Timeout.none, (
    tester,
  ) async {
    // Windows is what the reporter uses (tooltip text metrics follow it).
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('lib=$libPath');
    if (!libPath.endsWith('.local/share/otzaria/books')) {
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
    final dpr = tester.view.devicePixelRatio;
    final items = find.byType(NavRailItem);
    _note(
      'dpr=$dpr platform=${Theme.of(ctx).platform} rail labels: '
      '${items.evaluate().map((e) => (e.widget as NavRailItem).label).toList()}',
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: const Offset(640, 400));

    for (final dark in [false, true]) {
      ctx.read<SettingsBloc>().add(const UpdateFollowSystemTheme(false));
      ctx.read<SettingsBloc>().add(UpdateDarkMode(dark));
      await _pumpFor(tester, const Duration(seconds: 2));
      final theme = dark ? 'dark' : 'light';
      for (final (key, label) in [
        ('search', 'חיפוש'),
        ('study', 'עיון'),
        ('library', 'ספרייה'),
      ]) {
        if (dark && key != 'search') continue;
        final item = find.widgetWithText(NavRailItem, label);
        if (item.evaluate().isEmpty) {
          _note('MISSING item $label');
          continue;
        }
        final tooltip = (item.evaluate().first.widget as NavRailItem).tooltip;
        final button = find.descendant(
          of: item,
          matching: find.byType(IconButton),
        );
        await gesture.moveTo(const Offset(640, 400));
        await _pumpFor(tester, const Duration(seconds: 1));
        final center = tester.getCenter(button);
        await gesture.moveTo(center);
        await _pumpFor(tester, const Duration(seconds: 3));
        final msg = find.text(tooltip ?? '');
        if (msg.evaluate().isEmpty) {
          _note('NO TOOLTIP for $label ($tooltip)');
          continue;
        }
        final bubble = tester.getRect(
          find.ancestor(of: msg, matching: find.byType(Container)).first,
        );
        final idx = items.evaluate().toList().indexWhere(
          (e) => (e.widget as NavRailItem).label == label,
        );
        String neighbour(int i) {
          if (i < 0 || i >= items.evaluate().length) return 'none';
          final e = items.evaluate().elementAt(i);
          final n = find.byWidget(e.widget);
          final icon = tester.getRect(
            find.descendant(of: n, matching: find.byType(IconButton)),
          );
          final lbl = tester.getRect(
            find.descendant(
              of: n,
              matching: find.text((e.widget as NavRailItem).label),
            ),
          );
          return '${(e.widget as NavRailItem).label} button ${_r(icon)} '
              'overlap=${bubble.overlaps(icon)} label ${_r(lbl)} '
              'covered=${bubble.intersect(lbl).height > 0 ? bubble.intersect(lbl).height.toStringAsFixed(1) : 0}px';
        }

        _note(
          '$theme $key "$tooltip": pointer=(${center.dx.toStringAsFixed(1)},${center.dy.toStringAsFixed(1)}) '
          'button ${_r(tester.getRect(button))} bubble ${_r(bubble)} '
          'containsPointer=${bubble.contains(center)} '
          'overlapsButton=${bubble.overlaps(tester.getRect(button))} '
          'lines=${(tester.getSize(msg).height / 16).toStringAsFixed(2)}x16 '
          'above: ${neighbour(idx - 1)} | below: ${neighbour(idx + 1)}',
        );
        final indexing = find.textContaining('אינדוקס').evaluate().length;
        _note('indexing texts=$indexing');
        await _shot(tester, '${key}_$theme');
      }
    }
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(false));
    await gesture.removePointer();
    debugDefaultTargetPlatformOverride = null;
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
