// Local-only helper for the #7033 screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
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

void _state(WidgetTester tester, String label) {
  final texts = <String>[
    for (final e in find.byType(Text).evaluate())
      if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  ];
  final nameShown = find
      .byKey(const ValueKey('title-bar-workspace-name'))
      .evaluate()
      .length;
  final busy = texts.where((t) => t.contains('אינדוקס')).length;
  final rail = texts
      .where((t) => const {'ספרייה', 'חיפוש', 'עיון', 'הגדרות', 'כלים', 'איתור'}
          .contains(t))
      .toSet();
  _note('$label: nameWidget=$nameShown hasGemara=${texts.contains('גמרא ברכות')} '
      'indexingTexts=$busy progress=${find.byType(LinearProgressIndicator).evaluate().length} '
      'rail=$rail exception=${tester.takeException()}');
}


void _nameColor(WidgetTester tester, String mode) {
  final name = find.byKey(const ValueKey('title-bar-workspace-name'));
  if (name.evaluate().isEmpty) {
    _note('$mode name color: (no name widget)');
    return;
  }
  final rich = find.descendant(of: name, matching: find.byType(RichText));
  final rt = rich.evaluate().isEmpty ? null : rich.evaluate().first.widget as RichText;
  final style = rt?.text.style;
  final cs = Theme.of(tester.element(name)).colorScheme;
  _note('$mode name color=${style?.color} weight=${style?.fontWeight} size=${style?.fontSize} onSurface=${cs.onSurface} onSurfaceVariant=${cs.onSurfaceVariant}');
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  _state(tester, name);
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(),
      timeout: const Duration(seconds: 90));
}

Future<void> _resize(WidgetTester tester, double w, double h) async {
  await windowManager.setSize(Size(w, h));
  await windowManager.setPosition(Offset.zero);
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('workspace name in the top bar (#7033)', timeout: Timeout.none, (
    tester,
  ) async {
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
    _note('lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final workspaces = ctx.read<WorkspaceBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // Two workspaces: "גמרא ברכות" (active) and "שיעור ערב".
    await _waitUntil(tester, () => workspaces.state.activeWorkspace != null);
    final activeId = workspaces.state.activeWorkspace!.id;
    for (final w in [...workspaces.state.workspaces]) {
      if (w.id != activeId) workspaces.add(RemoveWorkspace(w.id));
    }
    await _pumpFor(tester, const Duration(seconds: 1));
    workspaces.add(RenameWorkspace(workspaceId: activeId, newName: 'גמרא ברכות'));
    workspaces.add(
      const AddWorkspace(name: 'שיעור ערב', tabs: [], currentTabIndex: 0),
    );
    await _waitUntil(tester, () => workspaces.state.workspaces.length == 2);
    _note('workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()} '
        'active=${workspaces.state.activeWorkspace?.name}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook text(String title) => books.firstWhere((b) => b.title == title);
    for (final t in ['ברכות', 'שבת', 'עירובין', 'פסחים', 'יומא']) {
      tabs.add(AddTab(TextBookTab(book: text(t), index: 0, commentators: const [])));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    for (final mode in ['light', 'dark']) {
      ctx.read<SettingsBloc>().add(UpdateDarkMode(mode == 'dark'));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _resize(tester, 1280, 800);
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, Duration(seconds: mode == 'light' ? 15 : 5));
      _nameColor(tester, mode);
      await _shot(tester, 'wide_reading_$mode');

      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'wide_library_$mode');

      await _resize(tester, 700, 800);
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      await _shot(tester, 'medium_reading_$mode');
    }
    ctx.read<SettingsBloc>().add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
