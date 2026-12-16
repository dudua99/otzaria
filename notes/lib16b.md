# lib16b — SeforimLibrary/SeforimAcronymizer fixes 6805v2 + 6604g + 7240 + 7556 option A, PLUS the option ב measurement (was lib7556b), with full build + delta

OWNER APPROVED library PRs for these. YOU only prepare: no PRs/issues/comments anywhere, no push to any Otzaria/* repo, never force-push, no AI attribution. Git identity dudua99 / 99@9900.co.il, commit.gpgsign false.

HISTORY: run 1 (prbody/lib16-seforim) died 08:38Z, run 2 (prbody/lib16b-seforim, unit tests only) died 14:37Z, and the separate option ב run (prbody/lib7556b, only analysis/RADBAZ_6106.md) died 14:42Z. All of them hit usage limits, and no build output survived. Read what they pushed FIRST, and reuse every patch, analysis and test result. Do not redo work that is already pushed. Fetch with `git fetch origin 'refs/heads/prbody/*:refs/remotes/w/prbody/*'`.

## Changes (fix build v2)
1. #6805 (Otzaria/SeforimLibrary, branch `otzaria`): w/prbody/lib6805v2-fix:fix-6805-v2.patch (3 commits). QA: w/prbody/lib6805v2-qa.
2. #6604 (SeforimLibrary): w/prbody/6604g-fix:6604g.patch (2 commits). QA: w/prbody/6604g-qa. Run `:otzariasqlite:jvmTest`, including HavroutaSandwichRunsTest and HavroutaCuratedContinuationsTest.
3. #7240 (Otzaria/SeforimAcronymizer, branch `master`, DCO sign-off: `git commit -s`).
   - Test commit first: alias_rules_cases.tsv + alias_ownership_cases.tsv.
   - Fix: AliasRules phrase 'קריאת שמע' → 'קרש'; literal קר"ש and רמב"ם קר"ש for book 1272, via export-canonical.sh. Do NOT add ק"ש.
   - Run --check and validate-db.sh, rebuild acronymizer.db offline with scripts/build-db.sh, and use it in v2.
   - IMPORTANT: SeforimAcronymizer PR #140 (fix/talmud-bavli-tractate-aliases-7561) is open and adds rows. Number any NEW Books/Acronyms ids ABOVE the ids that #140 uses (read its diff on dudua99/SeforimAcronymizer), so the two PRs do not collide.
4. #7556 option A (SeforimLibrary): w/prbody/7556a-fix:fix-7556-narrow.patch. Test commit d76ab706, then fix b7d98b4c, on `otzaria` 1ccca151. No '(א)' letter prefixes inside תשובות רש"י (book 5738), 339 lines, line ids unchanged.
#7402 is DROPPED. Do not include it.

## Option ב measurement (v3)
v3 = v1 + option ב ONLY: w/prbody/7556a-fix:fix-7556-general.patch (test 32a61b21, then fix b5322d26). It covers the 48 Seif+"פסקה" responsa books, about 36,600 lines (see seif_paragraph_books_v43.tsv). Seed v3 with v1's FINAL buildstate, the same way as v2. Run delta v1→v3 and a full table comparison.
- Per book (all 48): lines changed; before/after samples for 5 books, including תשובות רש"י and שו"ת רדב"ז.
- Confirm that line ids do not move.
- List every row change that option ב does not explain.
- The 14 רדב"ז tests from #6106 that fail with option ב: continue from w/prbody/lib7556b:analysis/RADBAZ_6106.md.
- Check 10 random books of the 48 against the Sefaria text: are the letters absent in the source?
Output: OPTION_B_SECTION.md, a short Hebrew section for the 7556 PR that compares option א (339 lines) with option ב, using measured numbers.

## Build (procedure that WORKED: w/prbody/6805-library-delta stageC/run.sh + local_workarounds.diff; also w/prbody/lib16-seforim/build/)
- v1 = the exact inputs of release v43-20261212161059 (build_provenance.json), plus local workarounds (Android plugin removed, androidx Stable stub, 16 GB swap).
- v2 = v1 + changes 1–4. v3 = v1 + option ב. Seed both with v1's FINAL seforim.db.buildstate. Run v2 and v3 one after the other, or concurrently if memory allows (~4 cores / 15 GB).
- Then: compressLineContent, producePatchAndVerify v1→v2 and v1→v3, and a full SQL comparison of every table (PK join, all columns).
- Attribute every changed row to exactly one change:
  - 6805: בית יוסף lines;
  - 6604: Havruta link_coverage/link_range;
  - 7240: alias rows;
  - 7556: the 339 lines of 5738 + its contentHash.
- Any change you cannot attribute: investigate it, and if it stays unexplained, mark that change NOT READY.

## Output: prbody/lib16b-seforim (append normal commits, never force-push)
- VERDICT.md, first line e.g. `6805 READY | 6604 READY | 7240 READY | 7556 READY | 7556B MEASURED`.
- PROGRESS.md.
- One folder per change: 6805/, 6604/, 7240/, 7556/. Each holds the final patch (`git format-patch` against the CURRENT head of the target repo's default branch; say whether it applied cleanly), DELTA.md and PR_BODY.md.
  - PR_BODY.md: Hebrew, style of merged Otzaria/SeforimLibrary#207 / #155. `TITLE: ...` at the top and `Refs Otzaria/otzaria#<N>` at the end.
  - 7556/PR_BODY.md: has a section '## להחלטת המתחזקים' with the option ב numbers.
- OPTION_B_SECTION.md + the per-book TSV.

RESUMABLE (LIB_BUILD.md): claim `claim/lib-lib16b`. Heartbeat CLAIM.md at least every 20 min and before each long phase; push partial results early.
