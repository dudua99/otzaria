# Library round 29.11 — progress
updated: 2026-11-29 12:44:53 UTC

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
Warn: (SefariaDirect) Image download attempt 2/3 failed (IOException: Tunnel failed, got: 403); retrying in 6000 ms: https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_5_2.png
Warn: (SefariaDirect) Image download attempt 1/3 failed (IOException: Tunnel failed, got: 403); retrying in 2000 ms: https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_1.png
Warn: (SefariaDirect) Image download attempt 1/3 failed (IOException: Tunnel failed, got: 403); retrying in 2000 ms: https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_2.png
Warn: (SefariaDirect) Image download attempt 2/3 failed (IOException: Tunnel failed, got: 403); retrying in 6000 ms: https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_1.png
Warn: (SefariaDirect) Image download attempt 2/3 failed (IOException: Tunnel failed, got: 403); retrying in 6000 ms: https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_2.png
Info: (SefariaDirect) Embedder: report written to /home/user/work/sl/generator/sefariasqlite/build/sefaria/image-embed-report.json
Info: (SefariaDirect) Embedder: cached=417 (fromBundle=417, fromDiskCache=0, downloaded=0, failed=5) of 422
Warn: (SefariaDirect) Embedder: not embedded (IOException: Tunnel failed, got: 403): https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_1.png
Warn: (SefariaDirect) Embedder: not embedded (IOException: Tunnel failed, got: 403): https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_2_2.png
Warn: (SefariaDirect) Embedder: not embedded (IOException: Tunnel failed, got: 403): https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_4_2.png
Warn: (SefariaDirect) Embedder: not embedded (IOException: Tunnel failed, got: 403): https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_5_2.png
Warn: (SefariaDirect) Embedder: not embedded (IOException: Tunnel failed, got: 403): https://textimages.sefaria.org/mishnat_eretz_yisrael_preface/figure_7_1.png
Info: (SefariaDirect) Scanning 6220 Sefaria merged.json files in legacy discovery order
Info: (SefariaDirect) Reading pinned ForDB archive /home/user/work/in/fordb/fordb_latest.zip (sha256=a2500c01df616af2dd107963ffb752fefa7f5d50d96653fb2e35a4174ec52097)
Info: (SefariaDirect) sefaria_author_changes.csv: 363 author rename(s)
Info: (SefariaDirect) Loaded blacklists: authors=42, bookTitles=233, bookPaths=0
Info: (SefariaDirect) Alt-structure name fix: Rif Megillah 'Rif Megillah 7a:4-11b:5' 'הקורא עומד' → 'בני העיר'
Info: (SefariaDirect) Alt-structure name fix: Rif Megillah 'Rif Megillah 11b:6-16b:9' 'בני העיר' → 'הקורא עומד'
Info: (SefariaDirect) Discovered 5818 importable Sefaria books
Info: (SefariaDirect) Skipped 402 books by blacklist (books=87, authors=357)
Info: (SefariaDirect) Book blacklist examples: [שו"ת במראה הבזק חלק שני, שו"ת במראה הבזק חלק עשירי, משפטי עוזיאל, מהר"י ברונא, בפרדס החסידות והקב�
Info: (SefariaDirect) Author blacklist examples: [שו"ת במראה הבזק חלק שביעי (כולל ארץ חמדה של הרב שאול ישראלי), שו"ת במראה הבזק חלק תשיעי (כולל ארץ
Info: (SefariaDirect) Applied priority ordering for 385/386 entries
Warn: (SefariaDirect) Priority entries not found in Sefaria export (first 5): [מדרש/אגדה/פר אחד על פרקי דרבי אליעזר]
Info: (SefariaDirect) Inserting books and lines...
Info: (SefariaDirect) Processed 100/5818 books
Info: (SefariaDirect) Processed 200/5818 books
Info: (SefariaDirect) Processed 300/5818 books
Info: (SefariaDirect) Processed 400/5818 books
Info: (SefariaDirect) Processed 500/5818 books
```

## Machine
```
               total        used        free      shared  buff/cache   available
Mem:           16087        4941        3243          12        8245       11145
/dev/vda        252G   22G   48G  32% /
 12:44:53 up 34 min,  0 user,  load average: 1.19, 1.50, 1.42
```
