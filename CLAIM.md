claim: fix-load-pdf
start: 2026-12-27T06:05:54Z by worker 00-E
instructions: FIX.md + notes/load27.md (load-pdf) + notes/round24.md
next: read notes, set up flutter
progress 2026-12-27T06:10:38Z:
done so far:
- worktree /tmp/w/app = perf/pdf-loads-load-pdf on upstream/dev 5d32e38bf; flutter 3.50.1 at /opt/flutter; pub get ok
- library v44 in ~/.cache/otzaria-real-library/v44-20261218123905 (READY=db)
- probe harness = origin/perf/action-probe-btn (worktree /tmp/w/probe); setup_linux_probe_env.sh running
- code read: open path pdf_book_screen.dart onViewerReady :1780-1825, _loadOutlineAndTitlesInBackground :4084, _loadPdfHeadingsAndLinks :4167, _refreshLinksWindow :4383, page change :4468 (debounced), page map utils/file/page_converter.dart:223 (_pageMapFor: with outline no dedupe of parallel loads, see :286)
next: real-app PDF named בראשית (companion text book) with outline; count loads (local counter) on open + page turns
heartbeat: 2026-12-27T06:27:54Z (loop, building/measuring)
progress 2026-12-27T06:30:29Z:
wip: wip/fix-load-pdf 73638ecc3 (2 commits on upstream/dev 5d32e38bf: test 3a0eb9cd5, fix 73638ecc3)
- FOUND (trace, local sqlite3 statement hook + DbReadWorker.request stack, never committed): each PDF open of בראשית (companion text book) reads the first links window TWICE (from _loadPdfHeadingsAndLinks :4253 and _loadOutlineAndTitlesInBackground :4120); first result dropped. ~390 ms (warm) / ~560 ms (cold) of worker SQL wasted, 22.5k+3.7k rows each.
- fix: in-flight window counts as loaded in _refreshLinksWindow. Test test/pdf_book/pdf_links_window_single_read_test.dart: dev 2 windows, branch 1.
- measuring: /tmp/w/meas (dev + probe + trace), scenario integration_test/action_probe/loadpdf_test.dart (local), runs: /tmp/w/run-meas.sh <tag> <cpu> <runs>
next: dev5 normal done -> copy fix into /tmp/w/meas, run fix5 normal; LOADS.tsv; related tests base/branch
heartbeat: 2026-12-27T06:42:57Z (loop, building/measuring)
progress 2026-12-27T06:42:58Z: normal 5 runs dev vs fix: content (links ready) cold 2038->1365 ms, warm 1962->1332; worker SQL/open 1269->713 ms; window reads 2->1 (52,507->27,630 rows). running weak fix3 then dev3 (needs meas revert of pdf_book_screen.dart to dev).
progress 2026-12-27T06:55:47Z: branch perf/pdf-links-window-once-load-pdf @ 73638ecc3 pushed; weak 3 runs: content cold 8608->5192, warm 7460->4826. data in wip/fix-load-pdf-data. running related tests (142 files) branch /tmp/w/app and base /tmp/w/base: /tmp/w/runrel.sh. next: counts -> prbody/load-pdf-fix
heartbeat: 2026-12-27T06:57:59Z (loop, building/measuring)
heartbeat: 2026-12-27T07:13:01Z (loop, building/measuring)
heartbeat: 2026-12-27T07:28:04Z (loop, building/measuring)
done: prbody/load-pdf-fix 9831b8d (2026-12-27T07:30:18Z) READY branch perf/pdf-links-window-once-load-pdf @ 3053659ba
