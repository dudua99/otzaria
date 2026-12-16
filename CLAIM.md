claim: lib-lib7315 (shared build lib-lib7315 + lib-lib7317)
takeover: 2026-12-16T15:25:12Z (lib7315 previous head 9a50209; previous run died 14:39Z on usage limit during v1 rest)
instructions: cloud-notes LIB_BUILD.md + LIB_BUILD_RESUME2.md (env workarounds) + notes/lib7315.md + notes/lib7317.md (SHARED BUILD section)
wip: wip/lib7315 (7315 scripts/analysis, reused), wip/lib7317 (7317 + shared-build scripts)
build inputs: as in claim/lib-lib7315 history (v43-20261212161059 build_provenance.json; wip/lib7315 work/dl.sh with sha256 checks)
plan: v1 = SeforimLibrary beabce5f (v43 source_commit) + local workarounds; v2 = v1 + 7315 fix commits + 7317 fix commits
  (both rebased as separate branches on current upstream otzaria head on dudua99/SeforimLibrary).
  Sefaria phase once -> snapshot -> v1 rest -> v2 rest -> cmpdb.py -> compress -> producePatchAndVerify.

done so far:
- 15:24Z takeover on a fresh machine (previous built DBs lost); claim/lib-lib7317 created
- SeforimLibrary upstream otzaria head is still 1ccca151 (no rebase needed). Fork branches:
  fix/declared-base-per-section-7315 @88bd3a37 (4 commits, unchanged), fix/seifim-undeclared-sa-commentaries-7317 @26cf6dd1 (2 commits: test, fix; = prbody/7317l-fix fix-7317.patch via git am)
- trees: /home/user/work/v1 = beabce5f + wa.diff + Stable.kt stub; /home/user/work/v2 = beabce5f + 7315 4 commits + 7317 2 commits (cherry-pick clean) + same workarounds
- inputs downloaded + sha256 verified (dl.sh); seed v42 buildstate in v1/build; acronymizer placed
- scripts: wip/lib7317 work/ (pipeline3.sh, hb2.sh)
running: pipeline3.sh (restart 15:48Z): v1-sefaria done 16:01Z (13 min), snapshot done, v1-rest since 16:02Z. Log /home/user/work/pipeline.log. Re-run: `cd /home/user/work && nohup setsid bash pipeline3.sh > pipeline.log 2>&1 &` (resumes by done.* markers)
next: when done: analyze cmp_rows.tsv + patch.db per table (7315: link provenance; 7317: alt_toc of 5966/7919); full :sefariasqlite:jvmTest on both branches; app probes; DELTA/VERDICT/PR_BODY -> prbody/lib7315 + prbody/lib7317
- 15:45Z v1-sefaria OOM-killed because I ran jvmTest in parallel (my mistake); jvmTest postponed until after the pipeline; restarted pipeline3.sh at 15:48Z (buildstate untouched, partial db removed)
- t15 (7315 branch) jvmTest ran partly under memory pressure: 1278 tests, 2 failed (SefariaCanonicalAuthorImportTest x2) — to re-check vs 1ccca151 after the build

## auto heartbeat 2026-12-16T18:08:10Z
pipeline step: v1-rest
```
Info: (DatabaseGenerator) Book 7997 'שלמי כהן בבא בתרא': 14000/16300 lines (85%)
Info: (DatabaseGenerator) Book 7997 'שלמי כהן בבא בתרא': 16000/16300 lines (98%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 2000/12346 lines (16%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 4000/12346 lines (32%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 6000/12346 lines (48%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 8000/12346 lines (64%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 10000/12346 lines (80%)
Info: (DatabaseGenerator) Book 7998 'שלמי כהן בבא מציעא': 12000/12346 lines (97%)
Info: (DatabaseGenerator) books 2187/2967 (73.7%) · lines 3.2M · toc 592.4K · elapsed 2:01:38 · eta ~43:22
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 2000/12870 lines (15%)
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 4000/12870 lines (31%)
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 6000/12870 lines (46%)
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 8000/12870 lines (62%)
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 10000/12870 lines (77%)
Info: (DatabaseGenerator) Book 7999 'שלמי כהן בבא קמא': 12000/12870 lines (93%)
               total        used        free      shared  buff/cache   available
Mem:              15           8           1           0           5           7
/dev/vda        252G   45G   25G  65% /
```
