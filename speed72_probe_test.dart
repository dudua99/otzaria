// Local-only measurement for speed72 (never committed to a PR branch).
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/plugins/adapters/plugin_calendar_adapter.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/workspace.dart';
import 'package:otzaria/workspaces/workspace_repository.dart';

import '../helpers/memory_settings_cache.dart';

class _TimedRepo extends WorkspaceRepository {
  _TimedRepo({super.store, super.sessions, super.slot});
  int mutateUs = 0;
  int applyCalls = 0;
  @override
  Future<List<Workspace>> mutateWorkspaces(
    List<Workspace> Function(List<Workspace> current) apply,
  ) async {
    final sw = Stopwatch()..start();
    final r = await super.mutateWorkspaces(apply);
    mutateUs += sw.elapsedMicroseconds;
    applyCalls++;
    return r;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (w, t) in [(3, 20), (31, 20), (3, 60), (10, 60)]) {
    test('switch W=$w T=$t', () async {
      await Settings.init(cacheProvider: MemorySettingsCache());
      final dir = Directory.systemTemp.createTempSync('s72_');
      final db = UserStateDatabase.openAt('${dir.path}/state.db');
      UserStateDatabase.debugWriteInline = true;
      final store = UserStateListStore(database: db);
      final repo = _TimedRepo(
        store: store,
        sessions: WindowSessionStore(database: db),
        slot: () => 1,
      );
      List<OpenedTab> makeTabs(int seed) => [
        for (var i = 0; i < t; i++)
          TextBookTab(
            book: TextBook(title: 'ספר $seed-$i'),
            index: i * 7,
            commentators: const ['רש"י', 'תוספות'],
          ),
      ];
      final ws = [
        for (var i = 0; i < w; i++) Workspace(name: 'W$i', tabs: makeTabs(i)),
      ];
      await repo.replaceWorkspaces(ws, ws.first.id);
      var open = makeTabs(0);
      var cloneUs = 0;
      final bloc = WorkspaceBloc(
        repository: repo,
        onWorkspaceTabsChanged: (tabs, _, _) async => open = tabs,
      )..add(LoadWorkspaces());
      await bloc.stream.firstWhere((s) => !s.isLoading);

      // clone cost alone
      final sw0 = Stopwatch()..start();
      for (var r = 0; r < 5; r++) {
        open.map(OpenedTab.from).toList();
      }
      cloneUs = sw0.elapsedMicroseconds ~/ 5;

      final totals = <int>[];
      for (var r = 0; r < 12; r++) {
        final target = ws[(r + 1) % 2].id;
        repo.mutateUs = 0;
        final sw = Stopwatch()..start();
        final done = bloc.stream.firstWhere(
          (s) => s.activeWorkspaceId == target && !s.isChangingTabs,
        );
        bloc.add(
          SwitchToWorkspace(
            sourceWorkspaceId: bloc.state.activeWorkspaceId,
            targetWorkspaceId: target,
            readCurrentTabs: () =>
                (tabs: open, activeTabIndex: 0, activePane: null),
          ),
        );
        await done;
        if (r >= 2) totals.add(sw.elapsedMicroseconds);
        // ignore: avoid_print
        if (r >= 2) print('S72 W=$w T=$t run=$r total=${sw.elapsedMicroseconds}us mutate=${repo.mutateUs}us');
      }
      totals.sort();
      // ignore: avoid_print
      print('S72 SUMMARY W=$w T=$t median_total=${totals[totals.length ~/ 2]}us clone${t}tabs=${cloneUs}us');
      await bloc.close();
      store.dispose();
      db.close();
      UserStateDatabase.debugWriteInline = false;
      dir.deleteSync(recursive: true);
    });
  }

  for (final n in [0, 50, 500]) {
    test('calendar plugin load n=$n', () async {
      final records = [
        for (var i = 0; i < n; i++)
          {
            'plugin_id': 'p',
            'type': 'calendar.event',
            'scope': i.isEven ? 'global' : 'workspace:x',
            'key': 'k$i',
            'payload_json': jsonEncode({
              'title': 'אירוע $i',
              'startsAt': DateTime(2027, 1, 1 + i % 300).toIso8601String(),
              'source': 'src',
            }),
          },
      ];
      final adapter = PluginCalendarAdapter(
        recordsLoader: (_) async => records,
      );
      final runs = <int>[];
      for (var r = 0; r < 8; r++) {
        final sw = Stopwatch()..start();
        await adapter.loadAndMergePluginEvents(const [], currentWorkspaceId: 'x');
        if (r >= 2) runs.add(sw.elapsedMicroseconds);
      }
      runs.sort();
      // ignore: avoid_print
      print('S72 CAL n=$n median=${runs[runs.length ~/ 2]}us');
    });
  }
}
