perf30-first (U10, 30.12) — harness numbers, JIT flutter test, library v44, dev bcaafd11b, 4 cores
FU_DB=<seforim.db> FU_MODE=typeAtOnce|afterWarm flutter test test/first_use_findref_test.dart
find-ref (3 runs each):
- worker spawn 25ms; acronym cache 530ms (app: AcronymsCache.warmUp at launch)
- panel prewarm (AltToc + death years) 1,130-1,160ms
- typeAtOnce (query while prewarm runs): first "ברכות ב" 1,034-1,056ms, then 227-260 / 185-203 / 258-297, same query again 25ms
- afterWarm: first "ברכות ב" 626-669ms, then 145-149 / 130-139 / 97-106, again 19-25ms
=> first query is ~500ms above the second even after prewarm: what is built on the first query?
