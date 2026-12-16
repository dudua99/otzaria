claim: lib-lib7315
started: 2026-12-16T13:21Z
instructions: cloud-notes LIB_BUILD.md + LIB_BUILD_RESUME2.md (env workarounds) + notes/lib7315.md
wip: wip/lib7315 (scripts + patch, pushed to dudua99/otzaria)
build inputs (v43-20261212161059 build_provenance.json): SeforimLibrary source_commit beabce5f (+SeforimMagicIndexer a5a0245b),
  sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb-sha256-50e77d9b...3524,
  acronymizer 20261208, allocator seed v42-20261206004418 buildstate.zst (all sha256-checked by dl.sh from prbody/lib16b-seforim build/dl.sh)
plan: v1 = beabce5f; v2 = beabce5f + fix (cherry-pick of fix/declared-base-per-section-7315). Sefaria phase run once (fix is in the
  post-process synthesizeSeifimAltToc stage, after the Sefaria phase), snapshot copied, then `rest` for v1 and v2, cmpdb.py, compress, producePatchAndVerify.
  Re-run: wip/lib7315 work/pipeline.sh (resumes by done.* markers) with work/run.sh, local workarounds = prbody/lib16b-seforim build/local_workarounds.diff.
  NOTE 14:20Z: pipeline.sh replaced by work/pipeline2.sh (same steps from v1-rest on; compress in place; disk-limited machine).

done so far:
- 13:27Z inputs verified; v1 Sefaria phase done 13:47Z (19 min); snapshot copied to work/snap; v1 rest running since 13:47Z (pipeline2.sh)
- published v43 analysed: 4,197 ambiguous reproduced (ana/amb2.py). App-level preview on v43 found 2 flaws in the first rule
  (ranged links: link_range side 1 covers several ס"ק; labels opened by citations, e.g. אליה רבה 547 'סעיף ד'), fixed in rule v2.
- fix branch dudua99/SeforimLibrary fix/declared-base-per-section-7315 @88bd3a37 (4 commits: test, fix, test, fix) on otzaria 1ccca151;
  11/11 DeclaredBaseSeifNarrowingTest + ComputeSeifMarkersTest pass. Kotlin on a copy of v43 == ana/predict2.py exactly:
  4,079 ambiguous (line,base) / 3,433 resolved / 3,628 links 2->0. App probe (Flutter 3.50.1, upstream/dev a25131627) on v43+pred2:
  3,429 labels newly linked, 0 previously linked changed, 0 lost.
- v2 tree = beabce5f + the 4 commits (identical diff) + wa.diff; v2.ready set
next: wait for pipeline2 (v1 rest -> v2 rest -> cmp -> compress -> producePatchAndVerify); then app probe on v1/v2 (work/app/*.dart, run in /home/user/app),
  full :sefariasqlite:jvmTest on the fix branch, DELTA/VERDICT/PR_BODY -> prbody/lib7315

## auto heartbeat 2026-12-16T14:47:48Z
pipeline step: v1-rest
```
Info: (DatabaseGenerator) books 851/2967 (28.6%) · lines 1.3M · toc 269.3K · elapsed 53:11 · eta ~2:12:12
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 1000/7155 lines (13%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 2000/7155 lines (27%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 3000/7155 lines (41%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 4000/7155 lines (55%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 5000/7155 lines (69%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 6000/7155 lines (83%)
Info: (DatabaseGenerator) Book 8110 'מדרש תלפיות חלק א': 7000/7155 lines (97%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 9000/88183 lines (10%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 18000/88183 lines (20%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 27000/88183 lines (30%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 36000/88183 lines (40%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 45000/88183 lines (51%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 54000/88183 lines (61%)
Info: (DatabaseGenerator) Book 7414 'מיקרופדיה תלמודית': 63000/88183 lines (71%)
               total        used        free      shared  buff/cache   available
Mem:              15           7           1           0           6           7
/dev/vda        252G   55G   15G  79% /
```
