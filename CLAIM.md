claim: fix-load-newsearch
time: 2026-12-27T13:52:24Z
worker: 00-W3
plan: measure app side of search with new engine (load-newsearch queue row), fix largest app-side item
instructions: FIX.md + notes/round24.md + notes/load27.md
wip: wip/fix-load-newsearch (not yet)
done so far:
- read load27.md, round24.md, prbody/load-search-fix, prbody/eng99-fix, PR #8336 (lexicons on demand; do not touch seforim_backend lexicons)
heartbeat: 2026-12-27T13:53:30Z
- v44 at /root/eng99lib/library/seforim.db, index build running (eng99 probe test/nsprobe/build_index_test.dart; needs libgtk-3-dev for native assets + LD_LIBRARY_PATH with libzstandard_linux_plugin.so symlink)
- probe written: counting engine proxy + BlocObserver, scenario open/submit/loadmore x3/filter/order/resolve/close
heartbeat: 2026-12-27T14:02:10Z
- index built (14:49 min). scenario probe results: one engine stream per action, no doubles in engine calls. Found: UpdateSortOrder / SetFacet back to scope rerun FacetHelper.buildFacetCountsFromBookCounts with identical book counts (6-15 ms JIT normal per search on v44; 2,698-7,151 facets) + facetCountsPending true + ReplaceFacetCounts (2 extra states, 2 tree rebuilds)
heartbeat: 2026-12-27T14:18:39Z
- fix committed: bec54ce5c test (fails on dev 2/3), 2df8d9518 fix; wip/fix-load-newsearch 31ce1aca5 (with probe results ns_dev2/ns_fix2/agg logs)
- numbers: order change events 3->2, states 7->6, tree rebuilds 4->3, aggregation 1->0 (normal 6-15 ms JIT, weak 20-32 ms)
heartbeat: 2026-12-27T14:23:46Z
- rebuilt commits: df21511ef test, c0be91f58 fix (on upstream/dev 2eb9b4caa). CONFLICT with open #8342 (search_bloc split): variant branch perf/facet-rerun-on-8342 = 8342 + 042e3d591 + 714fc7e87 (local /root/wt8342)
- BODY draft at /root/out/BODY.md
heartbeat: 2026-12-27T14:30:25Z
- tests: branch +2239 ~1 -1, dev +2236 ~1 -1 (same root-only failure); new test dev +1 -2, branch +3
- pushed perf/facet-rerun-load-newsearch c0be91f58, variant perf/facet-rerun-on-8342 714fc7e87 (analyze/format only; tests not run: auto mode blocked the worktree test run)
done: prbody/load-newsearch-fix 969de1f
2026-12-27T14:54:51Z
