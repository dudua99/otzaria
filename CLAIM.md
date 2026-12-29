claim: 2026-12-29T05:37:53Z
worker: 00-D (routine)
what: implement re8073c per notes/new29b.md + FIX.md
instructions: FIX.md + notes/new29b.md

progress 2026-12-29T05:39:36Z:
wip: wip/fix-re8073c 02c07c49d (old PR #8073 head 6cfdccf67 replayed cleanly on upstream/dev 26d891e0d)
instructions: FIX.md + notes/new29b.md (re8073c) + notes/in/rev8073.md (all Y-PLONI reviews) + notes/re8073.md + prbody/re8073b-fix
plan: persisted closure log (user-state list, seq per disable/remove/enable entry, written at the DB commit point);
  every window consumes entries > its consumed seq (close live tabs, no closed-history); workspace records carry a watermark seq,
  WorkspaceRepository applies entries > watermark on load (in memory) and inside every mutate (frozen snapshots carry their capture seq);
  backup restore resets watermarks to the current max (not an event); warning counts all windows + all saved workspaces and warns when they cannot be read.
next: flutter SDK setup, then port the 4+4+4 review scenarios to failing tests

heartbeat 2026-12-29T05:52:42Z: wip: wip/fix-re8073c 7aa956a9b
done so far: PluginTabClosures log (lib/plugins/services/plugin_tab_closures.dart), Workspace.pluginClosureSeq, WorkspaceRepository prune on load/mutate,
  TabsBloc.pluginClosureSeq, PluginTabClosureWatcher (open_tool_tab.dart) replaces static closedByUser, WorkspaceBloc stamps snapshot seq at add(),
  warning reads repo + unsaved-changes + unreadable workspaces. test/tools/plugin_tabs_close_history_workspaces_test.dart ported: 12/12 pass.
next: port plugin_tabs_partial_list_test, plugin_disable_other_window_test, backup_service_test, close_plugin_pane_in_split_test; then new scenario tests (25.12 1-4 + frozen snapshot)

heartbeat 2026-12-29T05:59:40Z: wip: wip/fix-re8073c 33625660c
done so far: implementation complete; flutter analyze clean; new tests test/workspaces/plugin_tab_closures_workspace_test.dart (8, real sqlite, mutation-checked),
  25.12 #1/#2 warning tests (plugin_tabs_warning_other_window_test.dart), 25.12 #3/#4 (plugin_disable_other_window_test.dart); all ported old tests pass.
running: related suite on branch + base: flutter test -j 2 test/plugins test/tools test/tabs test/workspaces test/navigation test/settings/services/backup_service_test.dart (logs /tmp/suite_*.log, not persisted)
next: compare counts branch vs base, ui_lint, merge-tree vs dev, BODY/VERDICT (shots: dialog text unchanged except new lines -> decide)
heartbeat: 2026-12-29T06:15:03Z (loop, suites running)

done: prbody/re8073c-fix 1023659 (branch fix/close-disabled-plugin-tabs-7883-v3 @ 045df2724, READY, needs independent QA)
