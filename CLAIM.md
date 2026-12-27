claim: fix-load-reader
started: 2026-12-27T05:53:08Z worker 00-A
instructions: FIX.md + notes/load27.md (section load-reader) + notes/round24.md
wip: wip/fix-load-reader (tools: sqlite3-ledger.patch, local-ledger-lib.patch, load_reader_test.dart, split_ledger.py)
next: read notes/load27.md, set up env
heartbeat: 2026-12-27T05:56:01Z
done so far:
- env: flutter 3.50.1 /home/user/flutter; setup_linux_probe_env.sh done; library v44 /root/.cache/otzaria-real-library/v44-20261218123905 (no index)
- worktree /home/user/lr on upstream/dev 5d32e38bf, branch perf/reader-loads-load-reader (no commits); probe tools uncommitted from perf/action-probe-btn
- prior work NOT redone: btn-reader/2/3 (rebuilds), p24-reader (range reads at edges), btn-nav4; links = load-links (00-D), do not touch _loadInverseSourceRows
- ledger run n1 (normal, real app, every SQL of every isolate): open בראשית cold 630 stmts (587 = Shamor Zachor catalog in a fresh isolate at the first reader open: all books, 386 TOCs, 63 mishnah reads, worker 250-380 ms, UI 10-27 ms), warm 83 stmts; scroll 200 lines = 3 stmts (links window only); next segment x5 = 0; switch tab+back = 40 stmts 1 ms
- commentators list query (getCommentatorsDetailed) 40-180 ms per open in read worker; SQL rewrite only 80->60 ms -> rejected, next = covering index in library (load-db)
next: weak runs of cold 'open בראשית' dev vs without SZ ensureLoaded at reader initState (upper bound); decide A; count-builds for scroll
heartbeat: 2026-12-27T06:30Z
