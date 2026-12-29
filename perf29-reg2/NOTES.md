# perf29-reg2 (99-U1, 29.12) — continues perf29-reg/FINDINGS.md "next" 1

Stage probes (stage_probes.diff + perf_t.dart.txt, local only) on upstream/dev 26b643ca2, v44, 5 reps x 432 prefixes (letters.txt):
L_dev_p1.tsv.perf — cumulative ms over all reps (divide by 5 for one typing pass):
- findRefsForQuery 50.3 s; detectBooks 20.7 s (2160 calls, 9.6 ms each, SYNC on the UI isolate) = 41%
- resultsFor 28.7 s: multiWord 23.4 s (altTocMatches 10.3 s incl. rt:searchAltTocFlat 7.1 s; rt:tocBatch 7.4 s), singleWord 4.4 s
- rank 2.7 s, dedupe 0.9 s, ensureLoaded 0.6 s
