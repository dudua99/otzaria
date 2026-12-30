claim: fix-re8446
start: 2026-12-30T14:55:19Z worker 99-U9
instructions: FIX.md + notes/pal30.md section re8446
plan: rebase fix/close-disabled-plugin-tabs-7883-v3 @ c615c61a5 on upstream/dev into -v4; route #8157 bulk removal through the journal+tab close.

progress 2026-12-30T15:23:31Z:
wip: wip/fix-re8446 f11926ee4
done so far:
- rebased v3 onto upstream/dev 283ae3762 (4 commits) + 1 adaptation commit: journal recorded in _uninstall (finally, after onRemoved) and _detachDevelopment, so UninstallPluginsRequested (bulk/unused removal of #8157) closes tabs; showDeletePluginsDialog carries the open-tabs note; watcher no longer adds LoadPlugins (dev inventoryChanges does it; fixed QA 7883w read count 3->expected).
- flutter analyze clean. Needs: apt-get install libgtk-3-dev for flutter test.
next: run test/plugins test/tools test/workspaces test/settings/panels test/settings/services branch vs dev; add bulk-removal test (journal + warning), verify fails without the record call; BODY/VERDICT.

progress 2026-12-30T15:37:56Z:
wip: wip/fix-re8446b aa523dd6b (wip/fix-re8446 abandoned after a local reset)
done so far: branch = 4 rebased commits + tests commit + adaptation commit; analyze/format/ui_lint clean; bulk-removal test fails without the journal write (3 failures), passes with it.
running: test/plugins test/tools test/workspaces test/settings/panels test/settings/services on branch and on dev (/tmp/claude-0/s/run.sh), ~40 min.
next: counts -> BODY.md/VERDICT.md, merge-tree vs open PRs, push branch fix/close-disabled-plugin-tabs-7883-v4, prbody/re8446-fix.
heartbeat: 2026-12-30T15:52:59Z (loop)
heartbeat: 2026-12-30T16:08:02Z (loop)
heartbeat: 2026-12-30T16:23:05Z (loop)
heartbeat: 2026-12-30T16:38:08Z (loop)
done: prbody/re8446-fix bb20a5bca (branch fix/close-disabled-plugin-tabs-7883-v4 @ ab539bdaf) 2026-12-30T16:45:56Z
