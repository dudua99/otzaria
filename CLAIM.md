claim fix-7715r2
claimed: 2026-12-18T08:27:19Z worker 00-B
will do: round 2 of #7715 per FIX.md + notes/7715.md ROUND 2; new branch fix/close-emptied-window-7715-r2; result prbody/7715r2-fix
instructions: FIX.md + notes/7715.md
2026-12-18T08:33:55Z progress
wip: wip/fix-7715r2 86eb09830
done so far:
- branch = e7a52f166 (old PR head) + merge upstream/dev 1ac6201a7 (9fe0b8a69), + test commit (4 tests in in_process_tab_drop_close_test.dart group #7715)
- env: apt install libgtk-3-dev needed for super_native_extensions build hook
next: run tests on old head (expect 3 fail), then fix: conditional close (onlyIf) through ViewWindowEntry.requestClose -> closeHandler -> ViewWindowCloseFlow.run, re-checked after queue/confirm/flush right before endSession; condition = same bloc not closed, tabs empty, no pending AddTab/OpenOrFocusTab (TabsBloc.hasPendingOpens)
