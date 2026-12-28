claim: fix-8387
time: 2026-12-28T10:57:52Z
worker: 00-W1
what: notes/new28.md section 8387 - bottom nav labels in narrow window (issue 8387)
instructions: FIX.md + notes/new28.md 8387
heartbeat: 2026-12-28T11:05:05Z
done so far:
- root cause hypothesis: Flutter NavigationBar label Text has no maxLines; when the label does not fit its slot (onlyShowSelected, or stale measurement), it wraps to 2 lines and a long word is broken mid-word; _NavigationDestinationLayoutDelegate centers icon+label, so a 2-line label moves its icon up (uneven heights)
- probe test test/navigation/small_screens/probe_8387_test.dart (fixture gets pinnedTools param) - running, needs libgtk-3-dev for super_native_extensions native assets
next: run probe, then failing test (commit 1), fix = one-line ellipsis labels in _buildBottomNavBar
heartbeat: 2026-12-28T11:14:11Z
- commit 1 c8ee11160 failing test (test/navigation/small_screens/small_screens_bottom_bar_test.dart, 2 tests #8387) + fix commit on wip/fix-8387 (BottomNavLabels.oneLine = DefaultTextStyle maxLines 1 ellipsis around each destination; Material of the bar resets DefaultTextStyle so wrap per destination)
- analyze clean, ui_lint no new
running: flutter test -j 1 test/navigation on branch and on ../base (upstream/dev)
next: counts, merge-tree vs open PRs (8306 8046 8156), real shots at 432 px, prbody
heartbeat: 2026-12-28T11:23:33Z
- test/navigation -j1: branch +791 -1, base +789 -1 (same pre-existing fail navigation_repository_test #1483, root perms)
- conflict: open PR #8156 (mmichaelush) rewrites the same NavigationBar block in main_window -> 1 conflict there (bottom_nav_labels conflict avoided by placing oneLine at class end). Variant on top of #8156 prepared in worktree ../on8156 (fix inside BottomNavLabels.destination)
- shots env: setup.sh done (WPE + lunar libs + libjpeg), library v41 downloading (/home/user/shots/lib.sh)
next: shots harness from prbody/8372-shots shots_8372_test.dart, 432 px window, 5 pinned tools; then prbody
heartbeat: 2026-12-28T11:25:01Z
running: real-app BEFORE build+shots: in /home/user/otzaria detached upstream/dev, integration_test/shots_8387_test.dart (copy of harness, not committed; harness saved on wip after run), flutter test -d linux, window 432x800, Hebrew, 5 pinned tools
done: prbody/8387-fix b0e21094a197e90d6cdeec5bc13b0655b2217a3d (2026-12-28T11:39:25Z) branch fix/bottom-nav-labels-8387 @ 2438a0820, shots qa-shots/8387-real
