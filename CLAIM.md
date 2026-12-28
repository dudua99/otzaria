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
