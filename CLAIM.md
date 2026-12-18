claim: fix-7786
worker: 00-D
started: 2026-12-18T09:58:15Z
instructions: FIX.md + notes/7786.md
wip: wip/fix-7786 (none yet)
done so far:
- claimed
next:
- setup flutter, read notes, write failing test
progress 2026-12-18T10:07:59Z:
- wip: wip/fix-7786 c5b57b03e (test only)
- failing test: test/navigation/find_ref_selection_keep_test.dart fails on dev at the 'כשהאיתור פתוח' expect (selection '' once dialog opens)
- env: needs apt libgtk-3-dev for super_native_extensions native asset build; flutter 3.50.1 at /home/user/flutter
- plan: reuse ReadingScreen.rememberSelectionBeforePageHide/restoreSelectionAfterPageShow (#6946) in MainWindowScreen._handleFindRefOpen
next: implement fix in lib/navigation/view/main_window_screen.dart _handleFindRefOpen
progress 2026-12-18T10:14:09Z:
- wip/fix-7786 c3323a75b: test + fix (fix in MainWindowScreen._handleFindRefOpen: rememberSelectionBeforePageHide before dialog, restoreSelectionAfterPageShow after). Test passes on branch, fails on dev.
- running related suites (-j 1) on branch then base (/home/user/base): cmd bash /tmp/runrel.sh <dir> <log> over test files importing main_window_screen/reading_screen/find_ref_dialog + test/find_ref
next: counts, ui_lint, merge-tree vs open PRs, real shots per SHOTS.md, final branch fix/find-ref-keep-selection-7786 (test commit then fix commit), prbody/7786-fix
progress 2026-12-18T10:22:27Z:
- shots env ready (WPE/lunar libs/libjpeg, library v41 DB verified); worktree /home/user/shotwt (detached upstream/dev) with integration_test/shots_7786_test.dart (local only; copy at /home/user/shots)
- running BEFORE shots: bash /home/user/shots/run_phase.sh before (log /home/user/shots/run_before.log); then checkout c3323a75b in shotwt and run 'after'
heartbeat: 2026-12-18T10:29:09Z (loop)
