claim: fix-re8230
time: 2026-12-26T20:50:37Z
worker: 00-W5
instructions: FIX.md + notes/re8230.md
wip: wip/re8230 8a6acf494 (old PR #8230 commits cherry-picked cleanly on upstream/dev 29ee380c6)
done so far:
- flutter 3.50.1 at ~/sdk/flutter, pub get ok
- analysis: downloader (otzaria_library_updater @4abff00) downloads parts SEQUENTIALLY via downloadToFile; Range download keeps extra copy of largest unassembled segment: PatchDownloader.segmentAssemblyOverhead(). Mirror exporter _ensureSpaceForPlan adds it per part and counts any part length as present.
- problem 1 fix plan: additionalDownloadSpace peak = remaining + max overhead of not-complete parts (and single file: + its overhead) via a PatchDownloader passed in
- problem 2 fix plan: a part whose length == part.size counts as present even without .resume (downloader _adoptSameContent adopts it; if corrupt it is deleted before redownload so net extra is 0)
next: failing tests in test/utils/file/download_space_test.dart + bloc/repository, then fix in lib/utils/file/download_space.dart
heartbeat: 2026-12-26T20:57:42Z
- wip/re8230 18775936f: test commit 0950c53e1 (fails 5/13 on old logic: 1GiB vs +256MiB etc.), fix commit 18775936f; download_space_test 13/13
- env: apt libgtk-3-dev needed for flutter test native build
next: twins search, related suites branch vs base (test/empty_library test/library_update test/utils), merge-tree vs open PRs, ui_lint, BODY/VERDICT
running: bash /tmp/runs/run.sh — flutter test -j 1 test/utils/file test/empty_library test/library_update on branch, then on base worktree ../base (upstream/dev 29ee380c6). 2026-12-26T20:58:21Z
heartbeat: 2026-12-26T21:02:23Z — merge-tree vs 35 open PRs: no new conflicts; ui_lint no new; BODY draft in progress; suites still running
heartbeat: 2026-12-26T21:04:38Z — branch suites: +2469 ~46 -5 (5 root/readonly: import_bloc backup-cleanup, 4x library_update_repository readonly). base run going
done: prbody/re8230-fix cb32eb1 (branch perf/unpack-from-parts-size-unpack-v3 @ 18775936f) 2026-12-26T21:14:14Z
