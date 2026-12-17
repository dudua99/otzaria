IN PROGRESS
lib7315r — full v1/v2 rebuild running (started 2026-12-17T03:06Z, ~8 h). Partial results:
- Fork dudua99/SeforimLibrary `fix/declared-base-per-section-7315r2` @fa5f5523 = the 4 commits of 88bd3a37 cherry-picked cleanly onto upstream `otzaria` 616a2ab9 (a60cc294 test, 178203a5 fix, 1b331476 test, 58047717 fix) + fa5f5523 test (interplay #225/#6029).
  `fix/declared-base-per-section-7315r` (db988713) must NOT be used: its 5th commit accidentally contains my local build workarounds. Not force-pushed; 7315r2 is the clean branch.
- :sefariasqlite:jvmTest on fa5f5523: 1,322 passed / 0 failed / 0 skipped (13 in DeclaredBaseSeifNarrowingTest). a60cc294 and 1b331476 each fail before their fix (compile errors against the old API).
- Interplay: see INTERPLAY.md.
