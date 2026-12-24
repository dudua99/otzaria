import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/app_scope/app_scope_providers.dart';
import 'package:otzaria/app_scope/process_duties.dart';
import 'package:otzaria/app_scope/window_scope_providers.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/models/tool_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';

import '../helpers/memory_settings_cache.dart';

/// סופר את קריאות הסשן השמור של החלון (שורה + פענוח כל הכרטיסיות).
class _CountingSessions extends WindowSessionStore {
  _CountingSessions(UserStateDatabase database) : super(database: database);

  int openedReads = 0;

  @override
  WindowSession? loadOpened(int slot) {
    openedReads++;
    return super.loadOpened(slot);
  }
}

void main() {
  late Directory tmp;
  late UserStateDatabase database;
  late _CountingSessions sessions;

  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  setUp(() async {
    tmp = Directory.systemTemp.createTempSync('otzaria_window_start_');
    database = UserStateDatabase.openAt('${tmp.path}/user_state.db');
    await database.database;
    sessions = _CountingSessions(database);
    TabsRepository.debugSessions = sessions;
  });

  tearDown(() async {
    TabsRepository.debugSessions = null;
    ProcessDuties.debugOverride = null;
    database.close();
    if (tmp.existsSync()) tmp.deleteSync(recursive: true);
  });

  Future<BuildContext> pumpWindow(
    WidgetTester tester,
    WindowTabsSession session,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      AppScopeProviders(
        settingsRepository: SettingsRepository(),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: WindowScopeProviders(
            historyRepository: HistoryRepository(),
            tabsSession: session,
            child: Builder(
              builder: (ctx) {
                context = ctx;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
    return context;
  }

  testWidgets('עליית חלון קוראת ומפענחת את הסשן השמור פעם אחת', (
    tester,
  ) async {
    final session = WindowTabsSession(slot: () => 1);
    await tester.runAsync(
      () => TabsRepository(window: session).saveTabs([
        for (var i = 0; i < 15; i++)
          ToolTab(toolId: 'builtin.calendar', title: 'כרטיסיה $i'),
      ], 7),
    );
    sessions.openedReads = 0;

    final context = await pumpWindow(tester, session);
    final navigation = context.read<NavigationBloc>();
    final tabs = context.read<TabsBloc>();
    await tester.pump();

    expect(tabs.state.tabs, hasLength(15));
    expect(tabs.state.currentTabIndex, 7);
    expect(navigation.state.currentScreen, Screen.reading);
    expect(sessions.openedReads, 1);

    await tester.pumpWidget(const SizedBox.shrink());
    // שמירת הכרטיסיות בסגירה ממתינה לכתיבה עם רשת ביטחון של 5 שניות.
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('בלי כרטיסיות שמורות החלון עולה למסך הספרייה', (tester) async {
    final session = WindowTabsSession(slot: () => 2);

    final context = await pumpWindow(tester, session);
    final navigation = context.read<NavigationBloc>();
    final tabs = context.read<TabsBloc>();
    await tester.pump();

    expect(tabs.state.tabs, isEmpty);
    expect(navigation.state.currentScreen, Screen.library);

    await tester.pumpWidget(const SizedBox.shrink());
    // שמירת הכרטיסיות בסגירה ממתינה לכתיבה עם רשת ביטחון של 5 שניות.
    await tester.pump(const Duration(seconds: 6));
  });
}
