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
heartbeat: 2026-12-24T13:20:04Z
wip: wip/fix-btn-search2-u7 727117324 (branch perf/search-invisibles-loop-btn-search2 from upstream/dev cd5783445: test commit + change)
done so far:
- FOUND: cleanLineForSearch per line costs 700-1100 ms per big book (first search); removeSearchInvisibles = text.replaceAll(RegExp) is 333-607 ms of it (50-60%). Replaced by a code-unit loop (exact; exhaustive per-UTF-16-unit test vs old RegExp). Cleaning all lines: BY 587-658 -> 300-379 ms, מיקרופדיה 707-796 -> 388-574, דור המלקטים 1036-1282 -> 621-765 (flutter test JIT, normal, 3 launches x5).
- regex scan itself: cost = one attempt per occurrence of the query's first letter (~0.25us), flags irrelevant, joined text no faster, AOT = JIT. Narrowing next key from previous lines is provable only for partial Hebrew-letter queries without holy-name placeholders and untruncated previous result (cap 1000 limits gain) - not done yet.
- harness files (local, not in branch): scan_bench_test.dart, clean_steps_test.dart, dump.py in wip notes below
next: focused interleaved before/after of first search; equality of cleanLineForSearch on >=200 books old vs new; then BODY/VERDICT
