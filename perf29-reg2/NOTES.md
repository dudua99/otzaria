# perf29-reg2 (99-U1, 29.12) — continues perf29-reg/FINDINGS.md "next" 1

Stage probes (stage_probes.diff + perf_t.dart.txt, local only) on upstream/dev 26b643ca2, v44, 5 reps x 432 prefixes (letters.txt):
L_dev_p1.tsv.perf — cumulative ms over all reps (divide by 5 for one typing pass):
- findRefsForQuery 50.3 s; detectBooks 20.7 s (2160 calls, 9.6 ms each, SYNC on the UI isolate) = 41%
- resultsFor 28.7 s: multiWord 23.4 s (altTocMatches 10.3 s incl. rt:searchAltTocFlat 7.1 s; rt:tocBatch 7.4 s), singleWord 4.4 s
- rank 2.7 s, dedupe 0.9 s, ensureLoaded 0.6 s

## Clean baseline (only repo-level stage timers), 3 reps x 432: L_base_a/b
- sum of medians 8133 / 7878 ms; detectBooks 11.39 / 11.15 s per 1296 calls = 8.7 ms per call = 39% of find-ref.

## Inside the catalog scan (probe_rbc.py adds sb:/mb: counters to reference_books_cache.dart)
- 1 rep x 432: 8.54 M _matchBook calls (19.8k per scan = 8,372 books x 2.36 phrases); 55% have parentMask == 0 (pruned by the shorter phrase).
- Skipping pruned books before the call (exactly equivalent unless fuzzy candidate or Mishnah tractate query): NO gain (L_skip_a/b 8095/8859 vs 8133/7878) -> rejected.
- Acronym branch ~20% of the scan on all prefixes; base per-book work (title equals/startsWith/contains + alias/fuzzy lookups + hit creation) is the rest.

## Spikes vs release 0.9.98.3 (L_rel from perf29-reg vs L_base): biggest regressions are רמב"ם / משנה תורה / שו"ע prefixes
- "רמב"ם הלכות ש" 28.9 -> 75.2 ms, "רמב"ם הל" 29.1 -> 72.9, "משנה ת" 19.5 -> 54.8, "שולחן ערוך אורח חיים סימן א סעי" 25.2 -> 57.1. Median delta over all prefixes +4.7 ms.
- For those 3 rambam queries (L_rambam2, 10 reps): detectBooks 36 ms per call (vs 8.7 avg); acronym branch = 45% of the scan:
  2,754 books per scan pass the bigram filter, 21 alias terms each (58k terms per scan); terms = 172k literal + 178k DERIVED (L_rambam3):
  the derived aliases of #6471's family rules doubled the per-book work. No duplicate forms (348k unique of 350k).
- Release code has no _titleAliasMatches and no _derivedAliasIndex.
