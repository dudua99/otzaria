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

void _common(String name) {
  final busy = [
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').contains('אינדוקס'))
        (e.widget as Text).data!,
  ];
  _note(
    '$name indexing=$busy progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'snackbars=${find.byType(SnackBar).evaluate().length} dialogs=${find.byType(Dialog).evaluate().length} rail=${[
      for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות', 'Library'])
        if (find.text(l).evaluate().isNotEmpty) l,
    ]}',
  );
}

Rect _rect(WidgetTester tester, Finder f) => tester.getRect(f.first);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('nav rail tooltip (#7727)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    // הבאג דווח ב-Windows: theme.platform = windows (כמו באפליקציה שם).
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
    final settings = ctx.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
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
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'platform=${Theme.of(tester.element(find.byType(NavRailItem).first)).platform} '
      'direction=${Directionality.of(tester.element(find.byType(NavRailItem).first))}',
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: const Offset(640, 400));

    for (final dark in [false, true]) {
      final theme = dark ? 'dark' : 'light';
      settings.add(UpdateDarkMode(dark));
      await gesture.moveTo(const Offset(640, 400));
      await _pumpFor(tester, const Duration(seconds: 3));
      for (final label in ['חיפוש', 'עיון']) {
        final item = find.widgetWithText(NavRailItem, label);
        final button = find.descendant(
          of: item,
          matching: find.byType(IconButton),
        );
        final pointer = tester.getCenter(button.first);
        await gesture.moveTo(pointer);
        await _pumpFor(tester, const Duration(seconds: 3));
        final tooltip = (tester.widget(
          find.descendant(of: item, matching: find.byType(Tooltip)).first,
        ) as Tooltip).message!;
        final msg = find.text(tooltip);
        final bubble = msg.evaluate().isEmpty
            ? null
            : _rect(
                tester,
                find.ancestor(of: msg, matching: find.byType(Container)),
              );
        final buttonRect = _rect(tester, button);
        final neighbours = <String, bool>{};
        for (final other in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים']) {
          if (other == label) continue;
          final o = find.widgetWithText(NavRailItem, other);
          if (o.evaluate().isEmpty) continue;
          neighbours[other] = bubble != null && bubble.overlaps(_rect(tester, o));
        }
        final name = '${label == 'חיפוש' ? 'search' : 'study'}_$theme';
        _note(
          '$name tooltip="$tooltip" pointer=$pointer button=$buttonRect bubble=$bubble '
          'containsPointer=${bubble?.contains(pointer)} overlapsButton=${bubble?.overlaps(buttonRect)} '
          'overlapsNeighbourItems=$neighbours',
        );
        File('$_dir/pointer_$name.txt').writeAsStringSync(
          '${pointer.dx} ${pointer.dy}',
        );
        _common(name);
        await _shot(tester, name);
        await gesture.moveTo(const Offset(640, 400));
        await _pumpFor(tester, const Duration(seconds: 2));
      }
    }
    await gesture.removePointer();
    settings.add(const UpdateDarkMode(false));
    debugDefaultTargetPlatformOverride = null;
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
