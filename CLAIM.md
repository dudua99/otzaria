claim: fix-btn-findref
time: 2026-12-24T09:39:21Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-findref) + prbody/btn-harness-fix
plan: ledgers (FILES.tsv/ACTIONS.tsv) of lib/find_ref, quick open, lib/history, lib/bookmarks; measure with action probe + Dart harness on v44
wip: wip/fix-btn-findref (not yet pushed)
heartbeat: 2026-12-24T09:40:06Z
done so far:
- worktree /root/w on upstream/dev b872addec, probe files from perf/action-probe-btn (uncommitted); setup/fetch library/flutter 3.50.1 running in background
- lead: HistoryView rebuilds the WHOLE list (ItemsListView + prepare over all history) once per resolved location (HistoryLocationResolver.notifyListeners in _resolve finally) -> N full rebuilds after opening history with N line-only rows
next: finish setup, count builds when opening history with 200 rows; ledgers FILES.tsv/ACTIONS.tsv
heartbeat: 2026-12-24T09:43:33Z first probe build+run running: bash /root/run1.sh (scenario integration_test/action_probe/findref_test.dart, 7 actions: find-ref open/typing/typing long/open result, history open 200 seeded rows, history typing, bookmarks open); scenario will be pushed to wip/fix-btn-findref
heartbeat: 2026-12-24T09:58:35Z (loop)
heartbeat: 2026-12-24T10:01:14Z
wip: wip/fix-btn-findref 2e713cd (scenario findref_test.dart, base-normal-1.tsv, hist-L0/L20.tsv, FILES.tsv draft)
done so far:
- normal baseline (1 launch, 3 warm): all 7 actions ui_block <= 33 ms warm except find-ref open result 75 ms (opening the book = btn-reader); rebuilds: find-ref open 3,923, typing 1,7xx, open result 19,902, history open 200 rows 9,859-11,845, history typing 2,625, bookmarks 1,148
- REJECTED lead: legacy 'title N' rows (HistoryLocationResolver) do not change history-open builds (L0 11,845 vs L20 11,761)
- subagent read of find-ref: catalog scan (_detectBooks/BookTitleIndex.searchBatch) runs on UI isolate (p24-findref already measured 8-45 ms per letter); per-row commentator setState rebuilds whole dialog (find_ref_dialog.dart:459-498, outside open PR hunks)
running: bash /root/run3.sh (weak profile, 7 actions)
next: weak numbers; count whole-dialog builds from commentator loads; then VERDICT (likely SCOUT DONE)
heartbeat: 2026-12-24T10:13:37Z (loop)
done: prbody/btn-findref-fix caa871b560 2026-12-24T10:14:30Z (SCOUT DONE; wip/fix-btn-findref)
heartbeat: 2026-12-24T10:28:39Z (loop)
heartbeat: 2026-12-24T10:43:41Z (loop)
