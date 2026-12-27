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
heartbeat: 2026-12-27T08:07:32Z
done so far:
- branch test/text_book -j2: 4166 pass / 1 skip / 0 fail; base suite running (/tmp/qa/base.log)
- analyze/format/ui_lint clean; merge-tree vs dev + 50 open PRs: no new conflict
- own scroll test (slow repo 5/40/150 ms, steps +-1/3/8, warm on/off): branch never more placeholder frames than dev, far fewer requests
- concern under check: first window 80/180 -> 120/260 is awaited before the first TextBookLoaded => time to first text; measuring with real v44 (/root/db/seforim.db) probe test/perf/zz_qa_open_probe_test.dart (copy in /tmp/qa)
next: interleaved base/branch open-probe runs, then verdict
done: prbody/load-reader-qa 4ac5bcb349a90189242e8e3600c1d33830dd145a (2026-12-27T08:29:58Z)
