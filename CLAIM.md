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
