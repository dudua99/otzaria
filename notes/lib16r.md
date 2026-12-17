# lib16r — 6805 / 6604 / 7556 (lib16b) onto the current SeforimLibrary `otzaria` (17.12)

## Context
- lib16b is READY on `prbody/lib16b-seforim` (5fb9898e): format-patch sets `6805/` (3), `6604/` (2), `7556/` (2), each with PR_BODY.md + DELTA.md, built and delta-verified on v43 inputs, applied on upstream `otzaria` `1ccca151`.
- 7240 is DONE: PR Otzaria/SeforimAcronymizer#141 (do not touch). 7402 cancelled. #6805 is closed in the app repo as "a Sefaria problem", but the owner approved the generator PR anyway.
- Upstream `otzaria` is now `616a2ab9` (17 commits since `1ccca151`). The coordinator checked on the PC: each patch set, and all three together, apply cleanly (`git am --3way`) on `616a2ab9`. Relevant upstream changes:
  - #232 editorial angle brackets (`SefariaBookPayloadReader.kt`, `SefariaImportText`-adjacent code, `BareAngleBrackets.kt`, otzariasqlite `Generator.kt`) — 6805 and 7556 also touch `SefariaBookPayloadReader.kt`;
  - #222 preferred versions (`SefariaPreferredVersions.kt`, `SefariaVersionsImporter.kt`, `preferred_versions.txt`) — 6805 also cleans edition rows (version_line);
  - #6029 base_text corrections, #225 ForDB base texts, #229 ForDB order.

## Tasks
1. Claim `claim/lib-lib16r` (WORKER.md step 1; RESUMABLE rules of LIB_BUILD.md). Heartbeat ≤20 min.
2. Three NEW branches in `dudua99/SeforimLibrary` on the CURRENT upstream `otzaria` head (fetch; ≥ `616a2ab9`), each = its patch set via `git am` (keep test-before-fix order and authorship dudua99): `fix/beit-yosef-stray-percent-6805r`, `fix/havrouta-sandwich-6604r`, `fix/teshuvot-rashi-paragraph-letters-7556r`. Never force-push existing branches.
3. Tests per branch on the new head: full `:sefariasqlite:jvmTest` (6805, 7556) and `:otzariasqlite:jvmTest` (6604, also run sefariasqlite if touched): exact passed/failed/skipped; show the test commit fails before its fix.
4. Interplay (read the code; add a test if behaviour changes):
   - 6805 vs #222 (preferred versions) and #232 (angle-bracket encoding in the payload reader): is the stray '%' still removed from the main text AND every edition row that the new version selection produces? Does the '%' cleanup run before/after `encodeBareAngleBrackets`, and can either break the other (e.g. `[%א]`)?
   - 7556 vs #232 and #222: Teshuvot Rashi paragraphs still without generated letters; preferred version of תשובות רש"י unchanged?
   - 6604: anything upstream that changes havrouta link generation since 1ccca151 (the word-coverage alignment pass predates it — PR_BODY already says numbers may differ slightly).
5. Delta: if any interplay changes the result, rebuild per LIB_BUILD.md (v1 = current head, v2 = current head + the changed fix(es), v2 seeded with v1's FINAL buildstate, newest release inputs) and report. Otherwise keep the v43 numbers, labelled "v43 inputs, base 1ccca151", with your evidence.
6. Per fix, PR_BODY.md (Hebrew, `TITLE:` first line, `Refs Otzaria/otzaria#N`): start from the lib16b one; set the new base sha and branch; drop text about other fixes except one sentence that the v43 build was shared (6805+6604+7556+7240) and every changed row was attributed.
7. Result `prbody/lib16r`: `VERDICT.md` with one line per fix (`6805 READY|NOT READY`, …), `6805/PR_BODY.md`, `6604/PR_BODY.md`, `7556/PR_BODY.md`, DELTA.md files if rebuilt. No PRs, issues or comments.
