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
2026-12-18T08:36:40Z progress
wip: wip/fix-7715r2 bb425e9ea
done so far:
- tests 86eb09830: 3 of 4 new tests FAIL on old head e7a52f166 (+merge), all pass after fix bb425e9ea; round-1 suites (in_process_tab_drop_test, tab_context_menu_test) pass
next: flutter analyze + related suites -j1 (test/core/windowing test/navigation test/tabs) on branch vs upstream/dev worktree ../base; ui_lint; merge-tree with #7417/#7074; then prbody/7715r2-fix
heartbeat: 2026-12-18T08:51:42Z (loop)
2026-12-18T08:57:49Z done: prbody/7715r2-fix f7455372f8fb73c89c85eb0a76b1e3249b9786b4 (READY; branch fix/close-emptied-window-7715-r2 @ bb425e9ea1f7d9fd36ae0959cf8be97e488b4a67)
