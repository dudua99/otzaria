claim: fix-speed48 by worker 00-B (started 2027-01-01T01:14Z)
instructions: WORKER.md + FIX.md + notes/jan01.md section speed46/47/48 + notes/round29.md perf29 rules
wip: wip/fix-speed48 (not yet)
done so far:
- tools on wip/fix-speed48 @ d3b5b70f4 (measure48/)
- profile build of dev 23f98fdfd + probes: /root/wdev (local)
- line-table scan (library_index_job.dart _lineTable) = ~750 ms per run on v44 and v45 (sqlite3, one core); runs twice after a replacement (prepareLibraryIndex at open + LibraryIndexJob._needsOf). v44->v45: 835/8321 books new contentHash, 624 renumbered (1.86M lines) -> update job of minutes, so the second scan is <1%: not worth code.
- /root/probe/root/home.base: v44 + full index built by the app (16 min, 8372 books), 15-tab session, closed normally (local only; recreate: run the app with v44 until payload db == fingerprint)
- FINDING every start: IndexingRepository.buildBookOrder runs twice (SeforimBackend._appOrder at open, then main_window_screen.dart:3216 invalidateBookOrder() + SyncBookOrder while the first is still running) — 2.7-3.9 s wall on one core — measured: UI CPU per build only ~10 ms and ~1-2 ms (wall = waiting on shared cache warm-ups): NOT worth a change
- trial R/T runs were invalid (library path stored in prefs points to home.base); run48.sh now runs in home.base restored from home.snap
- R (v45 replaced) valid now: reveal unchanged; prepareLibraryIndex 1953 ms (N ~145) on a worker; LibraryIndexJob starts at 9.5 s, 619 books pending after 100 s
- series s1 done (summary in wip measure48/summary48.txt, a46722d6e). Decision: report only, no code. Drafts of TABLE/VERDICT in progress.
- long R run (long48.sh) measuring full update duration
next (old): probes for buildBookOrder/invalidateBookOrder/readLibraryVersion/buildLibraryCatalog/prepareLibraryIndex; runs N (v44 same file), R (v45 replaced), T (v44 copy with new mtime), 5 each, one core
heartbeat: manual
heartbeat: 2027-01-01T01:31:03Z
heartbeat: 2027-01-01T01:47:07Z
heartbeat: 2027-01-01T02:00:20Z (series s1 running: run48.sh N/R/T x3, ~16 min)
heartbeat: 2027-01-01T02:08:51Z
heartbeat: 2027-01-01T02:23:16Z

done: prbody/speed48-fix 0662f3e90 (NOT READY / SCOUT DONE, no code change; data wip/fix-speed48 @ f8a121826)
