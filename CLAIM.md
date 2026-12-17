claim fix-7666 by worker 00-D
instructions: FIX.md + notes/7666.md
wip: wip/fix-7666 c93c60d5c (test 0932e9d3d + fix c93c60d5c on upstream/dev e0293da15)
done so far:
- root cause: Flutter SelectionUtils.adjustDragOffset maps a point level with a line but beside the text to paragraph start/end (RTL left -> paragraph start)
- fix: lib/widgets/selection/selection_edge_row_clamp.dart clampEdgeToTextRow, used in DragPreservingSelectableRegion (_DeferredSelectable) and PenSelectionGestures; new tests pass (4)
- running: suites branch vs base: /home/user/work/suite.sh <dir> <log> over test/text_book test/widgets test/pdf_book test/tzurat_hadaf test/book_common -j 1
next: suite counts, ui_lint, merge-tree vs open PRs, real shots per notes/linuxshots/SHOTS.md, prbody/7666-fix
heartbeat: 2026-12-17T12:42:33Z
progress 2026-12-17T12:48:26Z: ui_lint 0 new, format ok, merge-tree vs 56 open PRs no new conflicts. Real shots: worktree /home/user/shotwt, run script /home/user/work/shots/run.sh <before|after>, test integration_test/shots_7666_test.dart (pushed later to prbody/7666-shots). BEFORE build running.
heartbeat: 2026-12-17T12:57:33Z (loop, suites running)
