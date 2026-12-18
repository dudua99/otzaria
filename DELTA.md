# DELTA lib7617 (#7617) — inline Sefaria `<a data-ref href="/…">` anchors

## Build inputs (all sha256-checked, scripts/dl.sh — the same inputs as prbody/lib7315r)
- SeforimLibrary: v1 = upstream `otzaria` **82a05b19** (head on 17.12); v2 = fork `fix/inline-sefaria-links-7617` **3e9d93c7** (82a05b19 + 6 commits).
- Sefaria export `2026-12-11_03-13-48688316753-1`; otzaria `library-links-48692331114-1-640ae774b3d8`; ForDB `fordb-sha256-d6a67aca…a652`; acronymizer 20261208; allocator seed v43-20261212161059 buildstate.
- v1: full `generateSeforimDb` seeded with the v43 buildstate, 131 min. v2: seeded with v1's FINAL buildstate; run task by task (scripts/stage_v2.sh: the same tasks in the same order as `generateSeforimDb` + its finalizers, each with `-x` of the others, checkpoint after long tasks) because the container rebooted twice during monolithic v2 runs; ~178 min.
- compressLineContent 17 / 18 min; producePatchAndVerify ~6 min. JDK Temurin 25.0.1, `-PinMemoryDb=false`, generatorHeap 9g, 4 cores / 15 GB.
- Local-only workarounds (not in any branch): Android targets removed + `@Stable` stub (dl.google.com blocked), init script dropping google() repos, acronymizer placed by hand, Kotlin daemon killed before the generator runs (first v1 start was OOM-killed). Sefaria images not embedded (textimages.sefaria.org blocked) — identical in v1 and v2.

## producePatchAndVerify (patch.db.zst + manifest kept on the build machine only: it carries library text, so it is not pushed here)
`upserts by table: {book=5, line_content=6403, version_line=5}`, `deletes: {}`. "✅ Patch apply verified: target hash matches new (337471fdaced95d9de16ab18f148c90fd3833ed719547feda7beae9a0c63b876)". patch.db 2,236,416 B, zstd 1,045,125 B.

| table | rows | what |
|---|---|---|
| upsert_line_content | 6,403 | the lines that held Sefaria-ref anchors (below) |
| upsert_version_line | 5 | edition-only anchors: Kaf HaChaim OC, edition "Kol Yaakov References" (versionId 4835), lines 7494019, 7494136–7494139 (refs Kol Yaakov, Orach Chayim 690:1:1, 691:1:1, 691:6:1, 691:21:1, 691:22:1 → all linked) |
| upsert_book | 5 | `contentHash` only, of the 5 books whose text changed (1925, 3188, 3819, 3820, 7502) |
| every other upsert_* / delete_* | 0 | |

## Full SQL compare (cmp.log, every table, v1 vs v2 after compression with the bundled dictionary)
Only `book` 5 changed, `line_content` 6,403 changed, `version_line` 5 changed, plus `sqlite_stat4` ANALYZE samples. `line` (ids, lineIndex, heRef, charCount), `line_toc`, `line_ref`, `line_note`, `link`, `link_anchor`, `tocEntry`, `alt_toc_*`, every other table: identical, same row counts.
Without the version_line part of the fix (first v2 run, commit ba7108d8) the compare showed `version_line` 6,401 changed: the editions kept the raw anchors and stopped inheriting the line (NULL → text). Fixed in 3e9d93c7; now the editions stay NULL (= the line).

## Per book (per_book.tsv; checks by scripts/ana7617.py on the built DBs)
| bookId | book | lines | anchors | linked | stripped |
|---|---|---|---|---|---|
| 7502 | תלמוד עשר הספירות | 6,252 | 6,252 | 6,252 | 0 |
| 3819 | כף החיים על שולחן ערוך אורח חיים | 77 | 77 | 77 | 0 |
| 3820 | כף החיים על שולחן ערוך יורה דעה | 72 | 72 | 58 | 14 |
| 1925 | תוספות על בבא קמא | 1 | 1 | 1 | 0 |
| 3188 | דרשות מהר''ל | 1 | 1 | 0 | 1 |
| total | | 6,403 | 6,403 | 6,388 | 15 |

- How they resolved: TES 3,126 exact refs (answers → their question line) + 3,126 section refs (questions → first line of the answer); Kaf HaChaim via the titleVariant "Kol Yaakov" → Kol Yaakov on Shulchan Arukh; Tosafot BK `22b:2` section → its first line (same book). Edition texts: 6,392 linked / 14 stripped (the same anchors as their lines + the 5 edition-only ones).
- Checks on every changed row: visible text (tags removed) identical v1↔v2; no `data-ref` / `href="/` anchor left; every `otzaria://inline-link` names a title that exists exactly once in `book`, its `index` − 1 is an existing line of that book, and its `ref` equals that line's heRef. 0 problems.
- links.tsv: every link (source line id, source book, target title, 1-based index, target line id). stripped_refs.tsv: the 15 stripped refs (14 × `Kol Yaakov, Yoreh De'ah 282:…` — the imported Kol Yaakov has YD simanim 270–281, 288, 290, 291, no 282; 1 × `Derashat_Shabbat_HaGadol`, not a title or titleVariant of an imported book).
- The importer log agrees: `Inline Sefaria ref anchors: 6403 in 6403 lines, 6406 in 6406 edition lines; 6393 of 6408 refs resolve` and `6388 linked, 15 stripped (per book: 1925=1/0, 3188=0/1, 3819=77/0, 3820=58/14, 7502=6252/0); editions: 6392 linked, 14 stripped`.
- Not in the library: Mishnat Eretz Yisrael on Pirkei Avot (21 anchors in the export) is not imported, so nothing changes there.
