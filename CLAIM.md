claim: speed34
time: 2026-12-31T19:38:15Z
worker: 00-D
instructions: WORKER.md + notes/dec31.md sections speed31, speed34 + notes/round29.md perf29 rules + notes/round24.md + notes/btn.md 7-12
plan: branch perf/screens-3112 on latest upstream/dev; measure library screen (large category) + each settings page + switching, one core
next: setup, read older TABLE.tsv files

update: 2026-12-31T19:43:18Z
wip: wip/fix-speed34 27c181aeb (speed34/speed34_test.dart = scenario, quiet.patch = speed31 probe fix)
done so far: env ready (Flutter 3.50.1 in /root/sw/flutter, library v44 no index, probe tool from perf/action-probe-btn f1509e686 + quiet patch); worktree /home/user/w = perf/screens-3112 on upstream/dev 7c7efc06c
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed34_test.dart --cpu normal --data real --runs 1 --warm 2 --count-builds --out /root/m/trial-normal.tsv (first build ~20 min)
next: read trial, pick candidates (whole-tab setState in library settings tab initState: 4 async setStates), count tests, fixes

update: 2026-12-31T19:59:21Z
done so far: trial on dev 7c7efc06c (wip speed34/trial-normal-dev.tsv): settings open/tabs 100-215 ms ui_cpu, quiet 1-2 s (nothing big). LIBRARY OPEN: quiet ~8.5 s, process CPU ~8 s, only 23 frames; per-thread sampler: llvmpipe (software GL) ~6.5 s + DartWorker 0.6 s + UI 0.5 s.
running: frames run with local per-frame BUILD logging (/root/m/frames-normal.tsv)
next: find what keeps drawing for 8 s after the library opens (cursor blink? animation?), count test + fix

update: 2026-12-31T20:13:16Z
branch: perf/screens-3112 @ 044009073 (999d59a3d count test fails on dev, 044009073 row cache in lib/library/view/library_panel.dart)
done so far: library open 8 s quiet = RtlTextField designed blink (not a target). Expand large folder rebuilt LibraryPanel twice incl. ~30 rows each; arrow key in tree rebuilt every visible row. Fix: _cachedTreeRow (key + inputs record). Test test/library/view/library_tree_rows_rebuild_test.dart.
running: weak run on dev binary (/root/m/weak-dev.tsv)
next: test/library suite branch vs dev; rebuild app with fix, probe 'library expand large/top/collapse' normal x5 before/after count-builds; TABLE.tsv

update: 2026-12-31T20:21:27Z
branch: perf/screens-3112 @ c301c78bd (test 999d59a3d, fix 044009073, comment c301c78bd). test/library 491 pass on branch; 34 other panel test files 756 pass 2 skipped.
weak dev numbers in wip speed34/weak-dev.tsv. after-run builds: expand top 3,823->1,643, expand large 12,950->6,593, collapse 8,131->3,225.
running: after-normal (5 launches) /root/m/after-normal.tsv
next: before-normal with dev library_panel.dart (git show 7c7efc06c:lib/library/view/library_panel.dart > file, rebuild), compare; then profile System tab 55 ms UI run (vm_profile_actions.py from wip/fix-speed31 measure31); TABLE.tsv, BODY, VERDICT

update: 2026-12-31T20:40:24Z
done so far: A/B done (wip speed34/NOTES.md): builds -57/-49/-60% on expand top/large/collapse, real ui_cpu small; arrow key harness 1,171->184 builds, 25->9 ms per press.
running: VM CPU profile of 'settings tab system' (lag_run ~55 ms on normal and weak) /root/m/prof
next: decide on System tab; then BODY.md/TABLE.tsv/VERDICT.md -> prbody/speed34-fix

done: prbody/speed34-fix ea53fb6 (branch perf/screens-3112 @ c301c78bd)
time: 2026-12-31T20:49:19Z
