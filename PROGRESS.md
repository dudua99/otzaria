# heref-space progress — 2026-12-01 18:07:26 UTC

## Notes
- 14:58 UTC start (fresh container). Inputs downloaded + sha256 verified: ForDB a2500c01 ✔, otzaria_latest.zip 7aa72f6b ✔, Sefaria archive 6c6a7adb ✔ (parts ✔), lineage pairing ✔. acronymizer 20261125.72 sha256 8eefc174 (same as lib-2911 notes); lexical v0.5.0; JDK Temurin 25.0.1+8.
- 15:06 v1 build started (adb91b28 + local workarounds, -PinMemoryDb=false, --max-workers=2, generatorHeap=8g, -PlinkerSidecar).
- Fix branch fix/heref-double-space on upstream otzaria 5e194585: helper heRefSpacingKey (",  " -> ", "), reader heRefPrefix only; consumers: legacyHeRefKey, Tur seif points, curated commentary links, LINKER context_ref check.
- Baseline :sefariasqlite:jvmTest on 5e194585: 1051 tests, 0 failures.
- 15:25 fix branch pushed to dudua99/SeforimLibrary `fix/heref-double-space`: 98e02357 (tests, 4 fail before fix) + ee526a06 (fix). :sefariasqlite:jvmTest after: 1056 tests, 0 failures (1 existing test updated: SefariaScalarIndexOffsetsTest asserted the double-space reader output).
- v2 tree: adb91b28 + cherry-pick → b5209c04, 683ccb16 (applied cleanly). Pipeline will start v2 after v1.
- Two follow-up test commits (18c810aa, 1642c529): the Tur test no longer needs tur_inline_markers.json / the newer marker tag, so it runs on adb91b28 too. Branch head 1642c529.
- jvmTest :sefariasqlite — head 5e194585: 1051/0 fail; +tests only: 1055/4 fail (all 4 new); +fix: 1056/0. adb91b28: 977/0; adb91b28+4 cherry-picks: 982/0.

## markers
```
2026-12-01 15:06:55 lineage OK
2026-12-01 15:06:55 START build v1 in /home/user/work/SeforimLibrary (adb91b28)
```
### build_v1.log (tail)
```
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 8000/34264 lines (23%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 12000/34264 lines (35%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 16000/34264 lines (46%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 20000/34264 lines (58%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 24000/34264 lines (70%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 28000/34264 lines (81%)
Info: (DatabaseGenerator) Book 7852 'שיעורי רבי דוד פוברסקי על בבא בתרא': 32000/34264 lines (93%)
Info: (DatabaseGenerator) books 2034/2831 (71.8%) · lines 2.6M · toc 468.5K · elapsed 1:44:44 · eta ~41:01
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 3000/21562 lines (13%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 6000/21562 lines (27%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 9000/21562 lines (41%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 12000/21562 lines (55%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 15000/21562 lines (69%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 18000/21562 lines (83%)
Info: (DatabaseGenerator) Book 7853 'שיעורי רבי דוד פוברסקי על בבא מציעא': 21000/21562 lines (97%)
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        7376        1819          12        7333        8710
Swap:              0           0           0
/dev/vda        252G   35G   35G  50% /
 18:07:26 up  3:08,  0 user,  load average: 1.09, 1.07, 1.08
```
