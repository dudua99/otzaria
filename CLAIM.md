claim: qa-tocamud6457 by worker 00-F at 2027-01-01T10:53:06Z
instructions: WORKER.md + QA.md + notes/jan01.md section tocamud6457
plan: independent QA of prbody/tocamud6457-fix, branch fix/toc-amud-query-6457 @ 881e07780
next: read QA.md, notes, set up flutter
2027-01-01T11:01:43Z done so far: flutter 3.50.1 + libgtk-3-dev (needed for super_native_extensions); new tests fail on dev 2bb43aed6 (-2), pass on branch (+58)
next: own round-trip test 1..499, related test files branch vs base, analyze/format/ui_lint, merge-tree open PRs
2027-01-01T11:13:48Z QA commits pushed on fix/toc-amud-query-6457: d50a4ffc4 (test: "יטו" rejected) + f9c3a069f (fix: sum%100==9 for the ט"ו exception). head f9c3a069f
running: 98 related test files branch vs base (logs /tmp/branch.log /tmp/base.log /tmp/base_clean.log; re-run: flutter test -j 1 $(list of toc/page_map/talmud_daf tests))
next: merge-tree vs dev + open PRs, analyze, ui_lint, prbody/tocamud6457-qa
2027-01-01T11:34:46Z done: prbody/tocamud6457-qa df06e7e67 (READY, branch head f9c3a069f)
