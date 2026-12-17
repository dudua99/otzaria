2026-12-17T20:09:02Z worker 00-E: fix #7657 (calendar dual-time cards: digits not centered under sub-label)
wip: wip/fix-7657 7cd866f97 (test 9de13a8a6 + fix 7cd866f97, on upstream/dev e9d50c3de)
instructions: FIX.md + notes/7657.md (cloud-notes)
done so far:
- root cause: seconds marker (9eac33c22) is part of the centered time string; label centered alone (589e3f452). Test offset = half marker width.
- test test/tools/calendar/widgets/calendar_zman_time_centered_test.dart fails on dev 3/3 (8px FlutterTest font), passes after
- suites: test/tools/calendar branch 642/0 fail/12 skip vs base 639/0/12; personal_tools_responsive + test_shards 263 pass both
- analyze/format clean, ui_lint --check 0 new; merge-tree clean vs dev and all 72 open PRs (only #7577 touches file, clean)
- env: apt libgtk-3-dev needed for super_native_extensions
next: real shots per notes/linuxshots/SHOTS.md (building env now), then prbody/7657-fix
heartbeat: 2026-12-17T20:13:43Z building BEFORE app (flutter test integration_test/shots_7657_test.dart -d linux in /home/user/base, test file saved in prbody later)
done: 2026-12-17T20:23:04Z prbody/7657-fix 1082da89f7b27b82481753bf9f00b9631c032efa (branch fix/zmanim-dual-time-centered-7657 @ 7cd866f97, shots qa-shots/7657-real @ 21212a79a)
