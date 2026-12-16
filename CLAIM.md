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

## auto heartbeat 2026-12-16T14:27:45Z
pipeline step: v1-rest
```
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 8000/19912 lines (40%)
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 10000/19912 lines (50%)
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 12000/19912 lines (60%)
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 14000/19912 lines (70%)
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 16000/19912 lines (80%)
Info: (DatabaseGenerator) Book 5994 'דברי יואל על המועדים': 18000/19912 lines (90%)
Info: (DatabaseGenerator) books 586/2967 (19.7%) · lines 991.0K · toc 205.0K · elapsed 36:30 · eta ~2:28:20
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 2000/17411 lines (11%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 4000/17411 lines (22%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 6000/17411 lines (34%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 8000/17411 lines (45%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 10000/17411 lines (57%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 12000/17411 lines (68%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 14000/17411 lines (80%)
Info: (DatabaseGenerator) Book 5995 'דברי יואל על התורה': 16000/17411 lines (91%)
               total        used        free      shared  buff/cache   available
Mem:              15           7           1           0           6           7
/dev/vda        252G   54G   15G  79% /
```
