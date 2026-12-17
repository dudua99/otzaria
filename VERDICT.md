READY
lib7315r-qa — independent QA of dudua99/SeforimLibrary `fix/declared-base-per-section-7315r2` @ fa5f5523 (Otzaria/otzaria#7315), result prbody/lib7315r @ 0d9334da.
Use the corrected `PR_BODY.md` in this branch (2 lines changed, see PR_BODY.diff), not the one on prbody/lib7315r.

## 1. Upstream
- Upstream `otzaria` moved: 616a2ab9 → **82a05b19** (14 commits: #231 Or HaChaim editorial words, #233 Beit Yosef stray '%', #234 Havrouta sandwich runs, #235 Teshuvot Rashi paragraph letters).
- None of them touches the 3 files of the change (DeclaredBaseSeifNarrowing.kt, SynthesizeSeifimAltTocPostProcess.kt, the test) or this phase. They do not touch SefariaLinksImporter, base_text corrections, BookBaseTexts or build.gradle.kts either (0 files overlap). Havrouta links are written with the default provenance 0. Beit Yosef is a Tur commentary, and the narrowing reads only `שולחן ערוך%` bases.
- The 5 commits cherry-pick cleanly onto 82a05b19 (local scratch, not pushed). `:sefariasqlite:jvmTest` there: **1,334 passed / 0 failed / 0 skipped** (1,322 + 12 new upstream tests).
- GitHub should show the PR from fa5f5523 as mergeable without conflicts. If the coordinator prefers a branch on the newest head, a plain cherry-pick works (new branch name; never force-push).
- The delta was built on 616a2ab9. The 4 new PRs cannot move these 3,632 rows (see above), so it still describes the change.

## 2. Tests (JDK Temurin 25.0.1, local Android-removal workaround from prbody/lib7315r local_workarounds.diff + an init script that drops dl.google.com repos; nothing committed)
- fa5f5523: `:sefariasqlite:jvmTest` = **1,322 passed / 0 failed / 0 skipped**, 172 classes, DeclaredBaseSeifNarrowingTest 13/13. Matches the fix job.
- a60cc294 (test only): compileTestKotlinJvm FAILS (unresolved `DeclaredBaseLink`, `linksOutsideSeif`). 178203a5: 8/8 pass.
- 1b331476 (test only): compileTestKotlinJvm FAILS (no parameter `baseBookId` / `firstLineIndex` / `lastLineIndex`; DeclaredBaseLink still has 3 params). 58047717: 11/11 pass. fa5f5523 adds 2 tests: 13/13.
- Nit (not blocking): both "fails before the fix" runs are compile failures against the missing API, not assertion failures. This is acceptable for a new API, but it does not prove behaviourally that the ranged and citation-opened cases broke under 178203a5.
- Commits: author/committer dudua99 <99@9900.co.il>, no Co-Authored-By / AI lines.

## 3. Code review (DeclaredBaseSeifNarrowing.kt, SynthesizeSeifimAltTocPostProcess.kt)
- Touches only prov-2 links. `readDeclaredBaseLinks` selects `baseProvenance = 2 AND c.name = 'COMMENTARY' AND source title LIKE 'שולחן ערוך%'`. The only write is `UPDATE link SET baseProvenance = 0 WHERE id = ? AND baseProvenance = 2`, so prov 0/1 links can never be written, and only 2→0 is possible.
- No change to lines, text or structures. It only reads `line`/`line_content`, `alt_toc_entry`, `line_alt_toc` and `link_range`. No link is inserted or deleted, and no id is allocated.
- Deterministic: structures are ORDER BY bookId, links are sorted (lineIndex, id), and the demoted ids are sorted. HashMaps are used only for lookups. `line_alt_toc` has PK (lineId, structureId), so `readLineEntries` gives one entry per line. The UPDATE runs in one transaction, with rollback on failure.
- Conservative: returns null (no change) when there is no leaf, the leaf is not a se'if, the base side is ranged, the leaf was opened by a citation, or the number of inside base lines is not exactly 1. A target-ranged link is lowered only if it is outside on every line it covers. A second run is a no-op.
- Phase order: it is called inside `synthesizeSeifimAltToc` right after the Seifim leaves are written, on the same connection. synthesizeSeifimAltToc `mustRunAfter` seedAllMetadata (#225 `book_base_text`), appendOtzaria, generateHavroutaLinks, seedBookNotices and buildLineNoteIndex. The later alt-TOC writers (SimanNames, inheritChapters, InlineMarker, GemaraDaf, TiferetYisrael) write no prov-2 links. TiferetYisrael's own Seifim (Boaz) has no Shulchan Aruch base.
- Minor observation: when a leaf has no "סימן" parent, `simanAbove` = null and the se'if number is matched in any siman. If the matches fall in two simanim, the rule still leaves the line alone (inside != 1), so this is safe.

## 4. Delta
- patch.db.zst (sha256 b5072557…) decompressed: **upsert_link 3,632, every other upsert_* / delete_* table 0**. All 3,632 rows have baseProvenance 0, across 57 target books and 3,435 target lines, from 4 source books. This matches link_per_book.tsv (sum of links 3,632, sum of lines 3,435, 57 rows). The manifest has from/to content hashes only. The table counts come from patch.db itself plus pipeline_summary.txt (`upserts by table: {link=3632}`, `deletes by table: {}`, verify hash 29ff55d2…).
- Spot-check of 20 random rows (seed 7315, `spot20.txt`) against the PUBLIC v43 release DB (`seforim-schema7.db.zst`, 2 parts, sha256 a571e895… = manifest):
  - All 20 link ids exist in v43 with the same source/target/line/type and baseProvenance 2.
  - In every case the lowered link's base se'if differs from the commentary line's Seifim leaf (same siman), and exactly one other COMMENTARY prov-2 link on that line, whose base is the leaf's se'if, stays 2.
  - Books covered: 3808, 3813, 3814, 3815, 3828, 3839, 3841, 3842, 3853, 3855, 3856, 3866.
- 3855 on v43 + patch (`b3855_v43_vs_patch.txt`):
  - 7452 יז 2 / יח 2→0; 7454 יז 2 / יח 2→0; 7456 יז 2 / כו 2→0; 7458 יח 2 (6598962) / כה 2→0 (6599686); 7470 יט 2 / כא 2→0.
  - 7468: leaf "סעיף יז", links יז + יט both stay 2 (citation-opened leaf, left unlinked by design).
  - This is the same as the VERDICT of lib7315r and makes sense.
- Finding (fixed in this PR_BODY.md): "118 בספרים בלי מבנה Seifim" is wrong. In ambiguous-per-book-v1-v2.tsv the 5 books with 0 links changed (3816 76, 3862 46, 3867 19, 3827 14, 3859 2) sum to **157**, and none of them has a Seifim structure in the v43 release DB. No subset of them sums to 118. The other 605 of the 762 are in the 22 narrowed books, where the rule leaves those lines alone by design.

## 5. PR_BODY.md
- Hebrew, first line `TITLE: …`, ends `Refs Otzaria/otzaria#7315`, no AI attribution.
- #7317 appears exactly once, in the one allowed sentence (shared v43 build, superseded by #225, disjoint rows).
- Numbers checked against the TSVs and the patch: 4,197/62 → 762/27; 3,632; 57; 3,435; 1,322/0/0; מגן אברהם 525, אליה רבה 449, ש"ך יו"ד 377.
- Two corrections applied here (PR_BODY.diff):
  - "616a2ab9 (הראש הנוכחי)" is stale. It now says that 616a2ab9 is the base, names #231/#233/#234/#235, and gives the clean cherry-pick and 1,334/0/0.
  - 118 → "157 ב-5 ספרים".

## Not done
- No rebuild (none of checks 1–4 failed).
- The app-path check was not re-run (no Flutter here). It is inherited from lib7315, on the same link ids.
- Nothing was pushed to dudua99/SeforimLibrary: this session has read-only access there, and a scratch branch was not needed.
