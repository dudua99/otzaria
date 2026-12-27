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
heartbeat: 2026-12-27T07:25Z
- FOUND (main win): isContentWindowSufficient required the loaded range to extend 60 lines BEYOND the wanted window, while a load brings exactly the window -> a fresh window never sufficed: every visible-indices update re-read the whole window until warm-up finished; in split view + library preview (warming off) on EVERY scroll step. Bloc harness real v44 (test/perf/lr_open_probe_test.dart local, wip run_harness.sh): open בראשית 9 range reads (4 re-read the start); משנה ברורה@9000 scroll 200 steps before warm: 618 range reads, 413 states; שו"ע@2500: 500 reads.
- branch perf/reader-loads-load-reader @ 84217ca52 pushed: 981f8f77a test (dev: 1408 re-read lines, 30 vs 9 requests), 84217ca52 fix (rule flipped to a margin inside the window; first window = regular 120/260, initial 80/180 constants removed; lib net -1)
- running: test/text_book -j 1 in /home/user/lrc (branch) and /home/user/base (dev), logs /home/user/logs/suite-*.log
next: harness on branch (h-fix.txt), probe real app before/after (split view scroll), merge-tree vs PRs touching text_book_bloc.dart, LOADS.tsv + BODY
heartbeat: 2026-12-27T07:05Z
- harness branch vs dev (h-dev.txt / h-fix.txt in wip): open בראשית 9->5 reads 15->13 states; scroll just-opened משנה ברורה@9000 618->37 reads 413->219 states; שו"ע@2500 500->24; tab show x5 ברכות 20->5
- merge-tree vs all 44 open PRs: no new conflict
- real app fix build: open בראשית 5 textRange, 0 ApplyBookContentRange (dev 9-11 / 2-3); scroll just opened MB@9000: 18 textRange, 136-155 states
- running: dev build probe (ld/dev2), suites test/text_book -j 2 in /home/user/lrc + /home/user/base
next: dev numbers, then weak pair if time, VERDICT/BODY (draft in wip load-reader/BODY.md)
done: prbody/load-reader-fix 7a71a373b (branch perf/reader-loads-load-reader @ 84217ca52, READY)
at: 2026-12-27T07:28:03Z
