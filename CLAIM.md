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

heartbeat: 2026-12-17T21:20:56Z
wip: wip/qa-7625 46fecdbc2 (also pushed to feat/search-nav-scroll-7625)
done so far: QA fix commit 46fecdbc2 (no-progress load-more stops pending scroll) + 4th test; analyze/format/ui_lint clean
next: suites -j 1 branch vs base (test/search test/semantic_search + importers), merge-tree, then prbody/7625-qa

heartbeat: 2026-12-17T21:24:44Z
wip: wip/qa-7625 507d4fc21 (= feat/search-nav-scroll-7625 head)
done so far: +507d4fc21 incremental scan for large result sets; merge-tree clean vs dev 48208cfd8 and vs #7085 #7524 #7599 #7654
running: flutter test -j 1 (test/search test/semantic_search + importers) branch /tmp/branch.log, base worktree e9d50c3de /tmp/base.log
next: compare counts, write prbody/7625-qa

done: prbody/7625-qa eecd33b (branch head 507d4fc21) 2026-12-17T21:36:28Z
