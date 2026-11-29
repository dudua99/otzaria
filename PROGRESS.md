# Library round 29.11 — progress
updated: 2026-11-29 13:14:56 UTC

## Steps
```
2026-11-29 12:14:49 setup: inputs downloading, JDK/acronymizer(20261125.72)/lexical(v0.5.0) ready
2026-11-29 12:28:46 [v1] start (code 2e13d6bc, fordb a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097, otz /home/user/work/in/otzaria-extract, seed none, from sefaria)
```

## Notes
- v2a code: SeforimLibrary adb91b28 + cherry-pick b8c8da21 (applied cleanly) -> local 4a74c9fb (+workarounds)
- v2a ForDB: v41 ForDB + git diff f4b89786..6965a61a -- ForDB (minus README.md, book_info_identity.json); all 9 files applied with git apply, no hand edits; book_info.csv hunks at offsets +4/+4/+7/+7 -> sha256 50a97fab18a2b2ddc4d605b1b764b1a1bcd9e6479d879c16c8c79495882602f4
- v41 ForDB re-zip with fordb_archive.py reproduces a2500c01 ✔
- v2a Otzaria tree: v41 tree (hardlinked copy) + 128 R100 moves at packaged paths (all sources present, no destination existed) + metadata.json diff (git apply, clean) + SourcesBooks.csv: 128 rows replaced by hand (main re-sorted the file since f4b89786, the diff does not apply textually) + links: autofix (2 renames + SA YD path_2/heRef_2) + 7f7947a9 (שפת אמת על כריתות) + files_manifest 128 book keys + 2 links keys moved, 2 hashes updated

## Current build log (last 30 lines)
```
/home/user/work/logs/build_v1.log
Info: (SefariaDirect) Processed 2900/5818 books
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
Info: (SefariaDirect) Processed 4500/5818 books
Info: (SefariaDirect) Processed 4600/5818 books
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
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        6620        1902          12        7907        9466
/dev/vda        252G   24G   46G  35% /
 13:14:56 up  1:04,  0 user,  load average: 1.48, 1.29, 1.28
```
