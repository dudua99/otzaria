claim: qa-7625
time: 2026-12-17T21:08:50Z
worker: 00-W4
plan: independent QA per QA.md of prbody/7625-fix (feat/search-nav-scroll-7625 @ 83707eb56); result prbody/7625-qa
instructions: QA.md + notes/7625.md
wip: wip/qa-7625 (none yet)
done so far: -
next: setup flutter, check test fails on base

heartbeat: 2026-12-17T21:18:35Z
done so far: flutter 3.50.1 + gtk deps installed; new test fails on base (2/3) passes on branch (3/3)
finding: load-more error while a facet scroll is pending -> endless LoadMoreResults retry loop (listener re-calls _scrollToPendingFacet, results unchanged, hasMore true)
next: add failing test + fix in tantivy_search_results.dart, then suites base vs branch
