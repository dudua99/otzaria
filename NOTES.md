perf30-first (U10, 30.12) — harness numbers, JIT flutter test, library v44, dev bcaafd11b, 4 cores
FU_DB=<seforim.db> FU_MODE=typeAtOnce|afterWarm flutter test test/first_use_findref_test.dart
find-ref (3 runs each):
- worker spawn 25ms; acronym cache 530ms (app: AcronymsCache.warmUp at launch)
- panel prewarm (AltToc + death years) 1,130-1,160ms
- typeAtOnce (query while prewarm runs): first "ברכות ב" 1,034-1,056ms, then 227-260 / 185-203 / 258-297, same query again 25ms
- afterWarm: first "ברכות ב" 626-669ms, then 145-149 / 130-139 / 97-106, again 19-25ms
=> first query is ~500ms above the second even after prewarm: what is built on the first query?

UPDATE (same session): the ~500ms above was a HARNESS ARTIFACT. ReferenceBooksCache.warmUp ran inside the first query because the harness did not warm it the way main.dart:1446 does at launch (400ms). The harness now warms it first.
App-like state (RBC + acronyms warmed at launch, JIT, 3 runs):
- afterWarm (panel prewarm finished): first "ברכות ב" 236-271ms, then "שבת קיב" 137-144, "משנה ברורה סימן א" 133-140, "ברכות ב" again 19-21. First vs second gap is about 110ms: under 300ms in JIT, so no find-ref action.
- typeAtOnce (typing while the panel prewarm of AltToc + death years runs, 1.13s in JIT): first 471-499ms, second 385-442ms, third 201-208ms. The prewarm is sent with background:true (find_ref_db_isolate.dart:336). Measure in a profile/AOT build whether the queries really wait for it. JIT alone does not justify a change.
- FU_PRE=works,base,alt (collective works / base texts / alt ids) costs 3-23ms: not the first-use cost.
NOT measured yet: first text search (needs otzaria-library-index of v44), first book open, first commentary pane, first settings. All of them need the Linux profile build under Xvfb (notes/linuxshots/SHOTS.md).

=== perf30-first2 (99-U7, 30.12) — Linux profile build, stock Flutter 3.50.1, v44, dev bcaafd11b ===
Tool: origin/perf/action-probe-btn (tool/perf_probe + integration_test, not committed) + first_test.dart (this branch).
Each action runs in its own launch (--only), cold = first use in the process, warm = 2 more with OTHER queries/books.
content_ms median (runs=5, warm=2):
- normal 4 cores: book open 476 vs 347; settings 207 vs 149; commentary 92 vs 79; find-ref 647 vs 624.
- weak (cgroup 1 core 40%): book open 1050 vs 539 (offset 1, cold=שמות: 979 vs 448); settings 406 vs 306; commentary 192 vs 189; find-ref 1027 vs 726 (different queries).
- text search: NOT measurable here. The v44 prebuilt index is the old layout (tantivy files at index/ root); dev reads index/library (SeforimSearchEngine, #8213) -> "אינדקס החיפוש לא קיים". Needs a library release with a new-layout index.
Only book open has a gap > 300 ms (weak). Attribution (weak):
- RecentBookOpens phases (temporary: phases always in describe()): bloc load ~400 ms first vs ~125 later (content ~200 vs ~25, toc ~80 vs ~14, anchorLines ~130 vs ~60).
- FIRSTT prints (temporary, DbReadWorker): db_read_worker is spawned lazily on the first open = 101 ms; first textRange 184 ms vs 33-47 later.
- Tap -> LoadContent start (RecentBookOpens.start): ~190 ms first vs ~53 later = ~135 ms on the UI side before any DB request (first build of the reader). Not attributed yet.
- VM-service CPU samples (normal): the main isolate is busy only ~100-130 ms of the ~500 ms cold window. getCpuSamples on "book search worker" / worker isolates stops the VM service: only the main isolate can be sampled this way.
Candidate tried and REJECTED: DbReadWorker.warmUp() (spawn the range worker in _runDeferredCacheWarmups after reveal). A/B weak, 5 launches each, same instrumentation: cold A(dev) 907 [762-1159] vs B 1006 [902-1150]. The first request stays slow (connection open + cold SQLite cache in the new connection, ~70 ms) and the UI-side 135 ms is untouched. Diff: instrumentation-and-rejected-warmup.diff.
Next (if anyone continues): attribute the ~135 ms between the tap and LoadContent on the first open (Timeline/dart:developer marks around TabsBloc AddTab -> TextBookScreen first build), and ensureRepo (SeforimRepository.ensureInitialized) cost in the worker.
