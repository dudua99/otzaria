claim: lib-lib7315 (shared build lib-lib7315 + lib-lib7317)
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
- RUN 2 DONE (v2 full 190 min): producePatchAndVerify OK, verified hash f33ba221…; patch.db upserts=8428 deletes=0: upsert_link 3632 (prov 2->0 only, same ids as run 1), upsert_alt_toc_structure 2 (2027 5966 Seifim, 2028 7919 Seifim), upsert_alt_toc_entry 920 (506+414; leaves 442+342), upsert_line_alt_toc 3874 (2413+1461); cmpdb: nothing else (line_content identical)
- app probes v2 (compressed): 3,432 labels newly resolved, all to the se'if of the nearest marker; 0 previously resolved changed; 7317 sample 40/40 leaves -> right SA YD siman/seif. (flutter test env lacks libzstandard plugin -> inline markers unreadable on compressed DBs; markers taken from v1 pre-compress probe, alt-toc tables identical)
was running: RUN 2 since 22:46Z: pipeline4.sh = v2 FULL generateSeforimDb seeded with v1's final buildstate (as delta-real-diff-test.yml), compress v2, producePatchAndVerify, cmpdb. Log /home/user/work/pipeline.log. Re-run: `cd /home/user/work && nohup setsid bash pipeline4.sh > pipeline.log 2>&1 &`
next: jvmTest both branches on idle machine; DELTA/VERDICT/PR_BODY -> prbody/lib7315 + prbody/lib7317

## auto heartbeat 2026-12-17T02:46:00Z
pipeline step: DONE
```
Info: (PatchPipelineCli) Patch size within budget: patch.db 872448 B is 0.0% of the new seforim.db (9900359680 B); limit is 30.0%
Info: (PatchPipelineCli) Patch applied — migrations=0, upserts={source=0, author=0, topic=0, pub_place=0, pub_date=0, connection_type=0, tocText=0, generation=0, category=0, category_closure=0, book=0, book_author=0, b
Info: (PatchPipelineCli) ✅ Patch apply verified: target hash matches new (f33ba2211e4f2fc7eb0cfac04a1efe83c06c07aaa410a2a3b8afd05f0b1cb618)
Info: (PatchPipelineCli) no catalog.pb produced by this pipeline — patch ships without a catalog blob and its manifest omits catalogBlobName, which is the supported shape
Info: (PatchPipelineCli) Compressed patch.db (zstd L22): 872448 → 77265 bytes (8.9%)
Info: (PatchPipelineCli) Manifest written: /home/user/work/patch.db.zst.manifest.json

BUILD SUCCESSFUL in 12m 12s
12 actionable tasks: 4 executed, 8 up-to-date
Configuration cache entry reused.
=== v1 :generator-common:producePatchAndVerify end rc=0 2026-12-17T02:27:40Z dur=12min
##### STEP cmp 2026-12-17T02:27:40Z
cmp rc=0
##### STEP DONE 2026-12-17T02:29:20Z
PIPELINE-DONE
               total        used        free      shared  buff/cache   available
Mem:              15           0          13           0           1          15
/dev/vda        252G   45G   25G  65% /
```
