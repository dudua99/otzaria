claim: qa-p24-screens
time: 2026-12-24T07:58:49Z
worker: 99-U8
instructions: WORKER.md + QA.md + notes/round24.md + notes/p24-screens.md + notes/btn.md section 0
next: review perf/calendar-select-p24-screens @5eea0cedf
heartbeat: 2026-12-24T08:00:09Z
done so far:
- code review of 5eea0cedf: buildWhen excludes only selected*/current*/dailyTimes; grid key covers month/week; all 35 fields in props; no defect found yet
next: fail-on-base of calendar_grid_rebuild_test, test/tools/calendar -j1 both (worktree /home/user/base = upstream/dev 4d8293300), analyze/format/ui_lint, merge-tree vs #8113
done: prbody/p24-screens-qa 847c71a (2026-12-24T08:17:30Z)
