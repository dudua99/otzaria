# DELTA lib7315r (#7315) — rebuilt on upstream otzaria 616a2ab9, newest inputs

## Build inputs (all sha256-checked, dl.sh)
- SeforimLibrary: v1 = upstream `otzaria` **616a2ab9** (still the head on 17.12); v2 = fork `fix/declared-base-per-section-7315r2` **fa5f5523** (616a2ab9 + 4 cherry-picked commits of 88bd3a37 + 1 test commit).
- Sefaria export `2026-12-11_03-13-48688316753-1` (archive sha256 c52682b9…4e11); otzaria `library-links-48692331114-1-640ae774b3d8` (zip f8095103…92ff); ForDB `fordb-sha256-d6a67aca…a652` (otzaria-library 45bef9c, contains `book_base_texts.csv`, so #225 is active); acronymizer 20261208 (1175de57…f894); allocator seed = v43-20261212161059 `seforim.db.buildstate.zst` (a9b58b3d…97e9).
- v1: full `generateSeforimDb` seeded with the v43 buildstate, 181 min. v2: full `generateSeforimDb` seeded with v1's FINAL buildstate (as in delta-real-diff-test.yml), 178 min (one earlier v2 attempt was OOM-killed in the Sefaria phase because I ran a concurrent sqlite query; restarted from scratch with generatorHeap 9g).
- compressLineContent 18 / 20 min; producePatchAndVerify 6 min. `-PinMemoryDb=false`, JDK Temurin 25.0.1, 4 cores / 15 GB.
- Local-only workarounds (not in any branch): `local_workarounds.diff` (Android targets removed, `@Stable` stub; dl.google.com blocked), Maven Central mirror init script, acronymizer placed by hand (`-x downloadAcronymizer -x downloadLexicalDb`). Sefaria images not embedded (textimages.sefaria.org blocked) — identical in v1 and v2.

## producePatchAndVerify
`upserts: link=3632, every other table 0; deletes: all 0`. "Patch apply verified: target hash matches new (29ff55d2ce62…e0c3)". patch.db 720,896 B, zstd 43,120 B (`patch.db.zst`, manifest beside it).

| table | rows | change |
|---|---|---|
| upsert_link | 3,632 | baseProvenance 2→0 only; every other column equal to v1 (checked on all 3,632) |
| every other upsert_* / delete_* | 0 | |

## Full SQL compare (cmpdb.py, every table, v1 vs v2 before compression) — `cmp.log`
Only `link` differs (3,632 changed rows, 0 added, 0 removed), plus `sqlite_stat4` (ANALYZE samples). line, line_content, line_note, toc, alt_toc_*, line_alt_toc, link_range, book_base_text and all other tables: identical.

## Per book (`link_per_book.tsv`, `ambiguous-per-book-v1-v2.tsv`, from ana.py)
- 3,632 links in **57** SA commentaries, **3,435** commentary lines; all from a `שולחן ערוך` base (OC 15 books, YD 17, EH 9, CM 16).
- Paragraphs with more than one declared base from the same SA book: **4,197 in 62 books → 762 in 27 books**.
- Generator log: `Declared bases narrowed to the se'if: ambiguous lines=4079 resolved=3436 links set to 0=3632`.
- **Identical to the v43 shared build (prbody/lib7315)**: same totals, and per book the same ambiguous_v1 / ambiguous_v2 / links-changed / lines for all 62 + 57 rows (only diff: book 3832's title is now spelled `חידושי הלכות נדה…` in the newer inputs). Even the link ids are the same (seeded allocator).

## Interplay checks on the built DBs
- #225: 5966 חוות דעת חדושים and 7919 חוות דעת ביאורים have `book_base_text` → 383 and now get a Seifim structure (506 / 414 entries) in BOTH v1 and v2. Their links from 383 are all baseProvenance 0 (1,181 / 697) in both, and none is in the delta.
- #6029: 3842 ט"ז חו"מ has 316 prov-2 links from the Tur (380) in v1 and in v2 (unchanged) and 1,564 from SA CM; the narrowing lowered 187 SA links on 178 lines, the same as in v43 (the Tur links do not break the Seifim gate).
- ש"ך יו"ד 3855 (v1→v2): 7452 קפט,יז 2→2 / יח 2→0; 7454 יז 2 / יח 2→0; 7456 יז 2 / כו 2→0; 7458 יח 2 / כה 2→0 (ids 6598962 / 6599686); 7468 יז and יט both stay 2 (citation-opened leaf, by design); 7470 יט 2 / כא 2→0.
