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
running: pipeline3.sh: v1-sefaria 15:48-16:01Z (13 min); v1-rest 16:02-19:28Z (206 min, rc=0); v2-rest since 19:28Z. Log /home/user/work/pipeline.log. Re-run: `cd /home/user/work && nohup setsid bash pipeline3.sh > pipeline.log 2>&1 &` (resumes by done.* markers)
- v1 check (ana/amb2.py from wip/lib7315): 4,197 ambiguous (line, base) in 62 books = same as published v43; v1 has no Seifim structure for 5966/7919 (only SimanNames)
- app probes prepared: /home/user/app = otzaria upstream/dev c9c41a09b, Flutter 3.50.1; 7317 probe written (wip/lib7317 app/)
next: when done: analyze cmp_rows.tsv + patch.db per table (7315: link provenance; 7317: alt_toc of 5966/7919); full :sefariasqlite:jvmTest on both branches; app probes; DELTA/VERDICT/PR_BODY -> prbody/lib7315 + prbody/lib7317
- 15:45Z v1-sefaria OOM-killed because I ran jvmTest in parallel (my mistake); jvmTest postponed until after the pipeline; restarted pipeline3.sh at 15:48Z (buildstate untouched, partial db removed)
- t15 (7315 branch) jvmTest ran partly under memory pressure: 1278 tests, 2 failed (SefariaCanonicalAuthorImportTest x2) — to re-check vs 1ccca151 after the build

## auto heartbeat 2026-12-16T21:29:09Z
pipeline step: v2-rest
```
Info: (DatabaseGenerator) Book 7566 'קובץ שיטות קמאי על גיטין': 10000/13896 lines (71%)
Info: (DatabaseGenerator) Book 7566 'קובץ שיטות קמאי על גיטין': 12000/13896 lines (86%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 3000/21164 lines (14%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 6000/21164 lines (28%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 9000/21164 lines (42%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 12000/21164 lines (56%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 15000/21164 lines (70%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 18000/21164 lines (85%)
Info: (DatabaseGenerator) Book 7567 'קובץ שיטות קמאי על יבמות': 21000/21164 lines (99%)
Info: (DatabaseGenerator) books 2296/2967 (77.3%) · lines 3.9M · toc 743.6K · elapsed 1:56:24 · eta ~34:01
Info: (DatabaseGenerator) Book 7568 'קובץ שיטות קמאי על כתובות': 3000/24895 lines (12%)
Info: (DatabaseGenerator) Book 7568 'קובץ שיטות קמאי על כתובות': 6000/24895 lines (24%)
Info: (DatabaseGenerator) Book 7568 'קובץ שיטות קמאי על כתובות': 9000/24895 lines (36%)
Info: (DatabaseGenerator) Book 7568 'קובץ שיטות קמאי על כתובות': 12000/24895 lines (48%)
Info: (DatabaseGenerator) Book 7568 'קובץ שיטות קמאי על כתובות': 15000/24895 lines (60%)
               total        used        free      shared  buff/cache   available
Mem:              15           8           1           0           5           6
/dev/vda        252G   53G   16G  77% /
```
