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
