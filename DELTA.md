# DELTA lib7315 (#7315): declared base narrowed to the se'if

SHARED BUILD with lib7317: one v1, one v2 = both fixes. The #7317 rows (alt_toc of 5966/7919: 2 structures, 920 entries, 3,874 line_alt_toc) are listed below too. They are not part of this change.

## Build (shared by lib7315 + lib7317)
- Inputs = release v43-20261212161059 build_provenance.json: SeforimLibrary beabce5f; Sefaria export 2026-12-11_03-13-48688316753-1 (archive sha256 c52682b9…4e11); otzaria library-links-48692331114-1-640ae774b3d8 (zip f8095103…92ff); ForDB fordb-sha256-50e77d9b…3524; acronymizer 20261208 (1175de57…f894); allocator seed v42-20261206004418 buildstate.zst (e0d7e1ce…d01a).
- v1 = beabce5f. v2 = beabce5f + fix/declared-base-per-section-7315 (4 commits) + fix/seifim-undeclared-sa-commentaries-7317 (2 commits), cherry-picked cleanly. Upstream otzaria head is still 1ccca151, and both fork branches sit on it.
- v1: `generateSefariaSqlite` 13 min + `generateSeforimDb` rest 206 min (file-backed, -PinMemoryDb=false).
- v2: full `generateSeforimDb` seeded with v1's FINAL buildstate (as in delta-real-diff-test.yml), 190 min.
- compressLineContent 16 / 18 min; producePatchAndVerify 12 min.
- Machine: 4 cores, 15 GB, about 70 GB disk. Local-only workarounds (not in any branch): Android targets removed and `@Stable` stub (dl.google.com blocked), Maven Central mirror init script, generatorHeap 9g, JDK Temurin 25.0.1, `-x downloadAcronymizer -x downloadLexicalDb` with the pinned acronymizer placed by hand. Sefaria images were not embedded (textimages.sefaria.org blocked); this is identical in v1 and v2.
- Run 1, discarded: v2 was built from the post-Sefaria snapshot of v1 instead of v1's final buildstate. 32 later "Chapters (inherited)" structures then got ids shifted by 2, and producePatchAndVerify refused with "Secondary UNIQUE collision in alt_toc_structure on (bookId,key)". This was a methodology error on my side, not a code issue. Run 2 followed the workflow's seeding. Content was the same in both runs (ID-independent compare: only the two new Seifim structures differ).

## producePatchAndVerify (run 2)
`upserts=8428, deletes=0`, "Patch apply verified: target hash matches new (f33ba2211e4f…b618)". patch.db 872,448 B (zstd 77,265 B).

| table | rows | change | belongs to |
|---|---|---|---|
| upsert_link | 3,632 | baseProvenance 2→0 only (every other column = v1) | #7315 |
| upsert_alt_toc_structure | 2 | new: 2027 (5966 Seifim), 2028 (7919 Seifim) | #7317 |
| upsert_alt_toc_entry | 920 | new: 506 in 2027 (442 leaves), 414 in 2028 (342 leaves) | #7317 |
| upsert_line_alt_toc | 3,874 | new: 2,413 (2027) + 1,461 (2028) | #7317 |
| every other upsert_* / delete_* | 0 | | |

## Full SQL compare (cmpdb.py, every table, v1 vs v2, both compressed)
Only these differ: alt_toc_entry (+920 only_v2), alt_toc_structure (+2 only_v2), line_alt_toc (+3,874 only_v2), link (3,632 changed), plus sqlite_stat1/stat4 (ANALYZE statistics). line, line_content, line_note, toc, tocText, book and the other links: identical. See cmp.log.
### upsert_alt_toc_structure (2)
```
(2027, 5966, 'Seifim', 'Seifim', 'סעיפים')
(2028, 7919, 'Seifim', 'Seifim', 'סעיפים')
```
### upsert_alt_toc_entry (920) — 5 per structure, with text
```
(508981, 2027, None, 43042, 0, 3997742, 1, 1)  חוות דעת חדושים
(508982, 2027, 508981, 3892, 1, 3997745, 0, 1)  סימן סט
(508983, 2027, 508981, 3893, 1, 3997900, 0, 1)  סימן ע
(508984, 2027, 508981, 3894, 1, 3997973, 0, 1)  סימן עא
(508985, 2027, 508981, 3895, 1, 3997994, 0, 1)  סימן עב
(509487, 2028, None, 143087, 0, 9027180, 1, 1)  חוות דעת ביאורים
(509488, 2028, 509487, 3278, 1, 9027185, 0, 1)  סימן א
(509489, 2028, 509487, 3279, 1, 9027192, 0, 1)  סימן ב
(509490, 2028, 509487, 3310, 1, 9027197, 0, 1)  סימן לג
(509491, 2028, 509487, 3313, 1, 9027202, 0, 1)  סימן לו
```
### upsert_line_alt_toc (3874) — 5 per structure
```
(3997742, 2027, 508981)
(3997745, 2027, 508982)
(3997746, 2027, 508982)
(3997747, 2027, 509045)
(3997748, 2027, 509045)
(9027180, 2028, 509487)
(9027183, 2028, 509487)
(9027185, 2028, 509488)
(9027186, 2028, 509488)
(9027187, 2028, 509559)
```
### upsert_link (3632) — 10 samples (v1 baseProvenance -> patch)
```
link 184202: שולחן ערוך, אבן העזר,  קב, ד -> טורי זהב על שולחן ערוך אבן העזר,  קב, ו  baseProvenance 2 -> 0
link 189121: שולחן ערוך, אבן העזר,  קכ, א -> טורי זהב על שולחן ערוך אבן העזר,  קכ, ח  baseProvenance 2 -> 0
link 189223: שולחן ערוך, אבן העזר,  קיד, יב -> באר היטב אבן העזר,  קיד, א  baseProvenance 2 -> 0
link 189422: שולחן ערוך, אבן העזר,  קטו, ה -> באר היטב אבן העזר,  קטו, לב  baseProvenance 2 -> 0
link 190413: שולחן ערוך, אבן העזר,  קיח, ו -> באר היטב אבן העזר,  קיח, יז  baseProvenance 2 -> 0
link 191126: שולחן ערוך, אבן העזר,  קכו, מט -> טורי זהב על שולחן ערוך אבן העזר,  קכו, כא  baseProvenance 2 -> 0
link 191547: שולחן ערוך, אבן העזר,  קכט, יד -> טורי זהב על שולחן ערוך אבן העזר,  קכט, כה  baseProvenance 2 -> 0
link 191584: שולחן ערוך, אבן העזר,  קכט, טז -> טורי זהב על שולחן ערוך אבן העזר,  קכט, יג  baseProvenance 2 -> 0
link 192443: שולחן ערוך, אבן העזר,  קל, ז -> טורי זהב על שולחן ערוך אבן העזר,  קל, ב  baseProvenance 2 -> 0
link 193453: שולחן ערוך, אבן העזר,  יג, יא -> טורי זהב על שולחן ערוך אבן העזר,  יג, ח  baseProvenance 2 -> 0
```

## #7315 analysis
- Synthesize log: ambiguous lines=4079 (lines with a Seifim leaf), resolved=3436, links set to 0=3632. Same numbers in run 1 and run 2.
- The 3,632 links = all 3,628 predicted by wip/lib7315 ana/predict2.py on published v43 + 4 more: 6112341, 6135661, 6420141, 8929627. Each was checked by hand: the kept link is the se'if of the line's Seifim leaf (e.g. רעק"א יו"ד רצז,ג: kept רצז,ה, lowered רצז,מד).
- Lines with >1 declared base (same SA book): v1 4,197 in 62 books (= published v43) -> v2 762 in 27 books. Per book: ambiguous-per-book-v1-v2.tsv. Lowered links per commentary/base: link_per_book.txt.
- Seifim structures unchanged: ID-independent compare (altcmp.py) shows 1,984/1,986 structures identical in content. The 2 that differ are #7317's new ones.
- App path (upstream/dev c9c41a09b, Flutter 3.50.1, probe_7315_all_test.dart over all lines of the 62 books, 236,185 rows): 3,432 labels newly resolved, all to the se'if of the nearest marker (7315_newly_resolved_check.tsv: 3,432 ok / 0 diff); 0 previously-resolved changed; 215,127 unchanged.
  3855: 7452/7454/7456 -> קפט,יז; 7458 -> קפט,יח; 7470 -> קפט,יט. 7468 stays unlinked by design: its leaf 'סעיף יז' was opened by the citation 'לעיל סעיף י"ז', and ס"ק נה belongs to סעיף יט.
  Probe note: the flutter test env has no libzstandard plugin, so line text and inline markers of COMPRESSED DBs are unreadable there. Markers are therefore taken from the v1 probe run before compression; the alt-toc tables are identical between v1 and v2 for these books.
