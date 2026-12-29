# perf29-find (99-U1, 29.12)

Step 1 variant: per-alias-term 32-bit bigram signature (direct|relaxed|tractate forms), cached with _matchAcronymsFor;
_QueryScan.mayBeInAlias skips a term whose signature lacks the bigrams of every query form. Exact: every effect in the
alias loop requires an alias form to contain a query form. Diff: alias_mask_with_ab_toggle.diff (debugAbNoMask = probe only).

Harness: run.sh (U10 fv_letters_test, v44 seforim.db from release v44-20261218123905), lt.py.
- identical results on all 432 prefixes (top 200, L_dev_a vs L_mask_a: 0 diff lines; A/B in-process fingerprints equal).
- whole-run sums are noise-dominated: dev 7832 / 8548 ms, mask 9016 / 7786 ms.
- in-process interleaved A/B (same binary, toggle), medians:
  AB1 (ReferenceBooksCache.search, 11 reps): scan 1385 -> 1291 ms (-6.8%)
  AB2 (repo.findRefs, 7 reps): 8431 -> 8084 ms (-4.1%); rambam/MT/SA prefixes (59): 2498 -> 2309 ms (-7.6%)
=> below the 20% bar alone.
