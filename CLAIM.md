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
