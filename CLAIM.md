claim: worker 00-D, item 7496i2
instructions: WORKER.md + FIX.md + QUEUE line 7496i2
wip: wip/fix-7496i2 713658a0e298ed41ffbb349e44592dcc86e70482
done so far:
- f477df3c3 failing test (category_progress_test: ring not bar) — fails on e4bf5d3d6
- 215402ed1 fix: _CycleRing -> shared ProgressRing (widgets/progress_ring.dart), CategoryProgressBar -> CategoryProgressRow (ring + detail text) — 5/5 pass
- 713658a0e ui_lint baseline: the 5 ring entries moved file/scope (counts unchanged, 0 new)
running: related suites (50 files) branch+base (/tmp/runrel.sh); real shots BEFORE build (Linux Xvfb, v41) — test file at /tmp/env/shots/shots_7496_test.dart (not pushed; local only)
next: AFTER shots, push qa-shots/7496i2-real, push commits to feat/category-progress-7496, prbody/7496i2-fix
heartbeat: 2026-12-19T19:57:03Z
heartbeat: 2026-12-19T20:08:18Z (loop)
2026-12-19T20:10:39Z done: prbody/7496i2-fix 6b53a33b8 (READY; feat/category-progress-7496 @ 713658a0e; shots qa-shots/7496i2-real e2b9efbf0)
