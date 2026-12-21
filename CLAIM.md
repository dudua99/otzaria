claimed: 2026-12-21T20:00:34Z worker 99-U8
item: 7959 bug — Matrix4 entries must be finite (selection toolbar follower)
instructions: FIX.md + notes/7959.md + notes/in/7959.md
wip: wip/fix-7959 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T20:18:29Z
wip: wip/fix-7959 295a6ea81 — branch fix/selection-toolbar-follower-finite-7959
done so far:
- REPRODUCED in widget test test/widgets/selection/offscreen_selection_toolbar_test.dart (fails on base: Matrix4 entries must be finite; toolbar follower offset NaN)
- root cause: kept-alive offscreen page gets zero paint transform (RenderSliverMultiBoxAdaptor.applyPaintTransform setZero); SelectionOverlay.showToolbar builder computes -localToGlobal(0)=NaN when rebuilt offscreen (trigger in test: MaterialApp theme rebuild)
- fix: lib/widgets/selection/offscreen_selection_toolbar.dart guard (ContextMenuController.removeAny when page becomes offscreen) used in main_window excludeOffscreenPagesFromFocus + reading_screen tab pages
next: suites branch vs base, analyze/format/ui_lint, merge-tree, BODY/VERDICT
heartbeat: 2026-12-21T20:23:39Z — running suites test/navigation test/tabs test/widgets/selection test/text_book/view/selection -j 1 on branch and base (../base worktree)
done: prbody/7959-fix c18e370 (2026-12-21T20:33:39Z)
