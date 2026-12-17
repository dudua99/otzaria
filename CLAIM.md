claim fix-7703
worker 00-D (routine otzaria worker 00-D)
claimed: 2026-12-17T22:36:52Z UTC
will do: investigate #7703 Zohar daf division per notes/7703.md (FIX.md); result prbody/7703-fix
instructions: WORKER.md + FIX.md + notes/7703.md

progress 2026-12-17T22:47:07Z:
wip: wip/fix-7703 (not yet)
done so far:
- library v43 (v43-20261212161059) seforim.db: ספר הזהר (3025) has alt structure Daf/דפים (2267 entries: כרך א-ג > parasha > דף X./X:); תקוני הזהר (3021) TOC by daf; הזהר המתורגם (7909-7916) TOC with dafim; זוהר חדש (3023) only parashot (no daf).
- reader already shows the דפים tab (AltTocSidebarView). find-ref on dev 796a8aa69: "זוהר בראשית דף לו", "זוהר נח דף סה" OK; "זוהר ח\"א דף ב." / "זוהר חלק א דף ב" / "זוהר ח\"ב צה ע\"א" = 0 results; "זוהר כרך א דף ב" ranks כרך ב שמות דף ב. first (citePrefix tokens checked in any order; amud א of 'ב.' supplies 'א').
- probe: test/_scratch/zohar_probe_test.dart (copy of find_ref_toc_batch_real_db_benchmark_test.dart printing top results; OTZARIA_BENCH_DB, Q_FILE, OTZARIA_BENCH_OUT)
next: try a bounded app fix (ח"X→חלק X locator abbreviation + volume number must match adjacent unit in daf citePrefix + ספר הזהר כרך≈חלק heading alias); else NOT READY with findings

progress 2026-12-17T22:52:39Z:
wip: wip/fix-7703 6eb5ce032 (51064bb24 test + 6eb5ce032 fix; branch to publish: fix/zohar-daf-volume-7703)
done so far: failing test test/migration/seforim_repository_alt_toc_volume_daf_test.dart (5 tests, all fail on dev); fix in ref_key.dart (ח"X→חלק X), find_ref_text_matching.dart (findRefVolumesMatch + {חלק,כרך} group), seforim_repository.dart _searchAltTocTokens. Real-DB probe (/tmp, not saved; copy of find_ref_toc_batch_real_db_benchmark_test.dart) : "זוהר ח\"א דף ב." → ספר הזהר כרך א הקדמה דף ב. first.
running: flutter test -j 1 $(cat related list: test/find_ref, test/migration, tests importing ref_key/find_ref_text_matching/seforim_repository; 190 files) on branch and on base worktree ../base
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT

progress 2026-12-17T22:58:06Z:
final branch: fix/zohar-daf-volume-7703 @ badfdf9b0 (bfca0ce47 test, badfdf9b0 fix). wip/fix-7703 is an older draft (superseded; the {חלק,כרך} structure group variant was dropped because it added noise rows in unrelated queries).
running: flutter test -j 1 $(related2: 200+ files) on branch (/home/user/otzaria) and base (../base = upstream/dev 796a8aa69 + new test file); logs /tmp/lib43/t2_*.log (local only)
next: counts → BODY/VERDICT → prbody/7703-fix
heartbeat: 2026-12-17T23:07:54Z (loop)
2026-12-17T23:07:58Z done: prbody/7703-fix e4dd70d14 (READY; branch fix/zohar-daf-volume-7703 @ badfdf9b0)
