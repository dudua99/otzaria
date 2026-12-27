claim: fix-load-font
started: 2026-12-27T10:54:47Z
worker: 00-W7
what: perf load-font: buildWhen of outer SettingsBloc builder in _buildReader + live read in LoadContent (62b8b87cc) on new dev, measure normal/weak 14 text tabs
instructions: FIX.md + notes/round24.md + notes/load27.md + QUEUE.md line load-font
wip: wip/fix-load-font (to come)
done so far:
- branch perf/reader-font-buildwhen-load-font from upstream/dev e34af2750: lib diff = c73895501..62b8b87cc (applies cleanly); new test file test/text_book/view/text_book_reader_font_build_test.dart (harness of load-hidden test, only the 2 load-hidden2 tests)
- Flutter 3.50.1 in ~/flutter; apt CI deps installing
next: commit test (fail on dev) + fix, push wip; then build profile probe (wip/fix-load-hidden2 hidden_tabs_probe.dart) for dev / dev+font / dev+font+load-hidden, 5 runs each normal + 1 weak
progress 11:40Z:
- pushed perf/reader-font-buildwhen-load-font = wip/fix-load-font @ f14ef8c49 (test 0df85051a fails on dev Expected 0 Actual 1; passes on branch)
- env: ~/probe/setup_linux_probe_env.sh (from perf/action-probe-btn) done; library v44 via fetch_real_library.sh
- building profile probe (wip/fix-load-hidden2:hidden_tabs_probe.dart) in 3 worktrees: dev e34af2750, font f14ef8c49, font+load-hidden (diff 5d32e38bf..c73895501 lib applied on f14ef8c49)
- run: htrun.sh from wip/fix-load-hidden2 with HT_NOMARK=1, 5 alternating runs normal + 1 weak each
next: measurements, then VERDICT/BODY
progress 11:25Z: tests branch 41 files (importers of text_book_screen/reading_screen) 654 passed 0 failed. Measuring now: /home/user/m/runall.sh (dev/font/fh x5 + weak x1, ~40 min); bundles /home/user/m/bundle-{dev,font,fh}; summary /home/user/m/med.py
next: base test run on dev worktree ~/wt-dev after the measurement; then VERDICT/BODY
heartbeat: 2026-12-27T11:19:24Z (loop)
heartbeat: 2026-12-27T11:34:27Z (loop)
heartbeat: 2026-12-27T11:49:30Z (loop)
progress 12:15Z: measured dev/font/fh x5 + weak (data wip/fix-load-font 2d45adf56 load-font-data/MEDIANS.txt). RESULT: font alone ~0 (font-size-up builds 37,260 -> 37,200, 184.6 -> 183.5 ms); font+hidden 21,758 builds, 99.8 ms. base tests 40 files 652/0, branch 41 files 654/0. merge-tree clean vs open PRs (#6220 same as dev).
running: load-hidden-only bundle (/home/user/m/runh.sh) 5+1 runs, for the full table
next: VERDICT (load-font alone NOT worth it; keep load-hidden) + BODY, prbody/load-font-fix
heartbeat: 2026-12-27T12:04:32Z (loop)
done: prbody/load-font-fix 7ef87e1a3 (NOT READY: no win alone; keep load-hidden, +84 ms on top). data wip/fix-load-font 950cdc671
