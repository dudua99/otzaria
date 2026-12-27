claim: qa-load-reader
time: 2026-12-27T07:36:33Z
worker: 00-D
instructions: WORKER.md + QA.md + notes/load27.md (load-reader) + prbody/load-reader-fix VERDICT
plan: independent QA of perf/reader-loads-load-reader @ 84217ca52
heartbeat: 2026-12-27T07:46:16Z
done so far:
- flutter 3.50.1 in /root/flutter, libgtk-3-dev needed for super_native_extensions build
- repro test content_window_reread_test.dart: base 1 pass / 2 fail (1408 reread, 30 vs 9), branch 3/3
- root cause 84fdad04c confirmed (threshold beyond the window)
next: own quality test (placeholders while scrolling with slow repo), test/text_book suites base vs branch, analyze/format/ui_lint, merge-tree
