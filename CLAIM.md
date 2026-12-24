claim: fix-size-growth
worker: 99-U9
started: 2026-12-24T14:10:05Z
instructions: notes/size-growth.md + notes/size.md + notes/round24.md
plan: measure growth per weekly patch (v43 full -> patches), root cause in updater apply order, fix at source + compaction inside update
wip: wip/fix-size-growth (none yet)
next: download releases, read otzaria_library_updater apply code
heartbeat: 2026-12-24T14:25:17Z (loop)
progress 2026-12-24T14:27:02Z:
wip: wip/fix-size-growth 661e905
done so far:
- chain v40 fresh + 4 real patches (updater 97a89be PatchApplier, hash OK) = +407 MB vs fresh v44 (wip data/cmp-v44.txt)
- REINDEX of 27 indexes >8% empty: 42 s here, file does not shrink; VACUUM INTO swollen file: 14.5 s, result = fresh size
- updater: new LibraryDbCompactor (VACUUM INTO + fsync + rename, threshold 6% & 64MB, free-space check) written in /tmp (not pushed yet)
next: chain with compaction after each patch (tool/sg_chain_compact.dart), unit tests, push updater branch to fork? (no: patch file PATCH-otzaria_library_updater.diff in prbody)
progress 2026-12-24T14:39:23Z:
- chain WITH compaction (tool sg_chain_compact.dart): compacted after 42-43 4,848->4,424 MB in 10 s; 43-44 applied on top, full hash OK
- updater LibraryDbCompactor + 9 tests pass; full updater suite 1156 pass / 2 root-only fails (as on 97a89be)
- app call in _finishRun via accessGate.runExclusive; dart analyze clean; app tests test/library_update running (log /tmp only)
- patches in wip/fix-size-growth: PATCH-otzaria_library_updater.diff, PATCH-otzaria.diff
next: app test results, write prbody/size-growth-fix (VERDICT/BODY/QUESTION)
heartbeat: 2026-12-24T14:40:20Z (loop)
heartbeat: 2026-12-24T14:55:22Z (loop)
