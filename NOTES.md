# speed8560 wip (00-D)
- probe: speed8560_probe_test.dart -> copy into test/zz_probe/ of an upstream/dev checkout (needs libgtk-3-dev for super_native_extensions build).
  `P_BOOKS=15500 P_LINES=300 P_RUNS=8 flutter test test/zz_probe/speed8560_probe_test.dart`
- IMPORTANT: test/flutter_test_config.dart sets SearchRepository.debugEngine to a fake; the probe sets it to null.
- measures: request -> first results update, -> counts update, -> end (app SearchRepository.searchTextsStreamWithCounts, chunk 50, limit 100), longest UI-isolate stop (1 ms ticker), byPath map + FacetHelper.buildFacetCountsFromBookCounts.
- run-2000x100.txt: 200k lines: first 6-10 ms, counts 12-30 ms (first search of process 77/125 ms), UI stall <= 5 ms after warm-up.
