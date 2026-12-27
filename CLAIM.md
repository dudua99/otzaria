claim: re8320 fix
time: 2026-12-27T09:56:00Z
worker: 00-W4
plan: fix CI red tests of PR #8320 (focus on show after hidden tab), per FIX.md + queue row
wip: (none yet; branch perf/reader-loads-load-reader @ 84217ca52 on origin)
instructions: FIX.md + queue row re8320
done so far:
- reproduced: 5 failures in test/tabs/reading_screen_text_input_focus_test.dart on branch (Linux, flutter 3.50.1)
- env: needs apt libgtk-3-dev for super_native_extensions
next: find why focus on show depends on content reload
