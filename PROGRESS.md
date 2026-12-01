# heref-space progress — 2026-12-01 19:07:31 UTC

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
Info: (DatabaseGenerator) Book 8027 'קובץ שיטות קמאי על תמורה': 5000/5450 lines (91%)
Info: (DatabaseGenerator) books 2217/2831 (78.3%) · lines 4.0M · toc 801.9K · elapsed 2:42:26 · eta ~44:59
Info: (IdAllocator) Category key 'תלמוד בבלי/ראשונים/ריף/מפרשים/רבינו יהונתן מלוניל' now holds 1486 (was unset)
Info: (DatabaseGenerator) books 2292/2831 (80.9%) · lines 4.0M · toc 807.0K · elapsed 2:43:33 · eta ~38:27
Info: (DatabaseGenerator) books 2323/2831 (82.0%) · lines 4.0M · toc 809.6K · elapsed 2:44:33 · eta ~35:59
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 1000/8457 lines (11%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 2000/8457 lines (23%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 3000/8457 lines (35%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 4000/8457 lines (47%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 5000/8457 lines (59%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 6000/8457 lines (70%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 7000/8457 lines (82%)
Info: (DatabaseGenerator) Book 8146 'כלי יקר על נביאים': 8000/8457 lines (94%)
Info: (DatabaseGenerator) Book 8159 'עזרה להבין': 1000/6050 lines (16%)
Info: (DatabaseGenerator) Book 8159 'עזרה להבין': 2000/6050 lines (33%)
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        7776        1813          12        6940        8310
Swap:              0           0           0
/dev/vda        252G   36G   34G  52% /
 19:07:31 up  4:08,  0 user,  load average: 1.06, 1.11, 1.09
```
