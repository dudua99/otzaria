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

## auto heartbeat 2026-12-16T20:08:46Z
pipeline step: v2-rest
```
Info: (DatabaseGenerator) Book 6004 'חק לישראל - בראשית': 1000/5523 lines (18%)
Info: (DatabaseGenerator) Book 6004 'חק לישראל - בראשית': 2000/5523 lines (36%)
Info: (DatabaseGenerator) Book 6004 'חק לישראל - בראשית': 3000/5523 lines (54%)
Info: (DatabaseGenerator) Book 6004 'חק לישראל - בראשית': 4000/5523 lines (72%)
Info: (DatabaseGenerator) Book 6004 'חק לישראל - בראשית': 5000/5523 lines (90%)
Info: (DatabaseGenerator) books 612/2967 (20.6%) · lines 1.0M · toc 212.7K · elapsed 31:37 · eta ~2:01:38
Info: (DatabaseGenerator) books 712/2967 (23.9%) · lines 1.0M · toc 214.3K · elapsed 31:58 · eta ~1:41:14
Info: (DatabaseGenerator) ⏭️ Skipping already-processed priority book: מדרש/אגדה/מדרש זוטא.txt
Info: (DatabaseGenerator) books 787/2967 (26.5%) · lines 1.0M · toc 217.1K · elapsed 32:58 · eta ~1:31:20
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 14000/135957 lines (10%)
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 28000/135957 lines (20%)
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 42000/135957 lines (30%)
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 56000/135957 lines (41%)
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 70000/135957 lines (51%)
Info: (DatabaseGenerator) Book 6049 'אספקלריה אותיות א - מ': 84000/135957 lines (61%)
               total        used        free      shared  buff/cache   available
Mem:              15           8           1           0           5           6
/dev/vda        252G   51G   19G  74% /
```
