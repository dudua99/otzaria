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

done so far:
- 13:27Z inputs downloaded + verified; env workarounds applied; v1 Sefaria phase started (work/pipeline.sh, log /home/user/work/pipeline.log)
- published v43 DB analysed: 4,197 ambiguous paragraphs reproduced exactly (ana/amb2.py); 4,040 are in books with a Seifim alt-TOC.
  Rule (ana/predict.py): keep prov 2 on the base line matching the line's Seifim leaf (seif + siman), others -> 0;
  GUARD: skip a leaf whose label went back to an earlier seif while the previous leaf's seif is also a candidate (label opened by a citation,
  e.g. 3855 line 7468 "לעיל סעיף י"ז" -> leaf "סעיף יז" although the ס"ק is in יט). v43 prediction: 3,737 lines resolved, 3,970 links -> 0, 302 suspect skipped, 57 books.
- fix pushed: dudua99/SeforimLibrary fix/declared-base-per-section-7315 = b5ad2e46 (test) + 4125f923 (fix) on otzaria 1ccca151; 8/8 new tests + ComputeSeifMarkersTest pass
- v2 tree /home/user/work/v2 = beabce5f + cherry-pick (identical diff) + wa.diff; v2.ready touched
- (old) draft code: wip/lib7315 patch/fix-7315-draft.diff (new DeclaredBaseSeifNarrowing.kt, called at the end of synthesizeSeifimAltToc) + tests
next: wait for pipeline (v1 sefaria -> snapshot -> v1 rest -> v2 rest -> cmp -> compress -> patch); meanwhile run full :sefariasqlite:jvmTest on fix branch when CPU allows; then analysis vs ana/pred_v43.tsv, app-path check, PR_BODY/VERDICT/DELTA to prbody/lib7315

## auto heartbeat 2026-12-16T13:47:38Z
pipeline step: v1-rest
```
Info: (RenameCategories) Moved book 'ברית משה' (id=3791) -> 'הלכה/ספרי מצוות/ספר מצוות גדול/מפרשים' (catId=1667)
Info: (RenameCategories) Created category 'ספר יראים' (id=1668 from build state, parentId=711, level=2)
Info: (RenameCategories) Moved book 'ספר יראים' (id=3890) -> 'הלכה/ספרי מצוות/ספר יראים' (catId=1668)
Info: (RenameCategories) Created category 'מפרשים' (id=1669 from build state, parentId=1668, level=3)
Info: (RenameCategories) Moved book 'תועפות ראם' (id=3792) -> 'הלכה/ספרי מצוות/ספר יראים/מפרשים' (catId=1669)
Info: (RenameCategories) Created category 'ספר מצוות קטן' (id=1670 from build state, parentId=711, level=2)
Info: (RenameCategories) Moved book 'ספר מצוות קטן' (id=3889) -> 'הלכה/ספרי מצוות/ספר מצוות קטן' (catId=1670)
Info: (RenameCategories) Created category 'מפרשים' (id=1671 from build state, parentId=1670, level=3)
Info: (RenameCategories) Moved book 'הגהות רבנו פרץ על ספר מצוות קטן' (id=3787) -> 'הלכה/ספרי מצוות/ספר מצוות קטן/מפרשים' (catId=1671)
Info: (RenameCategories) Moved book 'הגהות חדשות על ספר מצוות קטן' (id=3789) -> 'הלכה/ספרי מצוות/ספר מצוות קטן/מפרשים' (catId=1671)
Info: (RenameCategories) Moved book 'עין יוסף על ספר המצוות' (id=3801) -> 'הלכה/ספרי מצוות/ספר המצוות/מפרשים' (catId=713)
Info: (RenameCategories) Moved book 'מגילת אנטיוכוס' (id=3133) -> 'בית שני' (catId=40)
Info: (RenameCategories) Book moves: applied=134
Info: (RenameCategories) Post-process done: categories renamed=16 merged=0 moved=3; books renamed=68; books moved=134
Info: (BuildStateVerifier) build_state verified against /home/user/work/v1/build/seforim.db: 15 counters ahead of the DB
               total        used        free      shared  buff/cache   available
Mem:              15           2           2           0          11          13
/dev/vda        252G   57G   12G  83% /
```
