claim: fix-btn-search2
time: 2026-12-24T12:49:08Z
worker: 99-U7
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-search2.md (HANDOVER 24.12 14:45)
takeover-context: previous claim moved to claim-old/fix-btn-search2-2412 (interrupted, usage limit)
wip: wip/fix-btn-search2-u7 (none yet; wip/fix-btn-search2 belongs to btn-nav qa now)
next: read notes, set up env, measure scan (first scan / next-key scan) on big books on top of btn-nav branch
heartbeat: 2026-12-24T12:53:20Z
done so far:
- env: flutter 3.50.1 /root/w/flutter; worktree /root/w/base = perf/in-book-search-reader-lines-btn-nav 3256d0e8e (btn-nav QA branch, measure on top of it); library v44 fetched; cargo build of otzaria_search_engine 7.6.2 running
- book text dumps via python zstandard (line_content decoded, BOM stripped, joined \n = readBookContentText) for books 1, 3860, 3900, 7414, 5869
next: Dart harness driving SectionSearchWorkerRuntime directly (first scan / next-key scan split: clean vs regex vs yields vs snippets)
