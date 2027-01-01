claim fix-speed96
start: 2027-01-01T23:27:02Z
worker: 00-B
instructions: FIX.md + notes/round29.md perf29 rules + notes/jan01.md section speed96
wip: wip/fix-speed96 (after first commit)
done so far: -
next: read ReadingScreen inactive save path (fd9b73c3b), find what is written when nothing changed
heartbeat: 2027-01-01T23:33:57Z
done so far: code read: ReadingScreen.didChangeAppLifecycleState saves history (FlushHistory -> worker mutate) + SaveTabs (jsonEncode all tabs + sqlite upsert) on inactive/hidden/paused, no "unchanged" mark anywhere; minimize+restore = 5 saves (3 down + hidden,inactive up). Candidate: AppLifecycleListener onInactive/onHide/onPause only (as speed91). Test test/tabs/reading_screen_lifecycle_save_test.dart written. env: flutter 3.50.4, libgtk-3-dev.
next: run test dev vs branch, push wip, measure time of one save, related suites
heartbeat: 2027-01-01T23:38:56Z
wip: wip/fix-speed96 07602d6d9 (test e5ba68623 fails on dev 5 vs 3, passes on branch; change 07602d6d9)
running: /tmp/w/suite.sh = flutter test -j 2 test/tabs test/history + main_window_selection_keep + find_ref_selection_keep, branch then dev
next: measurement test (local, test/zz/measure_save_test.dart: real sqlite, 200 history, 15 tabs), merge-tree vs open PRs, analyze, prbody
done: prbody/speed96-fix 914c9e6, branch perf/saveinactive-0102 @ 07602d6d9 (2027-01-01T23:52:49Z)
