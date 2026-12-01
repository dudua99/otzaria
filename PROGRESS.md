# heref-space progress — 2026-12-01 15:37:11 UTC

## Notes
- 14:58 UTC start (fresh container). Inputs downloaded + sha256 verified: ForDB a2500c01 ✔, otzaria_latest.zip 7aa72f6b ✔, Sefaria archive 6c6a7adb ✔ (parts ✔), lineage pairing ✔. acronymizer 20261125.72 sha256 8eefc174 (same as lib-2911 notes); lexical v0.5.0; JDK Temurin 25.0.1+8.
- 15:06 v1 build started (adb91b28 + local workarounds, -PinMemoryDb=false, --max-workers=2, generatorHeap=8g, -PlinkerSidecar).
- Fix branch fix/heref-double-space on upstream otzaria 5e194585: helper heRefSpacingKey (",  " -> ", "), reader heRefPrefix only; consumers: legacyHeRefKey, Tur seif points, curated commentary links, LINKER context_ref check.
- Baseline :sefariasqlite:jvmTest on 5e194585: 1051 tests, 0 failures.
- 15:25 fix branch pushed to dudua99/SeforimLibrary `fix/heref-double-space`: 98e02357 (tests, 4 fail before fix) + ee526a06 (fix). :sefariasqlite:jvmTest after: 1056 tests, 0 failures (1 existing test updated: SefariaScalarIndexOffsetsTest asserted the double-space reader output).
- v2 tree: adb91b28 + cherry-pick → b5209c04, 683ccb16 (applied cleanly). Pipeline will start v2 after v1.

## markers
```
2026-12-01 15:06:55 lineage OK
2026-12-01 15:06:55 START build v1 in /home/user/work/SeforimLibrary (adb91b28)
```
### build_v1.log (tail)
```
Info: (SefariaDirect) Processed 1200/5818 books
Info: (SefariaDirect) Processed 1300/5818 books
Info: (SefariaDirect) Processed 1400/5818 books
Info: (SefariaDirect) Processed 1500/5818 books
Info: (SefariaDirect) Processed 1600/5818 books
Info: (SefariaDirect) Processed 1700/5818 books
Info: (SefariaDirect) Processed 1800/5818 books
Info: (SefariaDirect) Processed 1900/5818 books
Info: (SefariaDirect) Processed 2000/5818 books
Info: (SefariaDirect) Processed 2100/5818 books
Info: (SefariaDirect) Processed 2200/5818 books
Info: (SefariaDirect) Processed 2300/5818 books
Info: (SefariaDirect) Processed 2400/5818 books
Info: (SefariaDirect) Processed 2500/5818 books
Info: (SefariaDirect) Processed 2600/5818 books
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6955        2246          12        7228        9131
Swap:              0           0           0
/dev/vda        252G   23G   47G  33% /
 15:37:11 up 38 min,  0 user,  load average: 3.10, 2.97, 2.59
```
