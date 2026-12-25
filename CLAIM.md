claim: qa-btn-settings1
time: 2026-12-25T08:02:58Z
worker: 00-A
instructions: WORKER.md 2a + QA.md + notes/btn.md §0 + notes/round24.md
will: independent QA of perf/settings-btn-settings1 (prbody/btn-settings1-fix)
next: review diff, test fails on base, rebuild/equality checks
progress 2026-12-25T08:05:00Z: code review clean (all 7 late fields read only inside their card); late_rebuild test fails on base (4) passes on branch. running: flutter test -j 1 test/settings on branch then base (/tmp/qa_*.log)
next: counts, analyze/format/ui_lint, merge-tree vs dev + open PRs, real-app look
done: prbody/btn-settings1-qa 085d781f2fd41d03ac24dce38b5c0f9771e672f0 (READY) 2026-12-25T08:24:52Z
