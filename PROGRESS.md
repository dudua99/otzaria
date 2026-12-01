# lib-2911 progress (rerun 3, 01.12 evening) — 2026-12-01 19:19:55 UTC

## Notes
- 18:43 UTC rerun 3 started (fresh container; nothing of the 01.12 09:00 run survived). Inputs re-downloaded, sha256 verified: Sefaria 6c6a7adb…, otzaria_latest.zip 7aa72f6b…, ForDB a2500c01…. acronymizer 20261125.72 sha256 8eefc174… (tag 20261201 appeared only on 01.12, so 20261125.72 was the latest when v41 was built 26.11); lexical v0.5.0.
- ForDB re-zip of extracted v41 = a2500c01 ✔; v2a ForDB = 50a97fab ✔ (book_info.csv offsets +4/+4/+7/+7); v2c ForDB = b21c4894 ✔.
- v2a code: worktree adb91b28 + cherry-pick b8c8da21 (clean) + same local workarounds.
- 18:49 pipeline started detached (v1 -> compress v1 -> v2a -> compress -> patch -> v2c -> compress -> patch).
- 19:05 v2a Otzaria tree rebuilt (scripts/prep_v2a.py): v41 tree (hardlinks; edited files written as new inodes, v1 tree verified intact) + 128 R100 moves at packaged paths (all sources present, no destination existed) + links files renamed for the 2 renamed books that have them + SA YD links 338 path_2 + 338 heRef_2 חדושים->חידושים (what .github/scripts/fordb_book_renames.py does to packaged links; the repo file at 6965a61 still has the old name) + 7f7947a diff on שפת אמת על כריתות_links.json + metadata.json diff (4 titles) + SourcesBooks.csv 128 rows (CRLF kept) + files_manifest: 130 keys renamed in place, 4 hashes updated. Same as the 01.12 morning run.

## Pipeline markers
```
2026-12-01 18:49:36 v1 build
-- v1
2026-12-01 18:49:36 START sefaria phase (/home/user/work/SeforimLibrary adb91b28, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract, seed -)
```
### current log tail (build_v1.log)
```
Info: (SefariaDirect) Processed 3000/5818 books
Info: (SefariaDirect) Processed 3100/5818 books
Info: (SefariaDirect) Processed 3200/5818 books
Info: (SefariaDirect) Processed 3300/5818 books
Info: (SefariaDirect) Processed 3400/5818 books
Info: (SefariaDirect) Processed 3500/5818 books
Info: (SefariaDirect) Processed 3600/5818 books
Info: (SefariaDirect) Processed 3700/5818 books
Info: (SefariaDirect) Processed 3800/5818 books
Info: (SefariaDirect) Processed 3900/5818 books
Info: (SefariaDirect) Processed 4000/5818 books
Info: (SefariaDirect) Processed 4100/5818 books
Info: (SefariaDirect) Processed 4200/5818 books
Info: (SefariaDirect) Processed 4300/5818 books
Info: (SefariaDirect) Processed 4400/5818 books
```
## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        5602        1737          12        9090       10485
Swap:              0           0           0
/dev/vda        252G   23G   47G  33% /
 19:19:55 up 36 min,  0 user,  load average: 1.30, 1.23, 1.14
```
