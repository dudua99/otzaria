# heref-space progress — 2026-12-01 17:37:23 UTC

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
Info: (DatabaseGenerator) books 1134/2831 (40.0%) · lines 1.7M · toc 343.1K · elapsed 1:10:34 · eta ~1:45:36
Info: (DatabaseGenerator) Book 6962 'שו״ת בית יצחק': 1000/5310 lines (18%)
Info: (DatabaseGenerator) Book 6962 'שו״ת בית יצחק': 2000/5310 lines (37%)
Info: (DatabaseGenerator) Book 6962 'שו״ת בית יצחק': 3000/5310 lines (56%)
Info: (DatabaseGenerator) Book 6962 'שו״ת בית יצחק': 4000/5310 lines (75%)
Info: (DatabaseGenerator) Book 6962 'שו״ת בית יצחק': 5000/5310 lines (94%)
Info: (DatabaseGenerator) Book 6966 'בית שערים אורח חיים': 1000/5744 lines (17%)
Info: (DatabaseGenerator) Book 6966 'בית שערים אורח חיים': 2000/5744 lines (34%)
Info: (DatabaseGenerator) Book 6966 'בית שערים אורח חיים': 3000/5744 lines (52%)
Info: (DatabaseGenerator) Book 6966 'בית שערים אורח חיים': 4000/5744 lines (69%)
Info: (DatabaseGenerator) Book 6966 'בית שערים אורח חיים': 5000/5744 lines (87%)
Info: (DatabaseGenerator) books 1149/2831 (40.5%) · lines 1.7M · toc 346.0K · elapsed 1:11:38 · eta ~1:44:52
Info: (DatabaseGenerator) books 1173/2831 (41.4%) · lines 1.7M · toc 350.4K · elapsed 1:12:41 · eta ~1:42:44
Info: (DatabaseGenerator) books 1199/2831 (42.3%) · lines 1.8M · toc 353.6K · elapsed 1:13:43 · eta ~1:40:20
Info: (DatabaseGenerator) books 1225/2831 (43.2%) · lines 1.8M · toc 357.4K · elapsed 1:14:44 · eta ~1:37:57
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        7085        1826          12        7618        9001
Swap:              0           0           0
/dev/vda        252G   34G   36G  49% /
 17:37:23 up  2:38,  0 user,  load average: 1.14, 1.10, 1.09
```
