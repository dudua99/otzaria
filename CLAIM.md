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

## auto heartbeat 2026-12-16T18:48:22Z
pipeline step: v1-rest
```
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 3000/8051 lines (37%)
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 4000/8051 lines (49%)
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 5000/8051 lines (62%)
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 6000/8051 lines (74%)
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 7000/8051 lines (86%)
Info: (DatabaseGenerator) Book 7579 'קובץ שיטות קמאי על ערכין': 8000/8051 lines (99%)
Info: (DatabaseGenerator) Book 7581 'קובץ שיטות קמאי על תמורה': 1000/5450 lines (18%)
Info: (DatabaseGenerator) Book 7581 'קובץ שיטות קמאי על תמורה': 2000/5450 lines (36%)
Info: (DatabaseGenerator) Book 7581 'קובץ שיטות קמאי על תמורה': 3000/5450 lines (55%)
Info: (DatabaseGenerator) Book 7581 'קובץ שיטות קמאי על תמורה': 4000/5450 lines (73%)
Info: (DatabaseGenerator) Book 7581 'קובץ שיטות קמאי על תמורה': 5000/5450 lines (91%)
Info: (DatabaseGenerator) books 2313/2967 (77.9%) · lines 4.1M · toc 821.3K · elapsed 2:39:34 · eta ~45:06
Info: (DatabaseGenerator) books 2382/2967 (80.2%) · lines 4.1M · toc 825.5K · elapsed 2:40:34 · eta ~39:25
Info: (DatabaseGenerator) books 2411/2967 (81.2%) · lines 4.1M · toc 829.0K · elapsed 2:41:34 · eta ~37:15
Info: (IdAllocator) Category key 'תנ״ך/אחרונים/הגרא' now holds 1649 (was unset)
               total        used        free      shared  buff/cache   available
Mem:              15           8           1           0           5           7
/dev/vda        252G   46G   24G  66% /
```
