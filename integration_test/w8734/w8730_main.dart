// זמני (win8734, לא ל-PR): #8730 מעבר שולחן, באפליקציה האמיתית ב-Windows.
// בשולחן ב הטאב הפעיל הוא חיפוש; אחרי מעבר א->ב, באיזה שם שולחן הוא נרשם?
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/core/windowing/app_window_id.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';

import 'common.dart';

const _srcText = 'מקורבדיקה';
const _dstText = 'יעדבדיקה';

void main() => runGuarded(() async {
  await startApp();
  final win = AppWindowKeys.registered.firstWhere(
    (w) => w.id == AppWindowId.primary,
  );
  BuildContext c() => win.navigator.currentContext!;
  await prepare(c());
  final tabs = c().read<TabsBloc>();
  final ws = c().read<WorkspaceBloc>();
  final history = c().read<HistoryBloc>();
  await waitUntil(() => !ws.state.isLoading);
  tabs.add(CloseAllTabs());
  await wait(const Duration(seconds: 2));

  tabs.add(
    AddTab(
      SearchingTab('חיפוש', _srcText, autoRunInitialSearch: false),
    ),
  );
  await wait(const Duration(seconds: 3));
  final a = ws.state.activeWorkspace!;
  ws.add(
    AddWorkspace(
      name: 'שולחן ב',
      tabs: [SearchingTab('חיפוש', _dstText, autoRunInitialSearch: false)],
      currentTabIndex: 0,
    ),
  );
  await waitUntil(() => ws.state.workspaces.any((w) => w.name == 'שולחן ב'));
  final b = ws.state.workspaces.firstWhere((w) => w.name == 'שולחן ב');
  note(
    'A=${a.name}/${a.id} B=${b.name}/${b.id} tabs=${tabs.state.tabs.map((t) => t.title).toList()}',
  );
  history.add(FlushHistory());
  await wait(const Duration(seconds: 3));
  // כל שינוי של רשומות הבדיקה, ברגע שהוא נפלט (שכתוב מאוחר מסתיר את הרגע).
  final seen = <String, String>{};
  history.stream.listen((st) {
    for (final e in st.history) {
      if (e.book.title != _dstText && e.book.title != _srcText) continue;
      final label = e.workspaceId == a.id
          ? 'A'
          : e.workspaceId == b.id
          ? 'B'
          : '${e.workspaceId}';
      final v = '${e.workspaceName}/$label';
      if (seen[e.book.title] != v) {
        seen[e.book.title] = v;
        note(
          'LIVE "${e.book.title}" -> workspaceName=${e.workspaceName} id=$label active=${ws.state.activeWorkspace?.name}',
        );
      }
    }
  });

  void doSwitch(String from, String to) => ws.add(
    SwitchToWorkspace(
      sourceWorkspaceId: from,
      targetWorkspaceId: to,
      readCurrentTabs: () => (
        tabs: tabs.state.tabs,
        activeTabIndex: tabs.state.currentTabIndex,
        activePane: tabs.state.activePaneSide,
      ),
    ),
  );

  // כמו תפריט השולחנות: FlushHistory כשהוא נפתח, ואז המעבר.
  history.add(FlushHistory());
  await wait(const Duration(seconds: 1));
  doSwitch(a.id, b.id);
  await waitUntil(() => ws.state.activeWorkspaceId == b.id);
  await wait(const Duration(seconds: 4));
  history.add(FlushHistory());
  await wait(const Duration(seconds: 3));
  note(
    'after A->B active=${ws.state.activeWorkspace?.name} current tab=${tabs.state.currentTab?.title}',
  );
  await shot('${phase}_8730_after_switch');

  void report(String label) {
    for (final e in history.state.history) {
      if (e.book.title == _dstText || e.book.title == _srcText) {
        note(
          '$label HISTORY "${e.book.title}" workspaceName=${e.workspaceName} workspaceId=${e.workspaceId == a.id
              ? 'A'
              : e.workspaceId == b.id
              ? 'B'
              : e.workspaceId}',
        );
      }
    }
    final wrong = history.state.history.where(
      (e) => e.book.title == _dstText && e.workspaceId == a.id,
    );
    note('$label RESULT dstCapturedUnderA=${wrong.length}');
  }

  report('1');
  // אחרי מעבר טאב בשולחן החדש: הלכידה צריכה להיות בשם ב.
  tabs.add(
    AddTab(SearchingTab('חיפוש', 'שנייהבדיקה', autoRunInitialSearch: false)),
  );
  await wait(const Duration(seconds: 2));
  tabs.add(const SetCurrentTab(0));
  await wait(const Duration(seconds: 3));
  history.add(FlushHistory());
  await wait(const Duration(seconds: 3));
  report('2 after a tab switch in B');
  // וחזרה B->A ומיד A->B
  doSwitch(b.id, a.id);
  await waitUntil(() => ws.state.activeWorkspaceId == a.id);
  doSwitch(a.id, b.id);
  await waitUntil(() => ws.state.activeWorkspaceId == b.id);
  await wait(const Duration(seconds: 4));
  history.add(FlushHistory());
  await wait(const Duration(seconds: 3));
  report('3 after B->A->B');
  finish('ok');
});
