claim: 2027-01-01T12:05:59Z worker 00-G
what: years8670 fix (#8670 repeat for N years)
instructions: FIX.md + notes/jan01.md section years8670
wip: wip/fix-years8670 (not yet)
done so far: -
next: setup flutter, read wip/fix-rerepro0101 test/zz_rr/p8670_test.dart
heartbeat: 2027-01-01T12:17:30Z
wip: wip/fix-years8670 4f92d8c84
done so far:
- failing test test/tools/calendar/models/calendar_event_recurring_years_test.dart (4 fail on dev b06af8482, 3 guards pass)
- cause: calendar-year check from 413df5fc5 (only annual then), weekly/monthly added later; Google UNTIL = base+N inclusive (annual N+1)
next: fix: one exclusive end CustomEvent.recurringYearsEnd used by _occurrenceInEffect + google _buildRecurrenceRule (UNTIL = end-1 day)
heartbeat: 2027-01-01T12:19:33Z
branch fix/recurrence-years-8670 396ef20b6 (test becd1f6a4 + fix); wip/fix-years8670 has an older test commit only
running: related tests (list = test/tools/calendar + importers of calendar_event/google repo/cubit) on branch and ../base8670
next: counts, analyze, ui_lint, merge-tree, prbody
done: prbody/years8670-fix 9897044aa (branch fix/recurrence-years-8670 396ef20b6) 2027-01-01T12:32:21Z
