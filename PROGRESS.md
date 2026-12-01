# lib-2911 progress (rerun 2, 01.12) — 2026-12-01 10:20:16 UTC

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
Info: (SefariaDirect) Version Hebrew titles: rows=204, applied=197, unmatched=3, versionsRetitled=1667
Info: (SefariaDirect) Applying default commentators for 266 base books
Info: (SefariaDirect) Inserted 724 default commentator rows
Info: (SefariaDirect) Applying default targumim for 5 base books
Info: (SefariaDirect) Inserted 5 default targum rows
Info: (SefariaDirect) Resolved base-text keys for 4917 books (5426 declared, 20 inferred hits; 5426 book_base_text rows)
Info: (SefariaDirect) Primary-base inference for empty-base dependants: assigned 270 base edges across 20 books
Info: (SefariaDirect) Declared-family base completion: added 4 base edges across 2 books
Info: (SefariaDirect) Link-density chaining: added 142 sibling base edges across 119 books (threshold 0.8; 20 of them from the per-work aggregate; 41 using sparse shared bases; 56 siblings skipped bec
Info: (SefariaDirect) Primary-base density edges: 6 demotion-exempt edges across 5 books (threshold 0.8)
Info: (SefariaDirect) Processing links (834360 heading lines will be excluded from link targets)...
Info: (SefariaDirect) Skipping Sefaria aggregate summary file: links_by_book.csv
Info: (SefariaDirect) Skipping Sefaria aggregate summary file: links_by_book_without_commentary.csv
Info: (SefariaDirect) Processing 18 link files...
Info: (SefariaDirect) Daf-alignment pre-scan: 1208 pairs with typed daf-daf rows, 1130 aligned (blank-row daf gate ON), 78 exempt
```
## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        9739        1295          12        5418        6347
Swap:              0           0           0
/dev/vda        252G   24G   46G  34% /
 10:20:16 up  1:11,  0 user,  load average: 5.39, 3.66, 2.19
```
