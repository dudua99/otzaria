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
