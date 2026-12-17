2026-12-17T19:58:31Z worker 00-E: fix #7657 (calendar dual-time cards: digits not centered under sub-label)
wip: wip/fix-7657 7cd866f97
instructions: FIX.md + notes/7657.md (cloud-notes)
done so far:
- root cause: seconds marker (9eac33c22) is part of the centered time string; label centered alone (589e3f452). Test offset = half marker width.
- test test/tools/calendar/widgets/calendar_zman_time_centered_test.dart fails on dev (8px FlutterTest font), passes after fix (phantom transparent marker on the other side in _timeText)
- env: needs apt libgtk-3-dev for super_native_extensions
next: related suites (test/tools/calendar) branch vs base, analyze/format/ui_lint, merge-tree, real shots per notes/linuxshots/SHOTS.md, prbody
