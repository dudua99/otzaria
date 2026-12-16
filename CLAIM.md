claim: lib-lib7317 (shared build lib-lib7315 + lib-lib7317)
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

## auto heartbeat 2026-12-16T18:28:19Z
pipeline step: v1-rest
```
Info: (DatabaseGenerator) Book 7556 'קובץ שיטות קמאי על שבת': 15000/29186 lines (51%)
Info: (DatabaseGenerator) Book 7556 'קובץ שיטות קמאי על שבת': 18000/29186 lines (61%)
Info: (DatabaseGenerator) Book 7556 'קובץ שיטות קמאי על שבת': 21000/29186 lines (71%)
Info: (DatabaseGenerator) Book 7556 'קובץ שיטות קמאי על שבת': 24000/29186 lines (82%)
Info: (DatabaseGenerator) Book 7556 'קובץ שיטות קמאי על שבת': 27000/29186 lines (92%)
Info: (DatabaseGenerator) books 2285/2967 (77.0%) · lines 3.7M · toc 670.7K · elapsed 2:20:52 · eta ~42:02
Info: (DatabaseGenerator) Book 7557 'קובץ שיטות קמאי על תענית': 1000/5091 lines (19%)
Info: (DatabaseGenerator) Book 7557 'קובץ שיטות קמאי על תענית': 2000/5091 lines (39%)
Info: (DatabaseGenerator) Book 7557 'קובץ שיטות קמאי על תענית': 3000/5091 lines (58%)
Info: (DatabaseGenerator) Book 7557 'קובץ שיטות קמאי על תענית': 4000/5091 lines (78%)
Info: (DatabaseGenerator) Book 7557 'קובץ שיטות קמאי על תענית': 5000/5091 lines (98%)
Info: (DatabaseGenerator) Book 7558 'קובץ שיטות קמאי על בבא בתרא': 4000/33158 lines (12%)
Info: (DatabaseGenerator) Book 7558 'קובץ שיטות קמאי על בבא בתרא': 8000/33158 lines (24%)
Info: (DatabaseGenerator) Book 7558 'קובץ שיטות קמאי על בבא בתרא': 12000/33158 lines (36%)
Info: (DatabaseGenerator) Book 7558 'קובץ שיטות קמאי על בבא בתרא': 16000/33158 lines (48%)
               total        used        free      shared  buff/cache   available
Mem:              15           8           1           0           5           7
/dev/vda        252G   45G   24G  66% /
```
