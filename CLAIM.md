claim: qa-7985
time: 2026-12-22T05:40:45Z
worker: 99-U8
instructions: QA.md + prbody/7985-fix + notes/linuxshots/SHOTS.md
wip: none
next: read prbody/7985-fix, run fail-on-base, suites, build linux app for shots
done so far:
- code review lib diff: OK (identity unchanged for old bookmarks; backup merge by identity; only bookmark_screen opens bookmarks)
- running: 85 importer test files branch (/tmp/br7985.log) then base f25feaa3b; setup script /tmp/sh/setup.sh (apt, WPE SDK, lunar libs, libjpeg62, library v41) for real shots
next: shots per notes/linuxshots/SHOTS.md (before=dev f25feaa3b, after=a0e4f5b79), then prbody/7985-qa
heartbeat: 2026-12-22T05:44:28Z (linux build running: /tmp/sh/build.sh in worktree ../shots @ dev f25feaa3b; harness /tmp/sh/shots_7985_test.dart)
