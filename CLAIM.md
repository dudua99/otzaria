claim: fix-btn-comm2
worker: 99-U1
started: 2026-12-24T12:43:39Z
what: btn-comm2 perf (notes/btn-comm2.md) — page shape double load, commentators tab chapter reload
instructions: WORKER.md + FIX.md + notes/round24.md + notes/btn.md + notes/btn-comm2.md
wip: wip/fix-btn-comm2 (not yet)
done so far: -
next: read notes, prbody/btn-comm-fix, set up harness

heartbeat: 2026-12-24T12:49:06Z
done so far: worktree /home/user/wt on upstream/dev cd5783445 (branch perf/page-shape-double-load-btn-comm2), Flutter 3.50.1, probe env setup + v44 download running.
finding E: _switchCommentator/_hideColumn/showHiddenColumns refresh links, then save → PageShapeSettingsManager.configurationChanges echo → _loadConfiguration(onlyIfChanged) compares to _lastConfiguration (stale, from the first load) → full reload: setState, second RefreshLinksForCurrentWindow, _discoverSuperCommentators again.
count test: test/text_book/view/page_shape/page_shape_column_change_single_refresh_test.dart (on wip once green/red verified)
next: verify test fails on dev (2 refreshes), fix = skip the reload when the resolved config equals what is shown; measure real cost of one RefreshLinksForCurrentWindow on v44.

heartbeat: 2026-12-24T12:53:59Z
wip: wip/fix-btn-comm2 1cbb9573f (test 59f5d7b6b red on dev: 3 refreshes vs 2; fix 1cbb9573f green)
done so far: E part 1 (echo reload after a column change) fixed + count test. Library v44 at /root/.cache/otzaria-real-library, probe env ready.
running: probe before (dev lib) normal+weak, scenario integration_test/action_probe/page_shape_test.dart (in wip as probe/page_shape_test.dart soon), runs 5 warm 3 --count-builds
next: probe after; then E getBookLinkTargetsSummary twice per column; getBookToc per pane (L2941).
heartbeat: 2026-12-24T13:09:01Z (loop)

heartbeat: 2026-12-24T13:17:20Z
done so far: before numbers (dev) normal+weak in wip/fix-btn-comm2 btn-comm2/*.tsv (5 launches x 4 reps). Harness (test/zz_local, uncommitted; copy in wip btn-comm2/): getBookLinkTargetsSummary warm 21-61 ms per commentator (isolate), getBookToc warm 4-15 ms → below bar, candidates E2/E3 rejected (<20% of the action).
running: probe after (fix 1cbb9573f) normal+weak → /home/user/ap/after-*.tsv
next: compare, BODY/VERDICT; then F (commentators tab) if time.
heartbeat: 2026-12-24T13:24:04Z (loop)
heartbeat: 2026-12-24T13:39:07Z (loop)

heartbeat: 2026-12-24T13:42:34Z
done so far: E1 measured: before/after normal+weak (wip/fix-btn-comm2 btn-comm2/*.tsv). NO measurable gain (normal ui_cpu 1658→1769, cpu 6335→6990; weak ui_cpu 1454→1480; rebuilds 9438-9480 → 9429-10195). Count test 2→1 refresh holds; code on perf/page-shape-double-load-btn-comm2 e2f19b695 (not proposed as a win).
running: dump scenario on dev (D: built vs on-screen reader lines), log /home/user/logs/probe_dump_dev.log
next: write prbody/btn-comm2-fix (SCOUT DONE/PARTIAL) with tables.
heartbeat: 2026-12-24T13:54:09Z (loop)
heartbeat: 2026-12-24T14:09:11Z (loop)

done: prbody/btn-comm2-fix 8755a7047 (PARTIAL; branch perf/page-shape-double-load-btn-comm2 e2f19b695, not proposed as a win) 2026-12-24T14:20:18Z
