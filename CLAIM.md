claim: fix-load-links
started: 2026-12-27T05:38Z by worker 00-D
heartbeat: 2026-12-27T05:58:47Z
instructions: notes/load27.md (section load-links) + notes/round24.md + notes/btn.md + FIX.md
wip: wip/fix-load-links 19279a4b7 (= perf/links-incoming-type-first-load-links)
done so far:
- env: flutter 3.50.1 /opt/fl, library v44 via perf/action-probe-btn tool/perf_probe/fetch_real_library.sh; needs apt libgtk-3-dev zstd sqlite3
- probe (loadBookLinksRowsInRangeForTesting, official, targets=null, warm, 4-core cloud): Genesis 2-62 -> 16,943 rows 245 ms (inverse 2,588 rows 78 ms); 0-215 -> 34,034 rows 450 ms (inverse 4,818 rows 133 ms)
- incoming links to Genesis 0-215 from other books: LINKER 26,705 (never returned: LINKER not in inverseQueryTypes), OTHER 4,362, REFERENCE 200, QUOTATION 54, RELATED 8 -> the 85% LINKER are scanned + joined then dropped by ct.name filter; 0 anchored
- the 2-62 window is NOT from TextBookBloc._calculateLinksWindow (start would clamp to 0): other caller
- the 2-62 read = TextBookBloc._anchorLinesNear (firstLine..+60, anchorLinesOnly) -> _loadAnchoredSourceLines; the first text waits for it. Its inverse arm walks all 31k incoming rows (LINKER too) + EXISTS link_anchor: 98 ms warm / 410 ms cold in-worker; type-first (connection_type CROSS JOIN win CROSS JOIN link on idx_link_type_target_line): 28 / 105 ms
- same type-first window in _loadInverseSourceRows official: inverse 125->70 ms warm, 300->165 cold (Genesis 0-215, 3 commentators)
next: equality probe 300 cases base vs new, then commit test+fix on perf/links-inverse-type-first-load-links
old next: find the caller of 2-62 + the duplicate 0-215 (instrument _loadOnReadWorker 'linksRange' with stack in real app / widget test), then measure dropping LINKER rows early (filter by connectionTypeId in window arm via idx_link_type_target_line)

done: prbody/load-links-fix 0d9a82a (READY, perf/links-incoming-type-first-load-links @ 19279a4b7) 2026-12-27T06:10:50Z
