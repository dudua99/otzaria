claim: fix-load-links
started: 2026-12-27T05:38Z by worker 00-D
heartbeat: 2026-12-27T05:46:06Z
instructions: notes/load27.md (section load-links) + notes/round24.md + notes/btn.md + FIX.md
wip: wip/fix-load-links (not yet)
done so far:
- env: flutter 3.50.1 /opt/fl, library v44 via perf/action-probe-btn tool/perf_probe/fetch_real_library.sh; needs apt libgtk-3-dev zstd sqlite3
- probe (loadBookLinksRowsInRangeForTesting, official, targets=null, warm, 4-core cloud): Genesis 2-62 -> 16,943 rows 245 ms (inverse 2,588 rows 78 ms); 0-215 -> 34,034 rows 450 ms (inverse 4,818 rows 133 ms)
- incoming links to Genesis 0-215 from other books: LINKER 26,705 (never returned: LINKER not in inverseQueryTypes), OTHER 4,362, REFERENCE 200, QUOTATION 54, RELATED 8 -> the 85% LINKER are scanned + joined then dropped by ct.name filter; 0 anchored
- the 2-62 window is NOT from TextBookBloc._calculateLinksWindow (start would clamp to 0): other caller
next: find the caller of 2-62 + the duplicate 0-215 (instrument _loadOnReadWorker 'linksRange' with stack in real app / widget test), then measure dropping LINKER rows early (filter by connectionTypeId in window arm via idx_link_type_target_line)
