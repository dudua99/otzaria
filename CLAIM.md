claim: 2027-01-01T13:03:34Z worker 00-A
will do: histws0101 bug per FIX.md + notes/jan01.md section histws0101 (branch fix/history-workspace-switch)
instructions: FIX.md + notes/jan01.md histws0101

progress 2027-01-01T13:09:35Z:
wip: wip/fix-histws0101 (will push test + fix)
done so far:
- read prbody/hist0101-fix + wip/fix-hist0101 probe. Fix plan: separate BlocListener in reading_screen for CaptureStateForHistory; skip when WorkspaceBloc.isChangingTabs AND current tab not in previous tabs (switch = clones; move keeps capturing remaining tab). _syncPageController untouched.
- test: test/tabs/reading_screen_workspace_switch_history_test.dart (real ReadingScreen, real Tabs/Workspace blocs)
next: run test on dev (expect switch test fail), then fix, related tests, push.

progress 2027-01-01T13:13:21Z:
wip: wip/fix-histws0101 d1aca527b (test e5de1b269 fails on dev, passes with fix)
done so far: test + fix committed and pushed. 
running now: related tests (145 files from grep ReadingScreen|WorkspaceBloc|HistoryBloc in test/) on branch and on base worktree ../base (upstream/dev b06af8482). Re-run: flutter test -j 1 $(cat related list)
next: compare counts, analyze, ui_lint, merge-tree vs open PRs, prbody/histws0101-fix.
heartbeat: 2027-01-01T13:28:24Z (loop)

done: prbody/histws0101-fix d2c8c1bd8 (READY, branch fix/history-workspace-switch @ d1aca527b) 2027-01-01T13:38:45Z
