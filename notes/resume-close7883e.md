claim: close7883e at 2026-12-30T21:23:33Z by worker 99-U8
instructions: FIX.md + notes/pal30.md section close7883e
heartbeat: 2026-12-30T21:26:03Z
wip: wip/fix-close7883e 561a5b679
instructions: FIX.md + notes/pal30.md section close7883e + NOTES-close7883e.md on the wip branch
done so far:
- v3 32641b219 rebased cleanly on upstream/dev cb8b467c9 (2 commits)
- commit-point table + interleavings + 2 new paths (closed-window sessions, tab in flight during drag) in NOTES-close7883e.md
- verified: all windows share one isolate (InProcessTabDrops); backup restores plugins by row, so a journal table in plugin_system.db survives restore
next: write the failing tests listed in NOTES (fix 2 first: journal table in the same transaction), then fixes 1, 3, 4, 5
resumed: still working (clock showed 1h20m, not the time limit)
heartbeat: 2026-12-30T21:33:38Z
wip: wip/fix-close7883e ecc60b2b1
done so far (added): fix 2 DB layer 1400820c1 (journal table, same transaction; 8/8 tests); bloc + PluginTabClosures read the DB table (WIP ecc60b2b1), tests adapted, analyze clean
next: run closure-related tests (test/plugins test/tools/plugin_tabs_* test/workspaces test/settings/services/backup_service_test.dart), then fixes 3, 1, 4, 5 per NOTES-close7883e.md
interrupted: usage limit of the account at 21:39Z 30.12 (reset 21:40Z). Continue from next:
