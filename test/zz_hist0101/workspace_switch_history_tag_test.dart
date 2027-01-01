import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/pdf_commentators_tab.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/bloc/workspace_state.dart';
import 'package:otzaria/workspaces/workspace.dart';
import 'package:otzaria/workspaces/workspace_repository.dart';

import '../helpers/memory_settings_cache.dart';

/// hist0101: after a workspace switch, is the active tab of the NEW workspace
/// written to history with the PREVIOUS workspace?
///
/// Real TabsBloc, WorkspaceBloc and HistoryBloc (SQLite). The two listeners are
/// copied 1:1 from the app:
/// - reading_screen.dart: BlocListener<TabsBloc> -> CaptureStateForHistory
///   (listenWhen: currentTabIndex or tabs.length changed)
/// - main_window_screen.dart: BlocListener<WorkspaceBloc> ->
///   SetCurrentWorkspaceName
/// and onWorkspaceTabsChanged is the body of _replaceWindowTabs
/// (window_scope_providers.dart).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late UserStateDatabase database;
  late UserStateListStore store;

  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    directory = Directory.systemTemp.createTempSync('hist0101_');
    database = UserStateDatabase.openAt('${directory.path}/state.db');
    UserStateDatabase.debugWriteInline = true;
    store = UserStateListStore(database: database);
  });

  tearDown(() {
    store.dispose();
    database.close();
    UserStateDatabase.debugWriteInline = false;
    directory.deleteSync(recursive: true);
  });

  PdfBookTab pdf(String title, int page) => PdfBookTab(
    book: PdfBook(title: title, path: '/nonexistent/$title.pdf'),
    pageNumber: page,
  );

  Future<List<({bool isSearch, String ref, String ws})>> switchAndRead(
    WidgetTester tester, {
    required List<OpenedTab> sourceTabs,
    required List<OpenedTab> targetTabs,
    int targetActive = 0,
  }) async {
    final workspaceA = Workspace(name: 'שולחן א', tabs: const []);
    final workspaceB = Workspace(
      name: 'שולחן ב',
      tabs: targetTabs,
      activeTabIndex: targetActive,
    );
    final tabsBloc = TabsBloc(repository: _FakeTabsRepository());
    final historyBloc = HistoryBloc(HistoryRepository(store: store));
    final workspaceBloc = WorkspaceBloc(
      repository: _FakeWorkspaceRepository(
        workspaces: [workspaceA, workspaceB],
        activeWorkspaceId: workspaceA.id,
      ),
      onWorkspaceTabsChanged: (tabs, activeIndex, activePane) async {
        final applied = tabsBloc.stream.firstWhere(
          (state) =>
              identical(state.tabs, tabs) &&
              state.currentTabIndex == activeIndex,
        );
        tabsBloc.add(
          ReplaceAllTabs(tabs, activeIndex, activePane: activePane),
        );
        await applied;
      },
    );

    await tester.runAsync(() async {
      await historyBloc.stream.firstWhere((s) => s is HistoryLoaded);
      workspaceBloc.add(LoadWorkspaces());
      await workspaceBloc.stream.firstWhere((s) => !s.isLoading);
      tabsBloc.add(ReplaceAllTabs(sourceTabs, 0));
      await tabsBloc.stream.firstWhere((s) => s.tabs.isNotEmpty);
    });

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: tabsBloc),
          BlocProvider.value(value: historyBloc),
          BlocProvider.value(value: workspaceBloc),
        ],
        child: MultiBlocListener(
          listeners: [
            // main_window_screen.dart
            BlocListener<WorkspaceBloc, WorkspaceState>(
              listenWhen: (previous, current) =>
                  previous.activeWorkspaceId != current.activeWorkspaceId ||
                  previous.activeWorkspace?.name !=
                      current.activeWorkspace?.name ||
                  (previous.isLoading && !current.isLoading),
              listener: (context, state) {
                final workspace = state.activeWorkspace;
                context.read<HistoryBloc>().add(
                  SetCurrentWorkspaceName(
                    workspace?.name,
                    workspaceId: workspace?.id,
                  ),
                );
              },
            ),
            // reading_screen.dart
            BlocListener<TabsBloc, TabsState>(
              listener: (context, state) {
                if (state.hasOpenTabs) {
                  context.read<HistoryBloc>().add(
                    CaptureStateForHistory(state.currentTab!),
                  );
                }
              },
              listenWhen: (previous, current) =>
                  previous.currentTabIndex != current.currentTabIndex ||
                  previous.tabs.length != current.tabs.length,
            ),
          ],
          child: const SizedBox(),
        ),
      ),
    );
    // The app knows the starting workspace (SetCurrentWorkspaceName after
    // LoadWorkspaces); here the listener mounted after loading, so set it.
    historyBloc.add(
      SetCurrentWorkspaceName(workspaceA.name, workspaceId: workspaceA.id),
    );
    await tester.pump();

    await tester.runAsync(() async {
      workspaceBloc.add(
        SwitchToWorkspace(
          sourceWorkspaceId: workspaceA.id,
          targetWorkspaceId: workspaceB.id,
          readCurrentTabs: () => (
            tabs: tabsBloc.state.tabs,
            activeTabIndex: tabsBloc.state.currentTabIndex,
            activePane: tabsBloc.state.activePaneSide,
          ),
        ),
      );
      await workspaceBloc.stream.firstWhere(
        (s) => s.activeWorkspaceId == workspaceB.id && !s.isChangingTabs,
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();
    // Only what the switch captured: forget the live current tab at flush.
    final flushed = tester.runAsync(
      () => historyBloc.stream
          .firstWhere((s) => s is HistoryLoaded && s.history.isNotEmpty)
          .timeout(
            const Duration(seconds: 2),
            onTimeout: () => historyBloc.state,
          ),
    );
    historyBloc.add(FlushHistory());
    await tester.pump();
    final state = await flushed;
    final history = state?.history ?? const <Bookmark>[];
    // ignore: avoid_print
    for (final b in history) {
      // ignore: avoid_print
      print(
        'HIST ${b.isSearch ? 'search' : 'read'} ref=${b.ref} '
        'workspace=${b.workspaceName}/${b.workspaceId == workspaceA.id
            ? 'A'
            : b.workspaceId == workspaceB.id
            ? 'B'
            : b.workspaceId}',
      );
    }
    await tester.runAsync(() async {
      await workspaceBloc.close();
      await historyBloc.close();
      await tabsBloc.close();
    });
    return [
      for (final b in history)
        (
          isSearch: b.isSearch,
          ref: b.ref,
          ws: b.workspaceId == workspaceA.id
              ? 'A'
              : b.workspaceId == workspaceB.id
              ? 'B'
              : '${b.workspaceId}',
        ),
    ];
  }

  testWidgets('search tab of the target workspace', (tester) async {
    final history = await switchAndRead(
      tester,
      sourceTabs: [pdf('ביצה', 3)],
      targetTabs: [pdf('שבת', 2), SearchingTab('ממון מזיק', 'ממון מזיק')],
      targetActive: 1,
    );
    final search = history.where((b) => b.isSearch).toList();
    expect(search, hasLength(1));
    expect(search.single.ws, 'B', reason: 'tagged with A = bug');
  });

  testWidgets('split PDF + PDF commentators of the target', (tester) async {
    final source = pdf('משנה ברכות', 4);
    final history = await switchAndRead(
      tester,
      sourceTabs: [pdf('ביצה', 3)],
      targetTabs: [
        pdf('שבת', 2),
        CombinedTab(
          rightTab: source,
          leftTab: PdfCommentatorsTab(sourceTab: source),
        ),
      ],
      targetActive: 1,
    );
    final reads = history.where((b) => !b.isSearch).toList();
    expect(reads, isNotEmpty, reason: 'nothing captured');
    for (final b in reads) {
      expect(b.ws, 'B', reason: '${b.ref} tagged with A = bug');
    }
  });

  testWidgets('plain PDF tab of the target (controller not ready)', (
    tester,
  ) async {
    final history = await switchAndRead(
      tester,
      sourceTabs: [pdf('ביצה', 3)],
      targetTabs: [pdf('שבת', 2), pdf('עירובין', 5)],
      targetActive: 1,
    );
    // Expected: nothing (a cloned tab has no ready controller/bloc yet).
    expect(history, isEmpty);
  });
}

class _FakeTabsRepository extends TabsRepository {
  @override
  List<OpenedTab> loadTabs({bool newRuntime = false}) => const [];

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

class _FakeWorkspaceRepository extends WorkspaceRepository {
  _FakeWorkspaceRepository({
    required List<Workspace> workspaces,
    required String this._activeWorkspaceId,
  }) : _workspaces = List<Workspace>.from(workspaces);

  List<Workspace> _workspaces;
  String? _activeWorkspaceId;

  @override
  Future<(List<Workspace>, String?)> loadWorkspaces() async =>
      (List<Workspace>.from(_workspaces), _activeWorkspaceId);

  @override
  Future<List<Workspace>> mutateWorkspaces(
    List<Workspace> Function(List<Workspace> current) apply,
  ) async {
    _workspaces = List<Workspace>.from(
      apply(List<Workspace>.from(_workspaces)),
    );
    return List<Workspace>.from(_workspaces);
  }

  @override
  Future<void> saveActiveWorkspaceId(String? id) async {
    _activeWorkspaceId = id;
  }
}
