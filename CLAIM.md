claim: 2026-12-31T23:02:00Z worker 00-A
item: cal8670 (#8670 recurring calendar event lost after notification click)
instructions: FIX.md + notes/dec31.md section cal8670
wip: wip/fix-cal8670 (not yet)
done so far:
- claimed
next: read issue, map writers of calendar store
heartbeat: 2026-12-31T23:05:15Z
- finding: only CalendarAlertsOwner writes key-calendar-events (plus settings reset). Windows 2nd instance exits in runner (mutex) -> no 2nd writer.
- finding: tag 0.9.98.3+809 Google sync (singleEvents=true) maps every expanded instance of an uploaded local series onto the local event by otzaria_event_id -> base date jumps to the LAST instance in the window (now+365d), googleEventId=instance id: today's and all near repeats vanish. Fixed on dev by adbb34f82 (18.12, palmoni5, test 'expanded instances do not overwrite an uploaded local series'); tag does NOT contain it.
next: prove on tag with a test (worktree ../tag), prove dev repairs an already-damaged stored event; then prbody NOT READY ALREADY FIXED + NEEDS REPORT (google enabled?)
done: prbody/cal8670-fix 00d3319b5 (2026-12-31T23:13:19Z) NOT READY / ALREADY FIXED adbb34f82 + NEEDS REPORT
