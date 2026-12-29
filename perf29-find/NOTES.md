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

## AOT (Linux profile build, 29.12 ~21:00-21:30Z)
Build: `flutter build linux --profile -t lib/main_bench.dart` (main_bench.dart.txt = the harness as an app entrypoint; WPE SDK +
lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 from source into /opt/wpe-sdk/lib as notes/linuxshots/SHOTS.md; the
bundle installs to /usr/local because the prepared CMakeCache has CMAKE_INSTALL_PREFIX=/usr/local).
Run: `cd /usr/local && DISPLAY=:99 LD_LIBRARY_PATH=/opt/wpe-sdk/lib FV_DB=.. FV_Q=letters.txt FV_OUT=x.tsv FV_REP=7 ./otzaria`.
CPU samples: prof_client.dart.txt (`dart run tool/prof_client.dart ws://.../ws <done-file> <out>`); it must call
setFlag('profiler','true') — the profiler is off in a profile build until DevTools/the client enables it.
- A/B AOT (toggle in-process, 7 reps): AOT_AB1 (mask only) -4.7%; AOT_AB2/3 (mask + _exactAcronymMatch) -5.5% / -5.0%;
  rambam/MT/SA prefixes -10.0% / -8.7%. Fingerprints identical on all 432 prefixes.
- PROF3 (3 reps, half with the filter): main isolate 45.3k samples; _detectBooks 26.3k (61% of all UI-isolate work of find-ref);
  inside BookTitleIndex.searchBatch (25.5k): _matchBook 21.2k, map lookup _normalizedTitles 1.2k, select 1.2k, _titleAliasMatches 0.8k.
  inside _matchBook: String.contains 3.9k (title contains), alias branch ~4.5k (any/firstWhereOrNull/contains),
  _exactAcronymMatch 2.6k, mayHaveAcronymMatch 1.8k (binary search per book x query form), Map[] 1.8k (_matchTitles,
  titleAliasMatches), Set.contains 1.0k (fuzzyCandidates x2), self 2.6k, spelling variant 0.7k.
- HARNESS ARTIFACT: FindRefRepository._altBookRanks rebuilds its map on every query in the harness (3.4k samples = 7.5%),
  because GenerationCache is not loaded there (eraOrder(ids.first) == null -> never cached). In the app the cache loads and
  getOrderForBook never returns null, so the map is cached. U10's and these JIT/AOT sums include it on both sides.
