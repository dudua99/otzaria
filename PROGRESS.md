# heref-space progress — 2026-12-01 16:07:14 UTC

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
Info: (SefariaDirect) Processed 4700/5818 books
Info: (SefariaDirect) Processed 4800/5818 books
Info: (SefariaDirect) Processed 4900/5818 books
Info: (SefariaDirect) Processed 5000/5818 books
Info: (SefariaDirect) Alt-structure name fix: Rif Megillah 'Rif Megillah 7a:4-11b:5' 'הקורא עומד' → 'בני העיר'
Info: (SefariaDirect) Alt-structure name fix: Rif Megillah 'Rif Megillah 11b:6-16b:9' 'בני העיר' → 'הקורא עומד'
Info: (SefariaDirect) Processed 5100/5818 books
Info: (SefariaDirect) Processed 5200/5818 books
Info: (SefariaDirect) Processed 5300/5818 books
Info: (SefariaDirect) Processed 5400/5818 books
Info: (SefariaDirect) Processed 5500/5818 books
Info: (SefariaDirect) Processed 5600/5818 books
Info: (SefariaDirect) Processed 5700/5818 books
Info: (SefariaDirect) Processed 5800/5818 books
Info: (SefariaDirect) Sefaria bounded input: 5818 books, 15 consumer-side reads, one producer + one sequential writer + rendezvous lookahead; source-file admission budget=16 MiB
```
## machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        9288        1819          12        5326        6798
Swap:              0           0           0
/dev/vda        252G   24G   45G  35% /
 16:07:14 up  1:08,  0 user,  load average: 1.14, 1.27, 1.64
```
