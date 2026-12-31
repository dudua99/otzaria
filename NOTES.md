# speed8560 wip (00-D)
- probe: speed8560_probe_test.dart -> copy into test/zz_probe/ of an upstream/dev checkout (needs libgtk-3-dev for super_native_extensions build).
  `P_BOOKS=15500 P_LINES=300 P_RUNS=8 flutter test test/zz_probe/speed8560_probe_test.dart`
- IMPORTANT: test/flutter_test_config.dart sets SearchRepository.debugEngine to a fake; the probe sets it to null.
- measures: request -> first results update, -> counts update, -> end (app SearchRepository.searchTextsStreamWithCounts, chunk 50, limit 100), longest UI-isolate stop (1 ms ticker), byPath map + FacetHelper.buildFacetCountsFromBookCounts.
- run-2000x100.txt: 200k lines: first 6-10 ms, counts 12-30 ms (first search of process 77/125 ms), UI stall <= 5 ms after warm-up.
- run-15500x300.txt: 4.65M lines library only: first 9-16 ms (first of process 104), counts 50-507 ms (1.4M hits), UI stall <= 8 ms after first (43 ms first), facets 6-19 ms, byPath 2.5-9 ms (cached in the bloc). Index build 291 s.
- run-15500x100-user7319x10.txt: with 7,319 user PDF docs (9 segments): first 50-180 ms, counts 180-756 ms, UI stall 24-82 ms. instrumentation.patch = local timing hooks (never for a PR). run-instrumented: UserHeadings.references costs ~55 ms in a chunk with many new user books (documents() of all docs each time).
- 3938 PDF + 3200 text docs, 24 segments vs merged 1 segment: same numbers (segments not the cause). In 2-word searches the first page waits 55-95 ms in UserHeadings._load -> userLineTexts (first call per search; 1 id or 47 ids same; 2nd call 1.3 ms) => waits behind the running search in the engine worker.
