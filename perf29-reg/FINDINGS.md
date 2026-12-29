# perf29-reg — partial (U10, 29.12): find-ref typing only

Harness: 30 real queries, every prefix (398 distinct, letters.txt), library v44 (SeforimLibrary release v44-20261218123905,
seforim-schema7.db.zst.part-000/001, cat | zstd -d), real FindRefDbIsolate worker, `flutter test` (JIT), median of 5 per prefix.
Files: fv_letters_test.dart (aliasRules+titlesByBookId), fv_letters_alias_only.dart, fv_letters_release.dart (neither);
`bis.sh <commit> <flutter bin dir> <tag>` (checkout in a worktree, pub get, picks the harness variant + Settings import, runs, prints sum);
`python3 lt.py L_x.tsv ...` -> sum of per-prefix medians. Raw TSVs L_*.tsv here.
Release tag 0.9.98.3+809 (f6921637a) uses plain Flutter 3.47.7 (CI flutter-version); 3.47.9 for Nov commits; 3.50.1 from cb75f8faa.
If pub get fails on a git pin: cd ~/.pub-cache/git/cache/<pkg>-* && git fetch origin <sha>.
NOISE: the same commit twice differs up to ~10% (1ab83a4d8: 7.09 / 6.34 s).

| point | flutter | sum of medians |
|---|---|---|
| 66297e22f merge-base release/dev (18.10) | 3.47.7 | 4.81 s |
| release 0.9.98.3+809 f6921637a | 3.47.7 | 5.45 |
| da2bb8f16 (10.11) | 3.47.9 | 5.54 |
| 405ceacaf (19.11) | 3.47.9 | 5.90 |
| a50d4481a (21.11) | 3.47.9 | 5.68 |
| eae9a6be5 before / after (22.11) | 3.47.9 | 5.85 / 5.97 |
| 48c45ac18 #5612 before / after (22.11) | 3.47.9 | 6.13 / 6.21 |
| 97d98103c / 1ab83a4d8 (22.11) | 3.47.9 | 5.93 / 7.09, rerun 6.34 |
| c2d5d76ab (24.11) | 3.47.9 | 6.81 |
| bb9980872 (2.12, before SDK upgrade) | 3.47.9 | 7.03 |
| cb75f8faa #6571 SDK upgrade | 3.50.1 | 7.09 (SDK costs nothing) |
| 3dd5506b6 (3.12 04:40) | 3.50.1 | 7.55 |
| before #6471 (862228e35^1) | 3.50.1 | 7.23 / 7.29 |
| **#6471 alias family rules (862228e35)** | 3.50.1 | **8.50 / 8.37 (+16%, twice)** |
| #6631 58db520b5 (next merge) | 3.50.1 | 7.74 / 7.92 |
| 145c5333e (3.12 18:34) | 3.50.1 | 8.59 |
| 4cb1fca67 (7.12) | 3.50.1 | 8.47 |
| 32f2e7431 (11.12) | 3.50.1 | 8.18 |
| c3e5ff780 (16.12) | 3.50.1 | 8.10 |
| e34af2750 (27.12) | 3.50.1 | 8.75 / 9.21 |
| upstream/dev 26b643ca2 (29.12) | 3.50.1 | 8.55 |
| dev + open #8385 + #8437 | 3.50.1 | 8.26 |
| dev + #8411 (e29e1b036) | 3.50.1 | 8.84 ("גמרא שבת ב א" 180 vs 133 ms) |

Conclusion so far: find-ref per letter is ~57% slower on dev than release 0.9.98.3 (5.45 -> 8.55 s). Since 27.12: no regression.
It is a creep over Nov–Dec, not one PR; the only sharp, repeated step is #6471 (alias family rules, +16%).
Measured in JIT test mode, not in an AOT profile build: confirm the ratio in a Linux profile build before a fix.

## next
1. Per-stage counters (Stopwatch + counts) in FindRefRepository._findRefs/_findRefsForQuery, ReferenceBooksCache.search /
   BookTitleIndex (alias expansion bookAliasesOf(...aliasRules) from #6471), and worker round-trips per letter; dev vs 66297e22f.
2. Fix the biggest stage at the root with a deterministic count test (round24 rules), keeping #6471's aliases.
3. NOT DONE: the other perf29-reg scenarios (launch, restore 15 tabs, text book cold/warm, tab switch, library search, full-text
   search, commentary panel, scroll 200 lines): Linux profile builds of f6921637a (Flutter 3.47.7) and dev (3.50.1) under Xvfb, v44.
