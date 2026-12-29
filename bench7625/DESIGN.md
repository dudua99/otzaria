# re7915 (#7625) — click on a category scrolls to it, on the new engine (otzaria_search a4748615)

## Measured (bench7625/bin/bench.dart, real native engine, synthetic seforim.db: 30 categories x 100 books x 300 lines, "אמר" in every 2nd line = 450,000 hits; run1.log)
| order | category | first row | find (app, us) | window of 50 at that row | all pages before it (closed PRs) | filter query = dev today |
|---|---|---|---|---|---|---|
| generation (app default) | 2 / 15 / 30 | 600 / 4,650 / 11,550 | 15-122 us | 0.6-1.2 ms | 12 / 93 / 231 pages, 12-133 ms | 14-22 ms |
| catalogue | 2 / 15 / 30 | 15,000 / 210,000 / 435,000 | 10-147 us | 0.4-0.8 ms | 300 / 4,200 / 8,700 pages, 0.15-3.5 s | 6.5-9 ms |
| relevance | 2 / 15 / 30 | (scan) | needs engine API; Dart scan of all hits 163-205 ms | 0.4-0.5 ms | 300-8,700 pages, 0.13-3.4 s | 6-6.5 ms |
Check: in all 6 flat generation/catalogue cases the computed row's book is in the category and the row before is not.

## Why it is possible now
- SeforimLibrary holds the whole result list of a search; rows(list, from, count) reads ANY window without the pages before it (library.dart:992). The app already pages through SearchEngineRequest.offset (seforim_search_engine_operations.dart _hits).
- In a flat list ordered by book (generation = app default, catalogue) all hits of a book are in a row, so first row of a category = sum of hits (counts.byBook, already there) of the books before its first book in that order. No page loaded, no extra query.
- Relevance and the two groupings: no count gives the row. Needs an engine API in SeforimSearchEngine (e.g. firstRowOf(ResultList, Set<int> books): _Held would keep the book id of each hit, which the native search already returns with each hit) — OR fallback (maintainer decision).

## Done (app branch wip/fix-re7915-app on dev 2f553ff46)
- SearchRowLocatorOperations.firstRowOf(request, facet) in SeforimSearchEngineOperations, verified by reading the 2 rows around the row; null for relevance / grouping / mismatch (index built in another order, user documents).
- BookCatalog.catalogueIds.
- test/search/seforim/first_row_of_facet_test.dart, real engine: 5/5 pass.

## Next (app side; Y-PLONI's faults as failing tests first)
1. Bloc: event JumpToFacet(facet) bound to the run: capture _searchRequestId + _searchSnapshot + results identity before every await; after each await re-check all three (fault "old continuation after a frame"). Call repository -> engine.firstRowOf; null -> current behaviour (decision, see below).
2. State: resultsStart (row of results.first in the full list). Jump = one SearchEngineRequest with offset=row, limit=numResults; results replaced, resultsStart=row. LoadMoreResults appends at resultsStart+results.length (today offset = results.length). New LoadEarlierResults prepends one page before resultsStart. No scan of the accumulated list, no LoadMoreResults loop (faults "scan progress on another list" and "unbounded cost").
3. View (tantivy_search_results.dart): numbering from resultsStart; a "load earlier results" row / auto-load at the top with scroll anchoring; jumping scrolls to index 0 of the new window. ListController attached check after every frame callback.
4. Tree (search_navigation_tree.dart): plain click = JumpToFacet, Ctrl/Cmd = filter (unchanged); root Ctrl bug from #7737 review ('/' stays in the selection) as its own test.
5. Merged instances (identicalText): no row from counts -> fallback; say so in BODY.
## Open decision (BODY "להחלטת המתחזקים")
Relevance order and the groupings: (a) engine API in SeforimSearchEngine (small, NEEDS LIBRARY MERGE), or (b) the click filters there as today, or (c) bounded load. Default app setup (generation, no grouping) is fully covered by the app-only path.
