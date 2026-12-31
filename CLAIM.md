claim: 2026-12-31T15:23:32Z worker 00-B
what: speed32c perf (indexing) per notes/dec31.md speed31+speed32, notes/round29.md perf29 rules
instructions: FIX.md + notes/round29.md + notes/dec31.md speed32
wip: wip/fix-speed32c (not yet)
done so far:
- claimed
next: setup flutter, read perf29 rules, LOADS.tsv/NEXT.md, find indexing code
heartbeat: 2026-12-31T15:28:38Z
wip: wip/fix-speed32c (not yet)
done so far:
- flutter 3.50.1 + pub get ok; library v44 downloading (fetch_real_library.sh from perf/action-probe-btn)
- app side of library build: lib/search/seforim/library_index_job.dart (job isolate), seforim_backend.dart _runJob/_syncNow per booksWritten (every 200k lines), indexing_repository._readIndexedBooks
next: harness measuring a partial library build: per-commit main-isolate work (_syncNow, openLibraryIndexNeeds isolate, getIndexedFilePaths) vs engine time

takeover: 2026-12-31T17:02:29Z from 6b262bc by worker 00-A (stale, last commit 15:28Z)
next: read notes, set up env, continue from 00-B next step
progress 2026-12-31T17:11:04Z (00-A):
instructions: FIX.md + notes/round29.md perf29 + notes/round24.md + notes/dec31.md speed31/speed32
done so far: flutter 3.50.1 in /root/flutter; setup_linux_probe_env from perf/action-probe-btn ok; library_index_job_test passes (engine native ok); v44 downloading via fetch_real_library.sh
next: harness test (uncommitted) running LibraryIndexJob.runHere on real v44 for N books with timers: bookLines read, beforeBook, engine; + main-isolate cost per commit (_syncNow/openLibraryIndexNeeds, getIndexedFilePaths)
progress 2026-12-31T17:19:01Z: harness test/zzprobe/index_probe_test.dart (local, will be pushed to wip/fix-speed32c). Full v44 (8372 books, 8.07M lines): read 64.6 s = sql 21.2 + app zstd 12.8 + rest (utf8/objects, engine pkg); layout total 82.5 s. Build job running now.
next: build total + progress event rate; decide candidates (progress events per book -> UI; zstd copies)
progress 2026-12-31T17:39:54Z: branch perf/indexing-3112 @ 3de7069c6 (also wip/fix-speed32c): 8924cbeab count test (LibraryIndexJob.progressInterval=1h -> 2 progress msgs; dev: 6 / does not compile), 3de7069c6 throttle progress to first/last/<=1 per 100ms, flush held on pause. Full build probe (runHere, dev code): 463 s, 8372 progress events, median 20/s, max 503/s, 1176 if 1/100ms. Rejected: codec output copy (view+utf8 slower: 967 vs 935 ms/222k frames). Tests seforim+indexing: branch +722 ~1 -2, dev +721 ~1 -2 (same 2 failures).
running: real isolate job full v44 dev vs branch (/root/work/job_*.log) -> counts
next: analyze/format/ui_lint, merge-tree, prbody with TABLE.tsv
progress 2026-12-31T17:52:47Z: real isolate job full v44: dev 8372 progress msgs, branch 1298, build 544 vs 546 s. Final clean branch perf/indexing-3112-b @ ca3764bd4 (perf/indexing-3112 has an analyze warning in commit 2 -> not to use). measure32c/ on wip/fix-speed32c @ 1fae60814.
running: 2 more branch runs + one-core (taskset) run -> /root/work/job_branch{2,3,_weak}.log
next: prbody/speed32c-fix (BODY, VERDICT, TABLE.tsv)

done: prbody/speed32c-fix 4689ba54d (branch perf/indexing-3112-b @ ca3764bd4) 2026-12-31T18:03:47Z
