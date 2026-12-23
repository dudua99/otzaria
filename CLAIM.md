claim: fix-7119n
time: 2026-12-23T12:06:36Z
worker: 99-U10
what: #7119 tab released inside window opens new window; split only near side edges
instructions: WORKER.md + FIX.md + notes/7119n.md + notes/in/7119.md + prbody/7119z-fix
wip: wip/fix-7119n (none yet)
next: read thread + code
update 2026-12-23T12:07:44Z:
done so far: read thread, notes/7119n.md, 7119z VERDICT; code map: PaneDropTarget (DragTarget, split halves), reading_screen _buildPaneTree, tab_context_menu _moveTabsToNewWindow (menu path), cross_window_tab_drag handleDroppedOutside (isSelf -> nothing)
plan: PaneDropTarget edge fifth -> split, middle -> new window via shared public moveTabsToNewWindow (menu path) when canOpenWindows && tabs>1 && tab top-level && mouse drag
next: implement + failing widget tests in test/tabs/pane_drop_*
update 2026-12-23T12:13:56Z:
done so far: implementation in working tree (not pushed yet), tests written in test/tabs/view/pane_drop_target_test.dart; flutter test blocked by super_native_extensions native build needing libgtk-3-dev -> installing
next: run tests on branch + base, commit test then fix to wip/fix-7119n
update 2026-12-23T12:17:33Z:
done so far: branch feat/tab-drop-new-window-7119 @ ee05590a2 pushed (test 93867f1cd + fix); new tests pass (pane_drop_target 51, integration 21)
running: related 34 test files -j 1 on branch (log /tmp/w/branch_tests.log), then on base worktree
next: base run, ui_lint, merge-tree vs open PRs, BODY/VERDICT
done: prbody/7119n-fix be35566fdead977327da80b7b9f9e52d7a4459cd (2026-12-23T12:31:29Z); branch feat/tab-drop-new-window-7119 @ ee05590a2; REAL SHOTS NEEDED noted (may follow in qa-shots/7119-real)
done: prbody/7119n-fix 21a31257c573054cf96f98305b806151146a0c79 (2026-12-23T12:46:07Z) with real Linux shots qa-shots/7119-real 1c8f31beb
