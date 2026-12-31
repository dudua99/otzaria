claim: fix-drag8467 by worker 00-F at 2026-12-31T07:31:47Z
instructions: FIX.md + notes/dec31.md section drag8467
plan: manual drag reorder of workspaces list (no auto order, no setting), persisted; keyboard move up/down if other lists have it; merge-tree with PR #8407.
wip: wip/fix-drag8467 (not yet)
next: read workspaces_view.dart + workspace model/repository
heartbeat: 2026-12-31T07:42:06Z
wip: wip/fix-drag8467 7087c44ad2
done so far:
- tests (bloc ReorderWorkspaces + view drag/menu/search) + fix (ItemsListView.onReorder, ReorderDraggable generic, ReorderWorkspaces event/handler) on wip.
- branch related tests: 960 pass, 1 skip (test/workspaces test/widgets/lists test/settings/widgets/plugin_reorder_draggable_test.dart test/settings/panels/tools_management_panel_test.dart test/bookmarks test/history test/design_system/responsive/a11y_cross_cutting_test.dart test/design_system/responsive/personal_tools_responsive_test.dart)
next: base run of same tests on upstream/dev worktree; analyze/format/ui_lint; merge-tree vs open PRs (#8407); real shots (notes/linuxshots/SHOTS.md); final branch feat/workspaces-drag-order-8467 (reorder commits: format, tests, lib)
heartbeat: 2026-12-31T08:05:58Z (loop, real-app shots build running)
done: prbody/drag8467-fix c4076c9916 (READY feat/workspaces-drag-order-8467 @ 320292a86; shots qa-shots/drag8467-real, prbody/drag8467-shots) at 2026-12-31T08:19:12Z
