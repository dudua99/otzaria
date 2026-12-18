claim: fix-7676r2
worker: 00-C
started: 2026-12-18T08:27:32Z
instructions: FIX.md + notes/7676.md "ROUND 2"
plan: round 2 of PR #7741 on NEW branch fix/indexed-paths-read-failure-7676-r2; tests per regression; result prbody/7676r2-fix
wip: wip/fix-7676r2 (none yet)
next: read notes, setup flutter
heartbeat: 2026-12-18T08:29:54Z
done so far:
- local branch fix/indexed-paths-read-failure-7676-r2 = old head 5c29eff9f + merge upstream/dev 1ac6201a7
- design: revert round-1 close+throw; engine stays open when book-list read fails; isInitialized only after list read; new provider gate indexedBooksEngine (retries read, throws IndexedBooksUnavailable); hasUnindexedBooks -> false when unavailable; runIndexing gate after pending store save; dropHidden/dropUserBook/dropOrphaned use gate
next: tests for 3 regressions (bloc CheckIndexStatus, DeferIndexing saves changed existing book, startup library update) failing on 5c29eff9f
