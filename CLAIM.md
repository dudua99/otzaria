claim: qa-btn-nav
time: 2026-12-24T12:47Z (update 13:45Z)
worker: otzaria worker 99-U7
wip: wip/qa-btn-nav ec52cd47f (same as perf/in-book-search-reader-lines-btn-nav)
instructions: QA.md + notes/btn-nav-qa.md + notes/round24.md + notes/btn.md
done so far:
- required correction done: 7a28375b1 view test (quick preview, range null, whole read delayed -> must read + find last line; FAILS on 3256d0e8e Expected 2 Actual 1), ec52cd47f fix = TextBookBloc.loadSearchContent from wip/fix-btn-search2 (total==length, flags, title) + its bloc test. 7/7 pass.
- stale total: fresh-load path only runs from TextBookInitial (non-preserve LoadContent on Loaded returns early), title change resets tracking -> no stale total. user_books: totalLines = lines.length (generator.processBookContent), external books totalLines 0 -> whole read path.
next: equality on ALL v44 books (bench in prbody/btn-nav-fix), related suites branch vs base, merge-tree vs PRs, analyze/format
- 13:20Z+: equality ALL 8372 v44 official books: reader 640-line ranges == split(getBookContent): equal 8372, differ 0; warmed count == book.totalLines for all 8372 (bench test/zz_local/nav_search_content_bench_test.dart with BENCH_ALL=1, LD_LIBRARY_PATH=shim linking -lzstd as libzstandard_linux_plugin.so).
- fail-on-base 8baff6110: view test 1 fails (Expected 0 Actual 1), preview test passes on dev, fails on 3256d0e8e.
- merge-tree: no conflicts vs dev cd5783445, #8160 #8163 #8046 #8072 #8120 #7528 #7939, btn-reader2.
next: personal books (user_books.db) test, related suites branch vs base, analyze/format, VERDICT+BODY
- (times above in my first update were wrong; real: claim 12:47Z, fix pushed ~13:00Z)
- 13:25Z: personal books: harness (generator import/re-import longer/shorter, insertContent) totalLines == rows == file lines; external (file-backed) books have totalLines 0 -> whole read path (identical by construction). attached: range clamps to book.totalLines; dev's whole read = all rows (only differs for a DB with totalLines != rows; such rows the reader cannot show).
- fbe043e73 format commit on new test. analyze clean.
- running: suites test/text_book -j2 on qa + base (logs /root/work/suite-*.log), probe after-normal build+5 runs (tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu normal --runs 5 --warm 1 --only 'in-book search small,in-book search big')
next: push fbe043e73, collect counts, probe before (8baff6110) + weak both sides, VERDICT/BODY
- 13:35Z: suites test/text_book -j2: branch fbe043e73 4114 passed ~1 skipped 0 failed; base 8baff6110 (+ the 2 new test files copied) 4109 passed ~1 -2 (only the new tests: bloc file does not compile, view test 1) => base without new tests 4107/1/0. ui_lint_test 145/145. merged files in qa/ (bench, user harness, BODY draft, after-normal.tsv).
- probe: after-normal done (5 runs); before-normal running in /root/work/base (8baff6110 + probe files). Then weak 5+5 big only.
- 13:45Z: probe chain running (/root/work/chain.sh: before-normal -> after-normal2 (clean, no suites) -> before-weak 5 -> after-weak 5, big only on weak). after-normal runs 1-3 overlapped with the suites: use after-normal2.
- 13:58Z: normal clean: big cold 3639->2410, warm 2329->1212, rss -43/-45, small within noise. weak running.
- 14:16Z: weak batch1 done (big cold 8505->6144, warm 5666->2886; warm lag_run 7.7->27.5 noisy -> batch2 of 5 more per side running via /root/work/chain2.sh)
done: prbody/btn-nav-qa b980c81 (READY; branch perf/in-book-search-reader-lines-btn-nav @ fbe043e73) 2026-12-24T14:35:57Z
