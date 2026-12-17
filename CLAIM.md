claim: lib-lib7317 (shared build lib-lib7315 + lib-lib7317)
takeover: 2026-12-16T15:25:12Z (lib7315 previous head 9a50209; previous run died 14:39Z on usage limit during v1 rest)
instructions: cloud-notes LIB_BUILD.md + LIB_BUILD_RESUME2.md (env workarounds) + notes/lib7315.md + notes/lib7317.md (SHARED BUILD section)
wip: wip/lib7315 (7315 scripts/analysis, reused), wip/lib7317 (7317 + shared-build scripts)
build inputs: as in claim/lib-lib7315 history (v43-20261212161059 build_provenance.json; wip/lib7315 work/dl.sh with sha256 checks)
plan: v1 = SeforimLibrary beabce5f (v43 source_commit) + local workarounds; v2 = v1 + 7315 fix commits + 7317 fix commits
  (both rebased as separate branches on current upstream otzaria head on dudua99/SeforimLibrary).
  Sefaria phase once -> snapshot -> v1 rest -> v2 rest -> cmpdb.py -> compress -> producePatchAndVerify.

done so far:
- 15:24Z takeover (fresh machine). Fork dudua99/SeforimLibrary: fix/declared-base-per-section-7315 @88bd3a37 (4 commits), fix/seifim-undeclared-sa-commentaries-7317 @26cf6dd1 (test, fix) — both on upstream otzaria head 1ccca151 (unchanged)
- trees: v1 = beabce5f + wa.diff + Stable.kt stub; v2 = beabce5f + 7315(4) + 7317(2) cherry-picked clean + same workarounds
- RUN 1 (v2 rest from the post-Sefaria snapshot of v1): v1 sefaria 13 min, v1 rest 206 min, v2 rest 161 min. Results in wip/lib7317 run1/:
  * cmpdb: only link (3,632 rows, baseProvenance 2->0 only, 57 SA-commentary books, 3,435 lines) and alt_toc_* tables differ; line/line_content/toc/etc identical
  * 7315: synthesize log "ambiguous lines=4079 resolved=3436 links set to 0=3632"; = the 3,628 predicted links (pred2_v43) + 4 more, each checked by hand (kept link = se'if of the line's Seifim entry)
  * 7317: candidates 63->65, leaves 116,291->117,075 (+342 ביאורים 7919, +442 חדושים 5966). ID-independent alt-toc compare (ana/altcmp.py): 1,984 of 1,986 structures identical in content, only (5966,Seifim) and (7919,Seifim) new
  * producePatchAndVerify FAILED: "Secondary UNIQUE collision in alt_toc_structure on (bookId,key)" — 32 later 'Chapters (inherited)' structures shifted id by 2. Cause = my methodology: v2 was not seeded with v1's FINAL buildstate (snapshot held the pre-rest buildstate), unlike delta-real-diff-test.yml.
- v1 app probes done (appprobe/out/*_v1.tsv); v1 = published v43 for 7315 (4,197 ambiguous in 62 books)
running: RUN 2 since 22:46Z: pipeline4.sh = v2 FULL generateSeforimDb seeded with v1's final buildstate (as delta-real-diff-test.yml), compress v2, producePatchAndVerify, cmpdb. Log /home/user/work/pipeline.log. Re-run: `cd /home/user/work && nohup setsid bash pipeline4.sh > pipeline.log 2>&1 &`
next: per-table patch.db counts; app probes on v2; jvmTest both branches on idle machine; DELTA/VERDICT/PR_BODY -> prbody/lib7315 + prbody/lib7317

## auto heartbeat 2026-12-17T00:25:23Z
pipeline step: v2-full
```
Info: (DatabaseGenerator) Book 8411 'מלא הרועים חלק א': 4000/5572 lines (71%)
Info: (DatabaseGenerator) Book 8411 'מלא הרועים חלק א': 5000/5572 lines (89%)
Info: (DatabaseGenerator) books 1890/2967 (63.7%) · lines 2.5M · toc 450.7K · elapsed 1:18:54 · eta ~44:57
Info: (DatabaseGenerator) Book 6631 'משמרות כהונה חלק א': 1000/5633 lines (17%)
Info: (DatabaseGenerator) Book 6631 'משמרות כהונה חלק א': 2000/5633 lines (35%)
Info: (DatabaseGenerator) Book 6631 'משמרות כהונה חלק א': 3000/5633 lines (53%)
Info: (DatabaseGenerator) Book 6631 'משמרות כהונה חלק א': 4000/5633 lines (71%)
Info: (DatabaseGenerator) Book 6631 'משמרות כהונה חלק א': 5000/5633 lines (88%)
Info: (DatabaseGenerator) Book 6632 'משמרות כהונה חלק ג': 1000/5295 lines (18%)
Info: (DatabaseGenerator) Book 6632 'משמרות כהונה חלק ג': 2000/5295 lines (37%)
Info: (DatabaseGenerator) Book 6632 'משמרות כהונה חלק ג': 3000/5295 lines (56%)
Info: (DatabaseGenerator) Book 6632 'משמרות כהונה חלק ג': 4000/5295 lines (75%)
Info: (DatabaseGenerator) Book 6632 'משמרות כהונה חלק ג': 5000/5295 lines (94%)
Info: (DatabaseGenerator) books 1937/2967 (65.2%) · lines 2.5M · toc 459.3K · elapsed 1:20:01 · eta ~42:33
Info: (DatabaseGenerator) books 1974/2967 (66.5%) · lines 2.6M · toc 463.2K · elapsed 1:21:07 · eta ~40:47
               total        used        free      shared  buff/cache   available
Mem:              15           7           1           0           6           7
/dev/vda        252G   47G   22G  69% /
```
