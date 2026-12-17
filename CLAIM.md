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
