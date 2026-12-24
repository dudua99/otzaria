SCOUT DONE
No branch pushed: no candidate reaches the round24 bar (>=20% of the measured action, identical results). Base upstream/dev ce68e5272. Library DB v44 (SeforimLibrary release v44-20261218123905, seforim-schema7.db, 4,441,571,328 bytes).

Method: the existing real-DB harness (test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart: real FindRefDbIsolate worker, BooksCache/AcronymsCache/ReferenceBooksCache seeded from the DB) adapted to type each query letter by letter and call repo.findRefs(prefix) for every prefix (file typing_bench_test.dart.txt here). Local, NOT committed: a request counter + round-trip timer in FindRefDbIsolate._request and stopwatch checkpoints in _multiWordResults/_dedupeRefs (local_instrumentation.diff.txt). flutter test = JIT, so absolute ms are higher than a release build; ratios are what matter.
Run: `OTZARIA_BENCH_DB=$HOME/db/seforim.db OTZARIA_BENCH_ROUNDS=3 OTZARIA_BENCH_QUERIES='שוע אוח סימן קכח ס ה|רמב"ם שבת ב ג|ברכות ב.' flutter test test/zz_scratch/typing_bench_test.dart`

Typing, warm (round 2 of 2; round 1 includes one-time cache loads):
| query | prefixes searched | total ms | worker requests | per letter |
|---|---|---|---|---|
| שוע אוח סימן קכח ס ה | 15 | 413 | 42 | 7-28 ms, one outlier 135-176 ms at "שוע אוח סי" |
| רמב"ם שבת ב ג | 10 | 236 | 19 | 8-45 ms |
| ברכות ב. | 7 | 68 | 6 | 8-12 ms |
In the dialog FindRefBloc already debounces 250 ms and is restartable, and the worker drops pending requests of an old epoch (beginSearchEpoch), so at normal typing speed most of these prefixes never run. Regexes: all static (one RegExp built per call at find_ref_repository.dart:3875, only on a rare path). No whole-catalog loop per letter found in the profile.

The outlier "שוע אוח סי" (3 runs, JIT): 16,614 candidate results from 50 book hits (every 'סימן...' heading), capped to 100 at the end. Split: tocBatch in the worker incl. transfer 40-77 ms, building results (_dbHitResults) 31-50 ms, _dedupeRefs 31-45 ms, _rankResults 15-21 ms, rest <5 ms.

Candidates:
| # | candidate | number | decision |
|---|---|---|---|
| 1 | _dedupeRefs builds 3 interpolated String keys per candidate (bookKey, '$bookKey|seg', '$bookKey|ref:...') | record keys instead of strings: dedupe on the outlier 45 -> ~31 ms; the letter 135-165 -> 134-176 ms (inside run-to-run noise); 0 on normal letters | REJECTED: < 20% of the action, not separable from noise. Code kept only in local_instrumentation.diff.txt. The remaining 28 ms is 33k Set inserts that the semantics need |
| 2 | _restatesHeadingAbove normalizes+tokenizes the AltToc reference | 697 calls, 1.3 ms of the 28 ms | REJECTED: negligible |
| 3 | cap candidates before dedupe/rank on a partial last token | would cut most of 16,614 -> 100 | REJECTED: changes the ordered results (ranking needs all candidates); search ranking is Y-PLONI's area |
| 4 | work for an already replaced text | already cancelled (restartable + 250 ms debounce + worker epoch) | nothing to do |
| 5 | first query of a session: 149 ms first letter, 511 ms at prefix 5 (cache loads: altBookIds, bookCollectiveWorks) | one-time; the caches are warmed after reveal (main.dart _runDeferredCacheWarmups) | nothing to do |
| 6 | library browser (category of hundreds of books, filter typing, back) | not measured | NOT DONE in this run: library_browser.dart / grid_items.dart / library_breadcrumb_bar.dart are all inside open PR #8046 (perf-avoid-files.md); a separate look after #8046 is merged |
| 7 | settings search, header search | not measured | NOT DONE (time) |
Files touched by open PRs in this area (8106, 8068, 8014, 8125) were checked; candidate 1 was outside their hunks.
