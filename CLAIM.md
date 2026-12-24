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
