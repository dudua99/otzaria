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
progress 2026-12-17T13:11:57Z: real shots DONE qa-shots/7666-real 1cc72c71b (before collapses to paragraph start, after stays at line end). Fix commit message reworded locally (c825101ed, same tree as c93c60d5c) — final branch = 0932e9d3d + reworded fix. Draft BODY at /home/user/work/out/BODY.md (local). Suites still running.
next: suite counts branch vs base, push fix/page-shape-selection-drag-outside-7666, prbody/7666-fix
heartbeat: 2026-12-17T13:12:36Z (loop, suites running)
heartbeat: 2026-12-17T13:27:39Z (loop, suites running)
heartbeat: 2026-12-17T13:42:42Z (loop, suites running)
done: prbody/7666-fix fa24496090e8c21dcf58011fef987fc0ae3ff191 (branch fix/page-shape-selection-drag-outside-7666 @ c825101ed, shots qa-shots/7666-real 1cc72c71b) 2026-12-17T13:57:22Z
