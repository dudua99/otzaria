# lib16b-seforim — progress log (6805v2 + 6604g + 7240 + 7556 option A; full build + delta)

Resume of prbody/lib16-seforim (died 08:38Z on a usage limit; no build output survived). 7402 dropped (see lib16-seforim 7402/FINDINGS.md).

- 2026-12-16 12:35Z: latest SeforimLibrary release still **v43-20261212161059** (tag → beabce5f, `git ls-remote`). build_provenance.json read.
- 12:36–12:42Z: inputs downloaded from the release pages (`build/dl.sh`), sha256 all match provenance: Sefaria `2026-12-11_03-13-48688316753-1`
  (release_metadata ac034857…11ea, archive c52682b9…4e11); otzaria-library `library-links-48692331114-1-640ae774b3d8` otzaria_latest.zip f8095103…92ff (3980 files);
  ForDB fordb-sha256-50e77d9b…3524; acronymizer 20261208 1175de57…f894; allocator seed v42 buildstate.zst e0d7e1ce…d01a; library_stats.json f47a2ecd….
- Env: JDK Oracle 25.0.1, 4 vCPU / 15 GB + 16 GB swap, `build/local_workarounds.diff` (Android plugin removed, androidx @Stable stub, Maven Central mirror) — identical for v1 and v2.
- 12:43Z: **v1 started** = SeforimLibrary beabce5f (source_commit) + SeforimMagicIndexer a5a0245b + workarounds, allocator seeded with the release's own seed (v42 buildstate), `generateSeforimDb` (full).
- 12:50Z: v2 tree = beabce5f + `git am` 6805v2 (3) + 6604g (2) + 7556 option A (2) — **all applied cleanly** (no 3-way). + workarounds + the 7240 acronymizer.db.
- 12:52Z: patches rebased on the CURRENT `otzaria` head **1ccca151**: 6805, 6604, 7556 each `git am` **cleanly** on its own → `6805/ 6604/ 7556/*.patch`.
- 12:55Z: **7240** rewritten on Otzaria/SeforimAcronymizer `master` b81d29a (= release tag 20261208): test commit (alias_rules_cases.tsv +2, alias_ownership_cases.tsv +3)
  then fix (AliasRules 84 phrase 'קריאת שמע'→'קרש', Acronyms קר"ש / רמב"ם קר"ש linked to book 1272; **no ק"ש added**, it stays קיצור שלחן ערוך's). Both with DCO `Signed-off-by` (the repo's dco.yaml requires it).
  On master: head DB built from data/acronymizer.sql has a `.dump` identical to the released asset 1175de57. Test commit alone: alias_rules --check 2 failures, ownership 2 failures.
  With the fix: --check ok, ownership 53/0, validate-db.sh vs release passed, export-canonical.sh round-trip byte-identical. acronymizer.db rebuilt offline (scripts/build-db.sh): sha256 **cd0de822…b181**
  (identical to the previous run's). diff-db: +2 acronyms, +2 links, +1 alias rule. → `7240/*.patch`.
- 12:55Z: unit tests on the v2 tree started (`:sefariasqlite:jvmTest :otzariasqlite:jvmTest`), concurrently with v1.
- 13:01Z: tests on the v2 tree (beabce5f + 6805 + 6604 + 7556A): `:sefariasqlite:jvmTest` **1272/0**, `:otzariasqlite:jvmTest` **202/0** (SefariaStrayPercentMarkersTest 5/5, SefariaVersionsImportTest 7/7,
  SefariaUnletteredParagraphsTest 2/2, HavroutaSandwichRunsTest 6/6, HavroutaCuratedContinuationsTest 4/4). Release commit beabce5f alone: 1264 + 196 = 1460/0 → the fix tree adds exactly its 14 new tests.
- 13:03–13:05Z: test-only commits on beabce5f (`tests/release_commit_tests.log`): 6805 test commit → SefariaVersionsImportTest **1/7 fails** (edition keeps '%');
  6604 test commit → HavroutaSandwichRunsTest **does not compile** (calls `extendHavroutaSandwichRuns`, added by the fix commit); 7556 test commit → SefariaUnletteredParagraphsTest **1/2 fails**.
- 13:06–13:22Z: on the current `otzaria` head 1ccca151 (`tests/current_head_tests.log`): head alone 1547/0; r6805 `:sefariasqlite:jvmTest` 1273/0; r6604 `:otzariasqlite:jvmTest` 286/0
  (Sandwich 6/6, Curated 4/4, head's HavroutaWordCoverageTest 7/7); r7556 `:sefariasqlite:jvmTest` 1269/0.
- 13:30Z: v1 in `appendOtzariaLines` (Sefaria phase done).

## RESUME 2 (run started 2026-12-16 15:25Z, claim/lib-lib16b) — also covers option ב (former lib7556b) as build v3
- 15:27Z: inputs re-downloaded with `build/dl.sh`, every sha256 = provenance (same as above). Release still v43-20261212161059; `otzaria` head still 1ccca151.
- 15:29Z: trees rebuilt: v1 = beabce5f + workarounds; v2 = beabce5f + `git am` p6805 (3) + p6604 (2) + p7556a (2) — all clean; v3 = beabce5f + `git am` fix-7556-general.patch (2) — clean.
- 15:29Z: **7240 id collision found and fixed**: SeforimAcronymizer PR #140 (dudua99 fix/talmud-bavli-tractate-aliases-7561) uses Acronyms 61641–61689 and BookAcronyms 64922–64970.
  The previous 7240 patch used 61641/61642 and 64922/64923 (collision). Renumbered ABOVE #140: Acronyms **61690, 61691**, BookAcronyms **64971, 64972** (AliasRules 84 unchanged; #140 adds no AliasRules).
  Re-checked: export-canonical round-trip byte-identical, alias_rules --check ok, ownership 53/0, validate-db.sh vs release + standalone passed, diff-db +2 acronyms +2 links +1 rule.
  New acronymizer.db sha256 2b51ddfa…ab4d (used in v2). Trial merge with #140: only a textual (adjacent-line) conflict at the end of the Acronyms/BookAcronyms blocks; the union builds
  (37,835 acronyms / 43,691 links, no PK collision). Whichever PR merges second needs a trivial rebase (keep both blocks, ids sorted). → `7240/*.patch` replaced.
- 15:30Z: **v1 full build started** (`build/pipeline-v123.sh`: v1 full → seed v2 and v3 with v1's FINAL buildstate → v2 and v3 full builds, v3 starting 10 min after v2).
- 16:20Z: disk allowance is the bottleneck (~69 GB incl. a 16 GB swap file that cannot be removed here; each build peaks at ~20 GB with seforium.db + .candidate). Plan changed to serial: v1 → v2 → (compare v1/v2, compress, patch v1→v2, drop v2) → v3 → (compare v1/v3, patch v1→v3).
- 19:08Z: **v1 done** (217 min, BUILD SUCCESSFUL). Sanity vs published v43 `library_stats.json`: books **8394 = 8394**, lines **8,052,626 = 8,052,626** (links 4,470,284 vs 7,109,195: GPU relink not run locally; same on every side).
  5 Sefaria textimages (mishnat_eretz_yisrael_preface) fail with 403 here — same on every side. v1 final buildstate sha256 6a4850b1d0a866d0….
  v1 dump of the 48 Seif+"פסקה" books: 51,085 lines, **37,216** start with a generated "(אות) " (= the v43 count in seif_paragraph_books_v43.tsv).
- 19:08Z: **v2 full build started** (seeded with v1's final buildstate, acronymizer.db 2b51ddfa… with 7240).
- 22:18Z: **v2 done** (189 min). books 8394 / lines 8,052,626 / links 4,470,284 (= v1).
- 22:30Z: **full SQL comparison v1↔v2** (every table, PK join, all columns; `build/cmpdb.py` → `delta/cmp-v1-v2.log`; per-book attribution `build/attrib.py` → `delta/attrib-v1-v2.tsv`). Every changed row attributed:
  - 6805: book 3900 בית יוסף — `line` 119 (charCount), `line_content` 119 (= old text with `(?<=[\[(])%(?=[א-ת])` removed, 119/119, 261 '%'), `version_line` 119 (charCount only, content stays NULL), `book` contentHash.
  - 7556 option A: book 5738 תשובות רש"י — `line` 339 (charCount), `line_content` 339 (= old text minus the leading "(אות) ", 339/339), `book` contentHash, `line_divine_name` 1 row re-keyed (line 7418313 charStart 1346→1342 = the removed 4-char prefix).
  - 6604: `link_range` +15,566 and `link_coverage` +22,507, all on the 38 Gemara→חברותא pairs; per-book counts identical to the 6604g v42 measurement table (e.g. יבמות 1721, שבת 810, ברכות 97). No link row changed.
  - 7240: `book_acronym` +2 (book 301 משנה תורה, הלכות קריאת שמע: קר"ש, רמב"ם קר"ש), `book_alias_rule` +1 (phrase קריאת שמע → קרש).
  - `sqlite_stat1` 7 / `sqlite_stat4` 143 rows: ANALYZE statistics of the changed tables only — not data.
  - Nothing else: 0 differences in every other table (tocEntry, line_toc, link, link_anchor, line_ref, line_dh, line_note, alt_toc_*, categories…). No line id moved (line/line_content: 0 only_v1 / 0 only_v2).
- 22:24Z: worker process restarted (machine kept its files); resumed.
- 22:26–23:04Z: `compressLineContent` on v1 and v2 (19 min each; 8,052,626 line_content + 426,520 version_line + 303,888 line_note frames).
- 23:04–23:12Z: **`producePatchAndVerify` v1→v2: ✅ "Patch apply verified: target hash matches new" (960900f6d52ed862…)**. patch.db 2,174,976 B → 683,445 B zstd (`delta/patch-v1-v2.db.zst`, log `delta/log-patch-v1-v2.log`).
  upserts: book 2, book_acronym 2, line 458, line_content 458, link_range 15,566, link_coverage 22,507, version_line 119, line_divine_name 1; deletes: line_divine_name 1;
  `book_alias_rule` changed → shipped whole as 3 migrations (DROP/CREATE/INSERT of the 84 rules) — that is how the pipeline ships this small table. Same rows as the SQL comparison, nothing else.
- 23:12Z: v2 DB deleted (disk); **v3 full build started** (= beabce5f + fix-7556-general, seeded with v1's final buildstate 6a4850b1…, release acronymizer.db). `build/pipeline4.sh`, log log-v3-full.log.
- 23:14Z: first v3 attempt failed after 1 min — my disk watcher removed `sefaria-extract` too early (matched an `:otzariasqlite` compile task). Export re-downloaded (sha256 ok), watcher now waits for `appendOtzariaLines`; **v3 restarted 23:24Z** from scratch, re-seeded with v1's final buildstate (6a4850b1…).
- 02:18Z: **v3 done** (173 min). books 8394 / lines 8,052,626 / links 4,470,284.
- 02:20–02:30Z: **full comparison v1↔v3**: `cmpdb.py` for every table (`delta/cmp-v1-v3.log`) + `contentcmp.py` for the zstd text columns by decoded text (`delta/content-v1-v3.log`), attribution `delta/attrib-v1-v3.tsv`, per book `optionB/per_book_v1_v3.tsv`, samples `optionB/samples.md`.
  - **51 books** change, not 48: the 48 of seif_paragraph_books_v43.tsv + 3 the rule also matches: דינא דגרמי 3905 (single-level `Seif` leaf "פסקה"), פסקי חלה 3927 (`Seif` with empty heSectionName and English "paragraph", which `readHeSectionNames` maps to "פסקה"), תשובות הרמב"ם - מהדורת בלאו 5732 (second Otzaria book of the same Sefaria index). Sefaria text of all three: 0 segments open with a label.
  - line_content / line (charCount): **37,229** lines = 37,007 lose the generated leading "(אות) " + 222 in רדב"ז ח"ה lose the "(א) " that #6106 inserts after the printed number. 0 other text changes. 102 lines keep a leading label — it is in the source (רדב"ז ח"ה 95 printed responsum numbers, הר"ן 7).
  - version_line 4,660 (editions of the same books: 4,649 charCount only with content NULL on both sides, 11 explicit copies losing the same prefix); line_note 827 (charPos −4/−5 = the removed prefix, body identical); line_divine_name 522/525 re-keyed + 1 span (offsets after the prefix); book contentHash 51.
  - Everything else identical (toc, links, refs, line_dh, alt toc…). **No line id or lineIndex moved; heRef unchanged** (paragraph addresses stay).
- line_divine_name v1↔v3 explained in full: 522→522 rows re-keyed by the removed prefix length (same names, same order), plus 3 new rows in שומר ישראל 7674855–7674857 (span 313 = "יה", kind word-of-its-own) at charStart 0: those lines now start with "יה ה׳ אהיה…" and the detector marks the "יה" it did not mark behind "(ב) ". The 1 "changed" row (כף אחת 7674970 @11) is a PK coincidence of the 5-char shift.
- OPTION_B_SECTION.md written; 7556/PR_BODY.md "## להחלטת המתחזקים" filled with the measured numbers.
