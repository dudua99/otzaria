claim: qa-btn-nav
time: 2026-12-24T12:47Z (update 13:45Z)
worker: otzaria worker 99-U7
wip: wip/qa-btn-nav ec52cd47f (same as perf/in-book-search-reader-lines-btn-nav)
instructions: QA.md + notes/btn-nav-qa.md + notes/round24.md + notes/btn.md
done so far:
- required correction done: 7a28375b1 view test (quick preview, range null, whole read delayed -> must read + find last line; FAILS on 3256d0e8e Expected 2 Actual 1), ec52cd47f fix = TextBookBloc.loadSearchContent from wip/fix-btn-search2 (total==length, flags, title) + its bloc test. 7/7 pass.
- stale total: fresh-load path only runs from TextBookInitial (non-preserve LoadContent on Loaded returns early), title change resets tracking -> no stale total. user_books: totalLines = lines.length (generator.processBookContent), external books totalLines 0 -> whole read path.
next: equality on ALL v44 books (bench in prbody/btn-nav-fix), related suites branch vs base, merge-tree vs PRs, analyze/format
