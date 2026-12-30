claim: close7883e (resume)
time: 2026-12-30T23:27:07Z
worker: 99-U7
instructions: FIX.md + notes/pal30.md section close7883e + notes/resume-close7883e.md + NOTES-close7883e.md on wip/fix-close7883e
wip: wip/fix-close7883e ecc60b2b1
next: run closure-related tests, then fixes 3, 1, 4, 5 per NOTES
heartbeat: 2026-12-30T23:28:00Z
wip: wip/fix-close7883e-r2 530950c7c (= wip/fix-close7883e ecc60b2b1 rebased cleanly on upstream/dev 87075345d; new name to avoid force push)
running: flutter test -j 1 test/plugins test/tools test/workspaces test/settings/services/backup_service_test.dart test/settings/panels/tools_management_panel_test.dart
heartbeat: 2026-12-30T23:31:50Z
wip: wip/fix-close7883e-r2 7bfec478f
done so far (99-U7):
- WIP rebased on upstream/dev 87075345d (clean), pushed as wip/fix-close7883e-r2 (old name kept, no force push)
- fix 3 done (7bfec478f): PluginTabClosures.readLatestSeqSync (sync read of plugin_tab_closure); WorkspaceRepository.replaceWorkspaces + new addRestoredWorkspaces stamp inside the write step; backup merge import uses it; stampRestored removed. Tests: 2 new in plugin_tab_closures_workspace_test (merge import paused write + disable -> tab kept; fails with v3 order).
- closure suite running (test/plugins test/tools test/workspaces backup_service_test tools_management_panel_test): log /tmp/cl.log
next: fix 1 (approval re-check in pluginTabsToClose / DisablePluginRequested carries approved map; prune skips tabs with unapproved unsaved edits), then 4 (closed windows), 5 (drag), per NOTES-close7883e.md
