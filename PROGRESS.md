# heref-space progress — 2026-12-01 18:37:29 UTC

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
Info: (DatabaseGenerator) Book 7961 'חברותא על סוטה': 5000/5764 lines (86%)
Info: (DatabaseGenerator) books 2143/2831 (75.6%) · lines 3.4M · toc 580.1K · elapsed 2:14:53 · eta ~43:17
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 2000/14201 lines (14%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 4000/14201 lines (28%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 6000/14201 lines (42%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 8000/14201 lines (56%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 10000/14201 lines (70%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 12000/14201 lines (84%)
Info: (DatabaseGenerator) Book 7963 'חברותא על סנהדרין': 14000/14201 lines (98%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 1000/7931 lines (12%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 2000/7931 lines (25%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 3000/7931 lines (37%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 4000/7931 lines (50%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 5000/7931 lines (63%)
Info: (DatabaseGenerator) Book 7964 'חברותא על עבודה זרה': 6000/7931 lines (75%)
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        7619        1822          12        7087        8467
Swap:              0           0           0
/dev/vda        252G   35G   34G  51% /
 18:37:29 up  3:38,  0 user,  load average: 1.10, 1.14, 1.12
```
