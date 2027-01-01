import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/core/messages/window_messages.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/core/windowing/app_window_scope.dart';
import 'package:otzaria/core/windowing/external_tab_drag.dart';
import 'package:otzaria/core/windowing/multiview/in_process_tab_drop.dart';
import 'package:otzaria/core/windowing/multiview/multiview_flag.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/core/windowing/window_fullscreen_cubit.dart';
import 'package:otzaria/core/windowing/window_manager_app_window_controller.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/navigation/view/reading_tabs_side_panel.dart';
import 'package:otzaria/navigation/view/tab_context_menu.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/work_status/work_status_cubit.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/workspace.dart';
import 'package:otzaria/workspaces/workspace_repository.dart';

import '../helpers/memory_settings_cache.dart';
import '../test_helpers/fake_view_window.dart';
import '../test_helpers/stub_settings_bloc.dart';
import 'menu_probe.dart';
void main() {
  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });
  for (final onSide in [false, true]) {
    testWidgets('probe tab menu onSide=$onSide', (tester) async {
      await _pumpStrip(
        tester,
        onSide: onSide,
        tabs: [for (var i = 0; i < 12; i++) _StubTab('ספר $i')],
      );
      final p = MenuProbe();
      for (var round = 0; round < 2; round++) {
        p.start();
        await tester.tapAt(
          tester.getCenter(find.text('ספר 3')),
          buttons: kSecondaryMouseButton,
        );
        await tester.pump();
        p.stop('tab-open-frame1 side=$onSide r$round');
        p.start();
        await tester.pumpAndSettle();
        p.stop('tab-open-settle side=$onSide r$round');
        p.start();
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        p.stop('tab-close side=$onSide r$round');
      }
    });
  }
}
Future<void> _ctrlClick(WidgetTester tester, String title) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.tap(find.text(title), warnIfMissed: false);
  await tester.pumpAndSettle();
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
}

/// קליק ימני על [title] ובחירת [action] מתפריט ההקשר.
Future<void> _menuAction(
  WidgetTester tester,
  String title,
  String action,
) async {
  await tester.tapAt(
    tester.getCenter(find.text(title)),
    buttons: kSecondaryMouseButton,
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(action));
  await tester.pumpAndSettle();
}

Future<TabsBloc> _pumpStrip(
  WidgetTester tester, {
  required bool onSide,
  Set<String> pinned = const {},
  List<OpenedTab>? tabs,
  Future<OpenedTab> Function(OpenedTab)? withCompanion,
}) async {
  tester.view.physicalSize = const Size(1200, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final initialTabs =
      tabs ??
      [
        for (final letter in ['א', 'ב', 'ג', 'ד'])
          _StubTab('ספר $letter')..isPinned = pinned.contains('ספר $letter'),
      ];
  final tabsBloc = TabsBloc(
    repository: _MemoryTabsRepository(initialTabs),
    disposeDelay: Duration.zero,
    withCompanion: withCompanion ?? ((tab) async => tab),
  )..add(LoadTabs());
  await tabsBloc.stream.firstWhere((s) => s.tabs.length == initialTabs.length);

  final workspaceBloc = WorkspaceBloc(repository: _MemoryWorkspaceRepository())
    ..add(LoadWorkspaces());
  await workspaceBloc.stream.firstWhere((s) => !s.isLoading);

  final settingsBloc = StubSettingsBloc(
    SettingsState.initial().copyWith(
      readingTabsPlacement: onSide
          ? SettingsRepository.readingTabsPlacementSide
          : SettingsRepository.readingTabsPlacementTop,
    ),
  );
  final historyBloc = _StubHistoryBloc();
  final navigationBloc = _StubNavigationBloc(
    const NavigationState(currentScreen: Screen.reading),
  );
  final pluginSystemBloc = _StubPluginSystemBloc();
  addTearDown(() async {
    await tabsBloc.close();
    await workspaceBloc.close();
    await settingsBloc.close();
    await historyBloc.close();
    await navigationBloc.close();
    await pluginSystemBloc.close();
  });

  await tester.pumpWidget(
    AppWindowScope(
      controller: const WindowManagerAppWindowController(),
      geometry: const WindowManagerAppWindowController(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<WorkStatusCubit>(create: (_) => WorkStatusCubit()),
          BlocProvider<TabsBloc>.value(value: tabsBloc),
          BlocProvider<WorkspaceBloc>.value(value: workspaceBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
          BlocProvider<HistoryBloc>.value(value: historyBloc),
          BlocProvider<NavigationBloc>.value(value: navigationBloc),
          BlocProvider<PluginSystemBloc>.value(value: pluginSystemBloc),
          BlocProvider<WindowFullscreenCubit>(
            create: (_) =>
                WindowFullscreenCubit(initial: false, persist: (_) async {}),
          ),
        ],
        child: MaterialApp(
          navigatorKey: AppWindowKeys.current.navigator,
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: onSide
                  ? const ReadingTabsSidePanel(
                      show: true,
                      child: SizedBox.expand(),
                    )
                  : SizedBox(
                      width: 900,
                      child: CustomTitleBar(onReadingSettingsPressed: () {}),
                    ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return tabsBloc;
}

class _MemoryWorkspaceRepository extends WorkspaceRepository {
  final _workspaces = [Workspace(name: 'ראשי', tabs: const [])];

  @override
  Future<(List<Workspace>, String?)> loadWorkspaces() async =>
      (List<Workspace>.of(_workspaces), _workspaces.first.id);

  @override
  Future<void> saveActiveWorkspaceId(String? id) async {}
}

class _StubTab extends OpenedTab {
  _StubTab(super.title, {this.transferable = true});

  /// כרטיסיה שאינה שורדת העברה לחלון אחר (`RunnerWindowChannel.canTransfer`).
  final bool transferable;

  @override
  OpenedTab clone() =>
      _StubTab(title, transferable: transferable)..isPinned = isPinned;

  @override
  Map<String, dynamic> toTransferJson() => transferable
      ? {'type': 'ToolTab', 'toolId': 'builtin.calendar', 'title': title}
      : {'type': 'NoSuchTab'};

  @override
  Map<String, dynamic> toJson() => {
    'type': 'TextBookTab',
    'title': title,
    'initalIndex': 0,
    'commentators': <String>[],
  };
}

class _MemoryTabsRepository extends TabsRepository {
  _MemoryTabsRepository(this._tabs);

  final List<OpenedTab> _tabs;

  @override
  List<OpenedTab> loadTabs({bool newRuntime = false}) => _tabs;

  @override
  int loadCurrentTabIndex() => 0;

  @override
  Future<void> saveTabs(List<OpenedTab> tabs, int currentTabIndex) async {}

  @override
  Future<void> saveCurrentTabIndex(
    List<OpenedTab> tabs,
    int currentTabIndex,
  ) async {}
}

class _StubHistoryBloc extends Cubit<HistoryState> implements HistoryBloc {
  _StubHistoryBloc() : super(HistoryInitial());

  @override
  void add(HistoryEvent event) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubNavigationBloc extends Cubit<NavigationState>
    implements NavigationBloc {
  _StubNavigationBloc(super.initialState);

  @override
  void add(NavigationEvent event) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubPluginSystemBloc extends Cubit<PluginSystemState>
    implements PluginSystemBloc {
  _StubPluginSystemBloc() : super(PluginSystemInitial());

  @override
  void add(PluginSystemEvent event) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// [WindowOpener] מדומה שזוכר עם אילו כרטיסיות נפתח כל חלון.
class _GroupWindowOpener implements WindowOpener {
  final List<String> calls = [];
  final List<OpenedTab?> activeTabs = [];
  final List<List<OpenedTab>> groups = [];
  Completer<bool>? openResult;

  @override
  Future<bool> openWindow({
    OpenedTab? tab,
    List<OpenedTab> tabs = const [],
    ({int x, int y})? origin,
    ({int left, int top, int width, int height})? bounds,
    bool inheritPlacement = true,
  }) async {
    calls.add('openWindow');
    activeTabs.add(tab);
    groups.add(tabs.isEmpty ? [?tab] : List.of(tabs));
    return openResult?.future ?? true;
  }

  @override
  Future<bool> openEmptyWindow() async => true;

  @override
  Future<bool> restoreLastClosedWindow() async => true;

  @override
  Future<bool> canOpenAnotherWindow() async {
    calls.add('canOpenAnotherWindow');
    return true;
  }

  @override
  Future<({int count, int max})?> windowCount() async => (count: 1, max: 4);

  @override
  Future<void> reportOpenWindowFailure() async {
    calls.add('reportOpenWindowFailure');
  }
}
