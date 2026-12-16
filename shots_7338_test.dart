// Local-only helper for the #7338 screenshots (never committed).
// Run: flutter test integration_test/shots_7338_test.dart -d linux --dart-define=SHOTS_DIR=<dir> [--dart-define=SHOTS_MODE=seed]

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _mode = String.fromEnvironment('SHOTS_MODE');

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

List<String> _texts(Pattern p) => [
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').contains(p)) (e.widget as Text).data!,
];

void _state(String name) {
  _note(
    '$name indexing=${_texts('אינדוקס')} progress=${find.byType(CircularProgressIndicator).evaluate().length + find.byType(LinearProgressIndicator).evaluate().length} '
    'rail=${_texts(RegExp(r'^(ספרייה|איתור|עיון|חיפוש|כלים|הגדרות)$'))}',
  );
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  Duration settle = const Duration(seconds: 3),
}) async {
  await _pumpFor(tester, settle);
  _state(name);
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('plugin database unreadable (#7338)', timeout: Timeout.none, (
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
    _note(
      'paths root=${await AppPaths.getDataRootPath()} lib=$libPath pluginsDb=${await AppPaths.resolvePluginsDbPath()}',
    );
    if (!libPath.endsWith('/.local/share/otzaria/books')) {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final plugins = ctx.read<PluginSystemBloc>();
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
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    if (_mode == 'seed') {
      // Wait for bundled plugins to be seeded into the plugin database.
      for (var i = 0; i < 90; i++) {
        final st = plugins.state;
        if (st is PluginSystemLoaded && st.plugins.isNotEmpty) break;
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      final st = plugins.state;
      _note(
        'seed state=${st.runtimeType} plugins=${st is PluginSystemLoaded ? st.plugins.map((p) => p.name).toList() : '-'}',
      );
      await _pumpFor(tester, const Duration(seconds: 5));
      _note('finished');
      File('$_dir/finished.txt').writeAsStringSync('ok');
      return;
    }

    final st = plugins.state;
    _note(
      'plugin state=${st.runtimeType} ${st is PluginSystemError ? 'message="${st.message}"' : st is PluginSystemLoaded ? 'plugins=${st.plugins.length}' : ''}',
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    final toolsTab = find.descendant(
      of: find.byType(MySettingsScreen),
      matching: find.text('כלים'),
    );
    _note('settings tools tab labels=${toolsTab.evaluate().length}');
    await tester.tap(toolsTab.first);
    await _pumpFor(tester, const Duration(seconds: 3));
    final card = find.text('תוספים מותקנים');
    _note('installed plugins card=${card.evaluate().length}');
    final anchor = card.evaluate().isNotEmpty
        ? card.first
        : find.text('כלים מובנים').first;
    await tester.ensureVisible(anchor);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(
      'message texts=${_texts('רשימת התוספים')} retry=${find.text('נסה שוב').evaluate().length} noPlugins=${_texts('לא נמצאו תוספים')}',
    );
    await _shot(tester, 'settings_tools');

    // The user presses "retry" (AFTER) or the list is re-read (BEFORE): the snack.
    plugins.add(LoadPlugins());
    await _pumpFor(tester, const Duration(milliseconds: 700));
    _note('snack texts=${_texts('תוספים')}');
    await _shot(tester, 'retry_snack', settle: Duration.zero);

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
