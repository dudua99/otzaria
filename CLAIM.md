claim: qa-7119q
time: 2026-12-23T12:41:03Z
worker: 99-U9
what: independent QA of prbody/7119n-fix (feat/tab-drop-new-window-7119) per QA.md + notes/7119q.md
instructions: QA.md + notes/7119q.md + notes/7119n.md
wip: wip/qa-7119q
next: setup flutter, read branch diff
---
2026-12-23T13:03:23Z progress
done so far:
- branch qa @ ee05590a2; related tests (37 files) branch 874 pass/0 fail, base 854/0; new tests fail compile on base (edgeDropSideFor, canDropToNewWindow)
- code review: pointerDragAnchorStrategy -> offset = pointer; accepted drop goes via onDragEnd (no onDroppedOutside) -> one window; horizontal strip selects on pointer-up, vertical on tap -> drag of non-shown tab does not activate (same as dev); vertical strip uses same _DraggableTab -> TabDragPointer set
- Linux env set up (WPE, libs, library v41 + index)
next: real-app shots of 7119 (integration test with drag), then analyze/format/merge-tree, BODY/VERDICT
heartbeat: 2026-12-23T13:19:30Z (loop; building linux app for real shots)
---
2026-12-23T13:21:34Z done: prbody/7119q-qa 7f71acc2fb71ed9eef83e57d79d2788ad56ba569 (READY; shots qa-shots/7119q-real fa1f3d3b2)
