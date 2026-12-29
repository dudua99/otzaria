claim fix-re7915
time: 2026-12-29T05:48:08Z
worker: 00-W6
what: re7915 per FIX.md + notes/new29b.md
instructions: FIX.md + notes/new29b.md section re7915 (+ notes/7625t.md review, prbody/7625t/7625e)
done so far (2026-12-29T05:49:30Z):
- new engine otzaria_search @ a4748615: SeforimLibrary.rows(list, from, count) reads any window of a held ResultList without earlier pages (library.dart:992); the app pages via _hits r.offset (seforim_search_engine_operations.dart ~585).
- NO public API to find the first row of a category in a ResultList (lines held privately in _Held; only rows/marks take a list).
next: check catalog/generations order = sum of per-book counts (app-only offset); measure on a synthetic index; write prbody/re7915-fix
progress 2026-12-29T06:00:19Z:
- wip/fix-re7915 eab60f17fffdf4ff9a5c0856232adad51348ca8f: bench7625/ (script, run1.log, DESIGN.md = measurements table + design + next steps)
- wip/fix-re7915-app a3aba290a (on upstream/dev 2f553ff46): firstRowOf in SeforimSearchEngineOperations + BookCatalog.catalogueIds + test/search/seforim/first_row_of_facet_test.dart (5/5 pass, real engine)
- key finding: FEASIBLE app-only for the default setup (generation order, no grouping) and catalogue: find the row from counts.byBook in <0.2 ms, window at that row 0.5-1 ms, vs 0.15-3.5 s for all pages before (closed PRs) and 6-22 ms for dev's filter query. Relevance + groupings need an engine API in SeforimSearchEngine or a fallback (maintainer decision).
next: app side per bench7625/DESIGN.md "Next" 1-5 on wip/fix-re7915-app (bloc JumpToFacet bound to run, resultsStart window + LoadEarlierResults, view numbering/anchoring, tree click), failing tests of Y-PLONI's faults first; then branch feat/search-nav-jump-7625, real shots, prbody/re7915-fix.
(interrupted line withdrawn: clock misread, 00-W6 continues)
heartbeat: 2026-12-29T06:00:30Z 00-W6 continues with next 1-5
heartbeat 2026-12-29T06:06:16Z: wip/fix-re7915-app da6bd937b: 4 commits (engine test, locator, bloc tests, app fix: JumpToFacet/LoadEarlierResults/resultsStart/view). next: related suites branch vs base, widget check of the view jump, real shots, prbody
done: prbody/re7915-fix 79c61a697 (2026-12-29T06:17:52Z); branch feat/search-nav-jump-7625 185a89484
