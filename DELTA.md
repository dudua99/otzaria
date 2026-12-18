# lib7611 — delta v1 → v2 (Otzaria/otzaria#7611, option ב)

Inputs (all sha256-checked, identical to prbody/lib7315r dl.sh): Sefaria export `2026-12-11_03-13-48688316753-1`, otzaria `library-links-48692331114-1-640ae774b3d8`, ForDB `fordb-sha256-d6a67aca…a652`, acronymizer 20261208, seed = v43 buildstate.
- v1 = Otzaria/SeforimLibrary `otzaria` 7d8ebd84, full build seeded with the v43 buildstate (218 min).
- v2 = dudua99/SeforimLibrary `fix/boaz-sequential-labels-7611` 5d19027d, full build seeded with v1's FINAL buildstate (198 min).
- compressLineContent on both (23 + 23 min), producePatchAndVerify (7.5 min).

## producePatchAndVerify
- upserts=3051: link_anchor 1483, alt_toc_entry 1462, alt_toc_structure 58, line_alt_toc 48
- deletes=13: tocText 11, alt_toc_entry 2
- Patch apply verified: target hash matches new (84e149fc3959ebf939af9358131898bbadd2488f91880fccbb5bf458d4d43098); patch.db 704,512 B (0.0% of new DB), zstd 41,780 B.

## Full SQL compare (cmpdb.py, plain DBs before compression; cmp.log)
| table | v1 → v2 rows | only v1 | only v2 | changed | books |
|---|---|---|---|---|---|
| link_anchor | 520,105 → 521,588 | 0 | 1,483 | 0 | all on Yachin→Boaz COMMENTARY links, side 0, charEnd NULL, 58 Boaz books |
| alt_toc_entry | 484,893 → 484,906 | 2 | 15 | 1,447 | Boaz only (58 books) |
| alt_toc_structure | 1,986 → 1,986 | 0 | 0 | 58 | Boaz only: heTitle "אותיות ביכין" → "אותיות" |
| line_alt_toc | 2,657,806 → 2,657,808 | 0 | 2 | 46 | Boaz only (6 books) |
| tocText | 255,690 → 255,679 | 11 | 0 | 0 | the 11 two-letter labels no longer used ("כז, ל", "יד, לה", "כה, כח", "יג, כה", "לג, לז", "צ, צו", "כד, לה", "י, יא", "לא, צז", "כא, כז", "ב, ד") |
| sqlite_stat1 / sqlite_stat4 | — | 11 / 351 | 11 / 351 | — | ANALYZE statistics only |
| every other table (line, line_content, link, toc, book, line_note, …) | identical | 0 | 0 | 0 | — |

Every changed alt_toc_entry / alt_toc_structure / line_alt_toc row belongs to a "בועז על משנה *" book (attr.py). alt_toc_entry: 1484 − 1472 = 12 new leaves (notes that had no Yachin link) + 1 new chapter container (Bikkurim פרק ג, whose notes were all unlinked) = +13 = 15 − 2; the other id moves are the path-based stable ids of the re-labelled leaves. line_alt_toc: the lines of the newly labelled notes now map to their own leaf.

## Checks on v2 (ana7611.out)
- Boaz Seifim leaves 1,472 → 1,484 = every Boaz note with a "chapter, note" heRef (1,484); leaf label ≠ heRef tail: 0.
- Yachin→Boaz COMMENTARY links: 1,483, anchored 1,483 (all side 0, label = Boaz heRef tail for all, charStart = the Yachin line's charCount for all — i.e. after the last visible char).
- Notes with 2 anchors (two Yachin comments): 11. Notes with anchors: 1,472. Yachin lines with more than one Boaz anchor: 42 (e.g. Ohalot 1:6 carries ב, ג, ד, ה).
- The 43 Sefaria rows linking a Boaz note to a Yachin comment of ANOTHER chapter are stored as Boaz→Yachin REFERENCE links: untouched, no anchor ("links to another chapter skipped=0" in the stage log).
- Stage log v1: `Boaz books=58 leaves=1472, Yachin books=63 leaves=4179`; v2: `Boaz books=58 leaves=1484, Yachin books=63 leaves=4179, Yachin anchors=1483 (links to another chapter skipped=0)`.
- Yachin "משניות" structure unchanged (4,179 leaves in both).

## Samples (chapter א of 5 tractates; full rows in samples_ch1.tsv)
| tractate | v1 labels | v2 labels | Yachin anchors (Yachin comment → label) |
|---|---|---|---|
| ברכות | ה, כד, כה | א, ב, ג | ה→א, כד→ב, כה→ג |
| שבת | ה, ח, ח, —, לא, —, מב, ע | א … ח | ה→א, ח→ב+ג, לא→ה, מב→ז, ע→ח (ד, ו have no Yachin link: label only) |
| כלים | יד, טו, יז, יח, כ, לב, מג, מז, נא | א … ט | יד→א, טו→ב, יז→ג, יח→ד, כ→ה, לב→ו, מג→ז, מז→ח, נא→ט |
| אהלות | ה, ו, ו, ו, ו, י, יד, כ, כא, כב, כח, לז, לח, מז, נט | א … טו | ה→א, ו→ב+ג+ד+ה, י→ו, יד→ז, כ→ח, כא→ט, כב→י, כח→יא, לז→יב, לח→יג, מז→יד, נט→טו |
| קינים | לב | א | לב→א |
