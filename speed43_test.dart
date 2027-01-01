// Local-only measurement for speed43 (never committed).
// Run: flutter test integration_test/speed43_test.dart -d linux --dart-define=OUT=<file> --dart-define=TAG=<tag>

import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/windowing/multiview/view_window_opener.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _tag = String.fromEnvironment('TAG');
const _runs = int.fromEnvironment('RUNS', defaultValue: 5);

void _note(String s) {
  // ignore: avoid_print
  print('[M43] $s');
  File(_out).writeAsStringSync('$_tag\t$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

final Map<String, int> _builds = {};
int _total = 0;
bool _on = false;
int _frames = 0;
int _buildUs = 0;

void _count(Element e, bool builtOnce) {
  if (!_on) return;
  _total++;
  final k = e.widget.runtimeType.toString().split('<').first;
  _builds[k] = (_builds[k] ?? 0) + 1;
}

void _start() {
  _builds.clear();
  _total = 0;
  _frames = 0;
  _buildUs = 0;
  _on = true;
}

String _stop() {
  _on = false;
  final top = (_builds.entries.toList()..sort((a, b) => b.value - a.value))
      .take(25)
      .map((e) => '${e.key}=${e.value}')
      .join(',');
  return 'builds=$_total frames=$_frames buildMs=${(_buildUs / 1000).toStringAsFixed(1)} top=[$top]';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('speed43 $_tag', timeout: Timeout.none, (tester) async {
    FlutterError.onError = (d) => _note('FLUTTER ERROR ${d.exceptionAsString()}');
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    while (find.byType(App).evaluate().isEmpty) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    await _pumpFor(tester, const Duration(seconds: 8));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    debugOnRebuildDirtyWidget = _count;
    SchedulerBinding.instance.addTimingsCallback((ts) {
      if (!_on) return;
      for (final t in ts) {
        _frames++;
        _buildUs += t.buildDuration.inMicroseconds;
      }
    });
    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList()
      ..sort((a, b) => a.title.compareTo(b.title));
    final pick = [for (var i = 0; i < 40; i++) texts[(i * 97) % texts.length]];
    _note('books total=${texts.length} picked=${pick.map((b) => b.title).take(5).toList()}');

    final wsBloc = ctx.read<WorkspaceBloc>();
    Future<void> openSet(List<TextBook> books) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final list = <OpenedTab>[
        for (final b in books)
          TextBookTab(book: b, index: 0, commentators: const []),
      ];
      tabs.add(ReplaceAllTabs(list, 0));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
    }

    // Two workspaces with 20 tabs each.
    await openSet(pick.sublist(0, 20));
    wsBloc.add(AddWorkspace(name: 'M43-A', tabs: tabs.state.tabs, currentTabIndex: 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    await openSet(pick.sublist(20, 40));
    wsBloc.add(AddWorkspace(name: 'M43-B', tabs: tabs.state.tabs, currentTabIndex: 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    const extra = int.fromEnvironment('EXTRA', defaultValue: 0);
    for (var i = 0; i < extra; i++) {
      wsBloc.add(AddWorkspace(name: 'M43-X$i', tabs: tabs.state.tabs, currentTabIndex: 0));
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    final ids = {
      for (final w in wsBloc.state.workspaces)
        if (w.name.startsWith('M43-')) w.name: w.id,
    };
    _note('workspaces=${wsBloc.state.workspaces.length} ids=$ids active=${wsBloc.state.activeWorkspaceId}');

    Future<void> switchTo(String name, String label) async {
      final done = Completer<bool?>();
      _start();
      final sw = Stopwatch()..start();
      wsBloc.add(
        SwitchToWorkspace(
          sourceWorkspaceId: wsBloc.state.activeWorkspaceId,
          targetWorkspaceId: ids[name]!,
          readCurrentTabs: () => (
            tabs: tabs.state.tabs,
            activeTabIndex: tabs.state.currentTabIndex,
            activePane: tabs.state.activePaneSide,
          ),
          onCompleted: done.complete,
        ),
      );
      while (!done.isCompleted) {
        await tester.pump(const Duration(milliseconds: 5));
      }
      final blocMs = sw.elapsedMilliseconds;
      await _pumpFor(tester, const Duration(seconds: 3));
      _note(
        '$label switch->$name blocMs=$blocMs tabs=${tabs.state.tabs.length} '
        'built=${tabs.state.tabs.whereType<TextBookTab>().where((t) => t.blocState.runtimeType.toString() != 'TextBookInitial').length} ${_stop()}',
      );
    }

    // First switch initialises the active id; then alternate.
    await switchTo('M43-A', 'warmup');
    for (var i = 0; i < _runs; i++) {
      await switchTo('M43-B', 'run$i');
      await switchTo('M43-A', 'run$i');
    }

    // Second window.
    if (const bool.fromEnvironment('WIN', defaultValue: true)) {
      for (var i = 0; i < 3; i++) {
        _start();
        final sw = Stopwatch()..start();
        final ok = await ViewWindowOpener.instance.openEmptyWindow();
        final openMs = sw.elapsedMilliseconds;
        await _pumpFor(tester, const Duration(seconds: 4));
        _note('window$i opened=$ok openMs=$openMs views=${PlatformDispatcher.instance.views.length} ${_stop()}');
        _note('  views ids=${PlatformDispatcher.instance.views.map((v) => v.viewId).toList()}');
        break;
      }
    }

    // Clean up the two workspaces (not measured).
    _note('finished');
  });
}
