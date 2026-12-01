# lib-2911 progress (rerun 2, 01.12) — 2026-12-01 09:50:14 UTC

## Notes
- 09:00 UTC rerun 2 started (fresh container). Inputs re-downloaded, sha256 verified: Sefaria 6c6a7adb…, otzaria_latest.zip 7aa72f6b…, ForDB a2500c01…. acronymizer 20261125.72 = still the newest tag of Otzaria/SeforimAcronymizer (so it was the latest when v41 was built), sha256 8eefc174…; lexical v0.5.0.
- 09:18 v1 build started (code adb91b28 + local workarounds).
- 09:21 first v1 attempt failed in 3 min (root build/ dir missing -> SQLITE_CANTOPEN); script fixed (mkdir -p build); v1 restarted 09:22.
- ForDB: re-zip of extracted v41 ForDB with fordb_archive.py reproduces a2500c01 ✔; v2a ForDB (9 files of git diff f4b8978..6965a61, minus README/book_info_identity; book_info.csv offsets +4/+4/+7/+7) = 50a97fab ✔; v2c ForDB (v41 + 3 book_moves rows of patches/6236) = b21c4894 ✔.
- v2a code: adb91b28 + cherry-pick b8c8da21 (clean) + same workarounds.
- v2a Otzaria tree rebuilt: v41 tree (hardlinks) + 128 R100 moves at packaged paths (no missing source, no existing destination) + links renamed for the 2 renamed books that have links files (חידושי הרא״ה על עבודה זרה, חוות דעת חידושים) + SA YD links: 338 path_2 + 338 heRef_2 חוות דעת חדושים -> חידושים + 7f7947a (שפת אמת על כריתות, 1 link) + metadata.json diff (git apply clean) + SourcesBooks.csv 128 rows replaced + files_manifest: 130 keys renamed in place, 4 hashes updated (SA YD links, שפת אמת links, SourcesBooks.csv, metadata.json).

## v1 markers
```
2026-12-01 09:18:22 START sefaria phase (/home/user/work/SeforimLibrary adb91b28, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract)
2026-12-01 09:21:37 FAIL sefaria phase
2026-12-01 09:22:34 START sefaria phase (/home/user/work/SeforimLibrary adb91b28, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract)
```
### current log tail (build_v1.log)
```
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
Info: (SefariaDirect) Processed 2700/5818 books
Info: (SefariaDirect) Processed 2800/5818 books
Info: (SefariaDirect) Processed 2900/5818 books
```
## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        5446        3378          12        7605       10640
Swap:              0           0           0
/dev/vda        252G   21G   49G  30% /
 09:50:14 up 41 min,  0 user,  load average: 1.31, 1.26, 1.15
```
