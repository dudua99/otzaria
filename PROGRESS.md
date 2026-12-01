# heref-space progress — 2026-12-01 16:37:17 UTC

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
Info: (DatabaseGenerator) Book 5877 'מועדים וזמנים כרך ה': 5000/5214 lines (95%)
Info: (DatabaseGenerator) books 59/2831 (2.0%) · lines 428.3K · toc 21.6K · elapsed 14:07 · eta ~11:03:45
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 2000/19287 lines (10%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 4000/19287 lines (20%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 6000/19287 lines (31%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 8000/19287 lines (41%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 10000/19287 lines (51%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 12000/19287 lines (62%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 14000/19287 lines (72%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 16000/19287 lines (82%)
Info: (DatabaseGenerator) Book 5879 'קיצור ש״ע ילקוט יוסף החדש - אורח חיים': 18000/19287 lines (93%)
Info: (DatabaseGenerator) books 61/2831 (2.1%) · lines 448.7K · toc 32.2K · elapsed 15:10 · eta ~11:29:21
Info: (DatabaseGenerator) Book 5881 'קיצור ש״ע ילקוט יוסף החדש - יורה דעה': 1000/8637 lines (11%)
Info: (DatabaseGenerator) Book 5881 'קיצור ש״ע ילקוט יוסף החדש - יורה דעה': 2000/8637 lines (23%)
Info: (DatabaseGenerator) Book 5881 'קיצור ש״ע ילקוט יוסף החדש - יורה דעה': 3000/8637 lines (34%)
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6495        1816          12        8218        9591
Swap:              0           0           0
/dev/vda        252G   32G   38G  46% /
 16:37:17 up  1:38,  0 user,  load average: 1.14, 1.16, 1.54
```
