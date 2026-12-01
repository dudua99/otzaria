# heref-space progress — 2026-12-01 17:07:19 UTC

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
Info: (DatabaseGenerator) Book 6405 'גנזי יוסף': 4000/6127 lines (65%)
Info: (DatabaseGenerator) Book 6405 'גנזי יוסף': 5000/6127 lines (81%)
Info: (DatabaseGenerator) Book 6405 'גנזי יוסף': 6000/6127 lines (97%)
Info: (DatabaseGenerator) books 589/2831 (20.8%) · lines 1.0M · toc 203.2K · elapsed 41:40 · eta ~2:38:39
Info: (DatabaseGenerator) Book 6422 'חק לישראל - בראשית': 1000/5523 lines (18%)
Info: (DatabaseGenerator) Book 6422 'חק לישראל - בראשית': 2000/5523 lines (36%)
Info: (DatabaseGenerator) Book 6422 'חק לישראל - בראשית': 3000/5523 lines (54%)
Info: (DatabaseGenerator) Book 6422 'חק לישראל - בראשית': 4000/5523 lines (72%)
Info: (DatabaseGenerator) Book 6422 'חק לישראל - בראשית': 5000/5523 lines (90%)
Info: (DatabaseGenerator) books 607/2831 (21.4%) · lines 1.0M · toc 206.8K · elapsed 42:42 · eta ~2:36:29
Info: (DatabaseGenerator) books 707/2831 (24.9%) · lines 1.0M · toc 207.8K · elapsed 42:58 · eta ~2:09:06
Info: (DatabaseGenerator) ⏭️ Skipping already-processed priority book: מדרש/אגדה/מדרש זוטא.txt
Info: (IdAllocator) Category key 'מחשבת ישראל/אחרונים/רמחל' now holds 1476 (was unset)
Info: (DatabaseGenerator) books 775/2831 (27.3%) · lines 1.0M · toc 210.0K · elapsed 44:02 · eta ~1:56:50
Info: (DatabaseGenerator) books 824/2831 (29.1%) · lines 1.1M · toc 214.5K · elapsed 45:02 · eta ~1:49:42
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        7036        1822          12        7671        9050
Swap:              0           0           0
/dev/vda        252G   33G   37G  48% /
 17:07:20 up  2:08,  0 user,  load average: 1.22, 1.16, 1.18
```
