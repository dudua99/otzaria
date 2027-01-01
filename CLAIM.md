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
