claim: fix-load-library
time: 2026-12-27T06:02:14Z
worker: 00-A (routine)
will do: load-library perf unit per notes/load27.md + notes/round24.md + notes/btn.md
instructions: WORKER.md + notes/load27.md (load-library)
wip: wip/fix-load-library (not yet)
done so far:
- claimed
- env ready: flutter 3.50.1, probe env, library v44+index in ~/.cache/otzaria-real-library
- probe run1 (sql log): preview loads links 15k+4.6k rows ~310ms (NEEDED: inline links/anchors drawn in preview); find-ref open cold AltTocFlatIndexBuild 970ms/490k rows (palmoni5 warm-up a6b00fc2f); history open 40 stmts 1ms
- run2: idle on library = only SessionContextSnapshot 3s; book open/preview = 2x isDirectoryWritable write probe (fsync) via BookDatabaseResolver user-books candidate, ~0.5ms each on Linux; search grid eager 100 cards: max build 363-426ms normal (library_browser.dart:2036, file deleted by draft #8306 -> next)
next: count-builds run3, then write LOADS.tsv + prbody (likely SCOUT DONE)
heartbeat: 2026-12-27T06:07:06Z
heartbeat: 2026-12-27T06:24:12Z (loop)
heartbeat: 2026-12-27T06:25:17Z
heartbeat: 2026-12-27T06:38:47Z
heartbeat: 2026-12-27T06:39:15Z (loop)
done: prbody/load-library-fix eb59b0e (SCOUT DONE) 2026-12-27T06:44:23Z
