# lib7315r-qa — independent QA of the SeforimLibrary change for Otzaria/otzaria#7315 before the PR is opened

You did NOT write this change; review it as an outsider. Read: LIB_BUILD.md (RESUMABLE + PRIVATE REPOS), notes/lib7315.md,
notes/lib7315r.md, and the result prbody/lib7315r (VERDICT.md, PR_BODY.md, DELTA.md, INTERPLAY.md, link_per_book.tsv,
ambiguous-per-book-v1-v2.tsv, patch.db.zst + manifest, pipeline_summary.txt).

Candidate: dudua99/SeforimLibrary `fix/declared-base-per-section-7315r2` @ fa5f5523 on upstream `otzaria` 616a2ab9
(do NOT review `fix/declared-base-per-section-7315r`, it holds local workarounds).

## Check (no rebuild needed unless something below fails — the full v1/v2 build was done by the fix job)
1. Upstream `otzaria` head now: if it moved past 616a2ab9, does fa5f5523 still apply cleanly (cherry-pick onto a scratch branch,
   do NOT push it)? Any new upstream commit touching the same files / the same phase (DeclaredBaseSeifNarrowing, base declarations,
   SefariaLinksImporter, synthesizeSeifimAltToc)? Report.
2. :sefariasqlite:jvmTest on fa5f5523: exact passed/failed/skipped. The two test commits (a60cc294, 1b331476) fail before their fixes.
3. Code review of the 5 commits: the narrowing only touches links whose base provenance is the declared-base case (2→0), never
   prov 0/1 links; deterministic; no change to line ids/text; phase order after ForDB base declarations (#225) and Seifim synthesis.
4. Delta sanity: patch.db.zst manifest = upserts 3,632 all `link`, deletes 0; spot-check 20 random rows from link_per_book.tsv books
   (what the link pointed to before/after — use the patch + a public library release DB if you can download one; otherwise read the
   query results in DELTA.md and say so). The 3855 lines 7452/7454/7456/7458/7470 and 7468 notes in VERDICT make sense.
5. PR_BODY.md: Hebrew, accurate numbers, ends `Refs Otzaria/otzaria#7315`, no #7317 leftovers beyond the one sentence, no AI attribution.

Result prbody/lib7315r-qa: VERDICT.md first line READY / NOT READY + findings. No PRs/issues/comments anywhere; never push to
Otzaria/*; never force-push; no SeforimLibrary source/library text into dudua99/otzaria (counts/ids only).
