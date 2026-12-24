claim: fix-7883u
time: 2026-12-24T01:53:50Z
worker: 99-U9
instructions: WORKER.md + FIX.md + notes/7883u.md
next: read notes/7883u.md, reproduce
progress 2026-12-24T02:20Z: branch fix/close-disabled-plugin-tabs-7883 @ ce1425b0a checked out, flutter 3.50.1 at /opt/flutter, pub get ok.
plan: static stream PluginRegistryRepository.closedByUser (pluginId + source repo) emitted by bloc after write success (disable, safe-mode disable, uninstall, detach); MainWindowScreen subscribes -> TabsBloc PrunePluginTabs({id}) (ids to close) + only source window -> WorkspaceBloc PrunePluginTabsFromWorkspaces({id}) (pre-read, no write if absent); warning async, counts all saved workspaces incl. active, loads from repo if not loaded; groupChanges + savePlugin/saveEnabledChoice back to dev; remove keptPluginIdsForState/_keptPluginIds/pluginsRemoved.
next: write failing tests (a-f) then implement; wip/fix-7883u
progress 2026-12-24T02:57:26Z: implementation done on local branch (wip/fix-7883u has lib part c1d7b5e3e). closedByUser stream + closeTabsOfPluginClosedByUser(closed, tabs:, plugins:, workspaces:) in open_tool_tab.dart; tests updated: 8 related files 100/100 pass; new tests a,b,c,d,e,f added.
next: verify new tests fail on ce1425b0a, make 2 commits (tests, fix) on fix/close-disabled-plugin-tabs-7883 (fast-forward), run wider suites, push, prbody/7883u-fix
progress 2026-12-24T03:01:41Z: pushed fix/close-disabled-plugin-tabs-7883 @ 862517bac (tests 382714566 + fix). analyze clean, ui_lint ok, format ok. Running suites: flutter test -j 2 test/plugins test/tools test/tabs test/workspaces test/navigation test/settings/services/backup_service_test.dart on branch and on base ce1425b0a.
next: compare counts, write prbody/7883u-fix
heartbeat 2026-12-24T03:25:17Z: branch @ 41d8237ee (static reportClosedByUser: fake repos in plugin_system_bloc_* tests broke with the instance method). Suite on branch running: flutter test -j 2 --timeout 120s test/plugins test/tools test/tabs test/workspaces test/navigation test/settings/services/backup_service_test.dart; then same on base ce1425b0a. BODY draft ready. next: counts -> prbody/7883u-fix
done: prbody/7883u-fix 254e7f041 (READY; branch fix/close-disabled-plugin-tabs-7883 @ 41d8237ee) 2026-12-24T03:51:16Z
