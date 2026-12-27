claim: 2026-12-27T06:52:50Z worker 00-F
will do: load-library2 perf (FIX.md + notes/round24.md + prbody/load-library-fix)
wip: wip/fix-load-library2 90496a0a7
instructions: FIX.md + notes/round24.md + queue row load-library2 + prbody/load-library-fix (L6)
done so far:
- test 3155c9de6 fails on dev (1 write probe per resolveBook of an official book), passes after fix ea0f3502f (lazy Stream of candidates)
next: related tests base vs branch, other callers probing on open, conflicts with open PRs, BODY/VERDICT
heartbeat: 2026-12-27T07:02:27Z
- final history on wip/fix-load-library2-c @ 7cfd21a78 (test now calls getBookTocFromDb + enrichHeCategories: dev 2 probes, branch 0)
- merge-tree vs 46 open PRs: only #7939 #8282 touch files, both clean
running: /tmp/claude-0/s/runrel.sh (70 related tests, branch then base worktree ../base) — re-run: flutter test -j 1 on the tests importing book_database_resolver/book_locator/he_categories_enricher/database_library_provider
next: compare counts, BODY/VERDICT, push perf/user-books-on-miss-load-library2 + prbody/load-library2-fix
heartbeat: 2026-12-27T07:05:40Z
done: prbody/load-library2-fix f9b2a37 (branch perf/user-books-on-miss-load-library2 @ 7cfd21a78) 2026-12-27T07:20:20Z
