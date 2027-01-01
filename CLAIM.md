claim: 2027-01-01T13:03:34Z worker 00-A
will do: histws0101 bug per FIX.md + notes/jan01.md section histws0101 (branch fix/history-workspace-switch)
instructions: FIX.md + notes/jan01.md histws0101

progress 2027-01-01T13:09:35Z:
wip: wip/fix-histws0101 (will push test + fix)
done so far:
- read prbody/hist0101-fix + wip/fix-hist0101 probe. Fix plan: separate BlocListener in reading_screen for CaptureStateForHistory; skip when WorkspaceBloc.isChangingTabs AND current tab not in previous tabs (switch = clones; move keeps capturing remaining tab). _syncPageController untouched.
- test: test/tabs/reading_screen_workspace_switch_history_test.dart (real ReadingScreen, real Tabs/Workspace blocs)
next: run test on dev (expect switch test fail), then fix, related tests, push.
