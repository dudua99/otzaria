claim: qa-btn-reader3
time: 2026-12-24T18:06:08Z
worker: 99-U9
instructions: WORKER.md + notes/btn-reader3.md + notes/round24.md + notes/btn.md section 0
next: read handover, set up env
progress 2026-12-24T18:10:17Z:
- takeover of claim-old/qa-btn-reader3-2412-3 (99-U1, stopped 17:00Z); branch perf/reader-rebuilds-btn-reader3-qa @ 844c5bac1 unchanged
- env: flutter fork via tool/ci/setup_flutter_sdk.py, probe env ok, library v44 downloading
- scenario qa-local/qa_equal_test.dart pushed to wip/qa-btn-reader3 (all SmartTextWidget texts per line; QA_PASS=A|B; R3_BOOKS=title|title)
next: builds /work/dev (321f6da86) and /work/br; run equality משנה ברורה on dev and branch (A then B); then weak 3+3; widgets of open ברכות 3+3; prbody
heartbeat: 2026-12-24T18:25:51Z (loop)
progress 2026-12-24T18:26:10Z:
- code review of 321f6da86..844c5bac1 lib/: kept fields are menu-only (menu reads live bloc state), currentTitle (no item reads it), or line-diffed (divineNames.spansAt, bodyAnchorLinksAt incl. shownCommentators); card only on selected items; anchor styles depend on links identity (full clear). OK.
- KEY FINDING on the מ"ב differences: dev ALSO differs (old harness, pass A: 113 of 117 lines). Cause = harness: the scrolled snapshot holds lines of a SECOND CombinedView (ביאור הלכה companion) keyed by overlapping line indices (scrolled 'line 4' = '<h1>ביאור הלכה</h1>...'); DB heRef proves the fresh reader is right (line 157 = ד,סא; line 4 = הקדמה ב). qa-local/equal-mb-dev-oldharness.txt in wip.
- harness fixed (only the CombinedView whose tab is the probed tab), pushed wip a779422d0
- running: equality מ"ב pass A+B on dev and branch with the fixed harness (/work/res/equal-mb-{dev,br}.txt)
next: compare; then weak 3+3 alternating with qa-local/qa_timing_test.dart (scroll gemara, scroll SA, open gemara, line click, right click) + --count-builds for open ברכות widgets; prbody
heartbeat: 2026-12-24T18:40:53Z (loop)
progress 2026-12-24T18:43:46Z:
- EQUALITY SETTLED: fixed harness, מ"ב pass A (40 places) + B (10 places, commentators changed): dev 237 lines 1 diff, branch 237 lines 1 diff — same line 253, only class link-anchor-active (test pointer hovering). Old 60/29 diffs = ביאור הלכה companion lines (second CombinedView) mixed in. Files qa-local/equal-mb-*.txt
- merge-tree: clean vs dev 50143c7e2 and PRs 8046 7939 8120 7528 8144 8114 8160 8163
- running /work/seq-time.sh: normal count-builds 3+3 alternating (open gemara, line click, right click), then weak 3+3 alternating (qa_timing_test.dart, all 5 actions); results /work/res/t
next: compare (python3 tool/perf_probe/compare_action_probe.py), prbody/btn-reader3-qa
heartbeat: 2026-12-24T18:55:56Z (loop)
heartbeat: 2026-12-24T19:10:59Z (loop)
progress 2026-12-24T19:25:14Z:
- counts normal 3+3 (qa_timing_test.dart --count-builds): open ברכות 12,682 vs 12,672 widgets (no growth; SmartTextWidget 120=120); line click 3,011 -> 1,600 (SmartTextWidget 31 -> 1); right click 3,440 -> 2,047 (30 -> 0). qa-local/t/count-*
- weak 3+3 done (qa-local/t/weak-*.tsv): SA ui_cpu 11,012 -> 9,068 (-18%), max_build 104 -> 81; ברכות ui_cpu 8,198 -> 7,652 (-7%); clicks within noise. Rounds 4-5 running (/work/seq-more.sh), then branch equality on ברכות|SA|בראשית|שבת (A+B)
next: med.py over 5+5, equality result, prbody/btn-reader3-qa
heartbeat: 2026-12-24T19:26:01Z (loop)
progress 2026-12-24T19:40:18Z:
- weak 5+5 done (qa-local/t/weak-medians.txt); dev tests 8 fail/5 pass, branch 13/13; draft VERDICT/BODY in wip qa-local/draft (verdict READY)
- running: branch equality fixed harness on ברכות|SA|בראשית|שבת A+B (ברכות A: 45 places 460 lines 0 diff)
next: fill section 1b + EQUAL-TABLE, push prbody/btn-reader3-qa, done
heartbeat: 2026-12-24T19:41:03Z (loop)
heartbeat: 2026-12-24T19:56:05Z (loop)
done: prbody/btn-reader3-qa 290badb (READY; equality 250 places / 2,350 lines, 0 real differences; weak 5+5: SA scroll UI CPU -11%; clicks within noise, counts halve)
