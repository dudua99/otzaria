claim: fix-7877z
started: 2026-12-22T17:56:34Z
worker: 99-U1
instructions: FIX.md + notes/DIG22.md + notes/in/7877.md
next: read notes, reproduce
done so far: read notes/in/7877.md + prbody/7877-fix (earlier: RSS during indexing measured, NEEDS REPORT; reporter emailed 21.12 no answer yet). Code read: resume triggers (my_update_widget onResume update check, SqliteMemoryPressureObserver, TalmudDafAvailability.refreshIfChanged) - nothing that blocks title search found.
next: 3 NEW repro attempts with v44 + DataRepository.searchBooks probe: (1) SIGSTOP/SIGCONT the process (sleep sim) then search, (2) + drop_caches cold file cache, (3) title search latency WHILE runIndexing runs on 2 CPUs.
heartbeat: 2026-12-22T17:59:48Z
findings: reporter build 0.9.98+99803 = tag 0.9.98.3 (lib/main.dart _latestReleasedBuildNumber); it has NO title-search stall diagnostics (book_title_search_diagnostics.dart added b4df750a1 19.11, not in the tag) -> the earlier NEEDS REPORT ('Library title search stall' in errors.txt) cannot be answered from report e3b5a7f2.
attempt1 (v44, 2 CPU, SIGSTOP 5 min then SIGCONT): first title searches after wake 45/43/23/15/16 ms (before 11-19 ms) - no stall.
probe: test/probe/probe_7877_wake_test.dart (local, will be on wip/fix-7877z)
heartbeat: 2026-12-22T18:17:51Z
attempt2 (SIGSTOP 5 min + drop_caches): after-wake searches 11-17 ms - no stall.
attempt3 (whole process swapped out via memory cgroup: RSS 28MB, anon 40kB, swap 337MB; then CONT): first search 348 ms, then 41/154/27/25 ms. Now running: title search every 5 s during full runIndexing, 2 CPUs, 4G cgroup (~15 min). Re-run: ~/run2.sh + ~/drive2.sh (in wip).
heartbeat: 2026-12-22T18:24:01Z
done: prbody/7877z-fix 3252717 (wip/fix-7877z bbb0f6b)
at: 2026-12-22T18:31:11Z
