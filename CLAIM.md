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
heartbeat: 2026-12-24T13:44:26Z
done so far:
- EQUALITY: 266 books / 616,069 lines of v44 (260 sampled + 5 big + בראשית): removeSearchInvisibles new == old RegExp on raw + every cleaning stage, 0 diffs; sha256 of all cleanLineForSearch output identical before/after (836d12d9a0f4...), 211 lines contain invisibles.
- TIMING (flutter test JIT, normal, taskset 1 core, 3 launches x 7, interleaved before/after), medians of launch medians:
  clean all lines: MB 107->42, BY 547->246, MT 730->424, DM 1029->514 ms
  first search 'פרוזבול' (whole book): MB 225->157, BY 1003->675, MT 1222->905, DM 1833->1313 ms
  first search 'שבת' (stops at 1000 cap): MB 140->107, BY 237->186, MT 270->252, DM 357->300
- running: flutter test test/search test/text_book test/utils test/personal_notes test/search_feedback (in /root/w/fix)
next: suite result -> prbody/btn-search2-fix (READY win 1; PARTIAL list for the rest); maybe win 2 = next-key narrowing (partial Hebrew-letter queries, untruncated previous)
heartbeat: 2026-12-24T13:54:49Z
wip: wip/fix-btn-search2-u7 9536d170e (4 commits: test1, win1 invisibles loop, test2, win2 narrowing)
done so far:
- WIN 2 (next key narrowing): worker keeps the result lines of the last complete, untruncated scan when the host marks the query narrowable (inBookNarrowKey: partial in-word, no edge space, Hebrew letters only, no holy-name placeholder, pattern without lookbehind); a longer query starting with that key runs the RegExp only on those lines. Proof = engine literal_charwise_pattern: phrase(Q+c) = phrase(Q)+OQ+c+M textually, no lookarounds in partial mode.
- equality win 2: 1,428 (book, typed prefix) pairs on 42 v44 books, 0 diffs (results+snippets+address+offsets+truncated); typing keys 2..n summed 30,465 -> 18,879 ms (-38%); big books per word e.g. MT פרוזבול 1763->761, DM פרוזבול 3074->1417.
- section_search_worker_test.dart 24/24 pass (new count tests).
- win1 suite still running in /root/w/fix (test/search test/text_book test/utils test/personal_notes test/search_feedback)
next: suite on final head (fix2), net lines, BODY/VERDICT, push perf branch + prbody
heartbeat: 2026-12-24T13:56:33Z
- suite on win-1 head 727117324: flutter test test/search test/text_book test/utils test/personal_notes test/search_feedback = +9530 ~53, all passed (22 min)
- running (~22 min): same suite on wip head (both wins) in /root/w/fix2, log /root/w/suite2.log; re-run: same command on wip/fix-btn-search2-u7
next: write prbody/btn-search2-fix (BODY/VERDICT drafts in progress), push perf/search-scan-btn-search2 (squash fixup)
heartbeat: 2026-12-24T13:58:01Z
- pushed perf/in-book-search-scan-btn-search2 @4f51d466c (clean 4 commits, same tree as wip 9536d170e+fixup)
- prbody draft ready locally (BODY/VERDICT/FILES/ACTIONS/harness); waiting for suite2 (/root/w/suite2.log)
next: suite2 result into VERDICT, optional weak-like run (cpulimit 40% 1 core) of first_test, push prbody/btn-search2-fix
done: prbody/btn-search2-fix 3228de2836268ffb61ba451ea5cde4dd70b78d82 (READY, PARTIAL unit: section A only; branch perf/in-book-search-scan-btn-search2 @4f51d466c) 2026-12-24T14:29:14Z
