claim: fix-7883s
time: 2026-12-23T23:02:07Z
worker: 99-U10
instructions: WORKER.md + FIX.md + notes/7883s.md
next: read notes, reproduce
progress 2026-12-23T23:35Z: read review rev8073 + code. Plan: (1) TabsBloc event PrunePluginTabs(keptPluginIds) - removes live tabs/panes + history entries of gone plugins, no history record; listener in main_window uses it. (2) repo signal _groupChanges also on savePlugin/saveEnabledChoice; bloc listens from construction and reloads plugins when signal comes from another window's repository; warning counts other windows' live tabs via InProcessTabDrops target. (3) WorkspaceBloc event prunes plugin tabs from all saved workspaces (from the same listener). (4) detach dev single + duplicate-old removal use shared warning helper.
next: install flutter /opt/flutter 3.50.1, write failing tests on 5e3b3bbf1 (merge upstream/dev first)
progress 2026-12-23T23:19:44Z: tests commit 8b1bbc25e (fail on base: 8), fix commit 0f20488c2 on wip/fix-7883s; 7 targeted files pass.
next: related suite (test/tools test/tabs test/workspaces test/plugins test/navigation test/core/windowing), then real app shots, then prbody
heartbeat: 2026-12-23T23:34:53Z (loop)
progress 0.000000Tprogress 2026-12-23T23:42:00Z: fix on wip/fix-7883s cb0bebf8f; full related suites running (branch /tmp/w7883 and base upstream/dev: flutter test -j 2 test/tools test/tabs test/workspaces test/plugins test/navigation test/core/windowing test/settings/panels). Linux app env ready. next: compare suites, real-app run before=c34388b53 after=head, write prbody/7883s-fix
heartbeat: 2026-12-23T23:49:55Z (loop)
heartbeat: 2026-12-24T00:04:57Z (loop)
