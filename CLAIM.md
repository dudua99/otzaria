claim qa-7781b — worker 00-C
2026-12-18T11:34:22Z claimed: independent QA per QA.md of prbody/7781b-fix (fix/default-commentators-by-generation-7781 @ 57e02853e) -> prbody/7781b-qa
instructions: QA.md + notes/7781.md + queue line 7781b qa
wip: wip/qa-7781b
next: setup, read fix, reproduce fail-on-dev
2026-12-18T11:37:07Z progress:
done so far: diff read. FINDING: getBaseCommentators now calls BookChronologyRepository.forCommentators -> forBooks -> forCatalogAuthors -> loadBundle on EVERY book open (catalog sort too), retaining the whole biographies bundle for the run — exactly what palmoni5 rejected on #6915 (2b980d050) and what #6002 avoided ("loads years only in chronological mode").
next: QA fix commit: use warmUpDeathYearsById/cachedDeathYearById (isolate, years only) via a small BookChronologyRepository method; update test fake; then fail-on-base, suites, analyze, merge-tree
