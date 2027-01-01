claim: qa-years8670
time: 2027-01-01T12:37:25Z
worker: 00-D
what: independent QA per QA.md of prbody/years8670-fix (fix/recurrence-years-8670 @ 396ef20b6)
instructions: QA.md + notes/jan01.md section years8670
wip: wip/qa-years8670 (none yet)
done so far: -
next: read fix, run tests vs dev
heartbeat: 2027-01-01T12:48:22Z
done so far: new test fails on dev b06af8482 (4 of 7), passes on branch 396ef20b6; own edge scenarios (31st monthly, 29.2, 30 Cheshvan annual+monthly, Adar I/II with leapAdarMonth, multi-day weekly span, UNTIL+years) all correct
running: flutter test -j 1 on 115 related files, branch (/home/user/otzaria) and dev worktree (/tmp/base); re-run: same command with the list "test/tools/calendar + files importing calendar_event/google_calendar_repository/calendar_cubit"
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/years8670-qa
done: prbody/years8670-qa 466e5d1 (2027-01-01T12:58:52Z) READY, no new commits on fix/recurrence-years-8670 @ 396ef20b6
