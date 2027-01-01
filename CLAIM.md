claim: fix-speed48 by worker 00-B (started 2027-01-01T01:14Z)
instructions: WORKER.md + FIX.md + notes/jan01.md section speed46/47/48 + notes/round29.md perf29 rules
wip: wip/fix-speed48 (not yet)
done so far:
- tools on wip/fix-speed48 @ d3b5b70f4 (measure48/)
- profile build of dev 23f98fdfd + probes: /root/wdev (local)
- line-table scan (library_index_job.dart _lineTable) = ~750 ms per run on v44 and v45 (sqlite3, one core); runs twice after a replacement (prepareLibraryIndex at open + LibraryIndexJob._needsOf). v44->v45: 835/8321 books new contentHash, 624 renumbered (1.86M lines) -> update job of minutes, so the second scan is <1%: not worth code.
- /root/probe/root/home.base: v44 + full index built by the app (16 min, 8372 books), 15-tab session, closed normally (local only; recreate: run the app with v44 until payload db == fingerprint)
next: probes for buildBookOrder/invalidateBookOrder/readLibraryVersion/buildLibraryCatalog/prepareLibraryIndex; runs N (v44 same file), R (v45 replaced), T (v44 copy with new mtime), 5 each, one core
heartbeat: manual
heartbeat: 2027-01-01T01:31:03Z
heartbeat: 2027-01-01T01:47:07Z
