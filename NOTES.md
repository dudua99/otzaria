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
