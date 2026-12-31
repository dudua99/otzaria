claim qa-drag8467 by worker 00-B at 2026-12-31T08:23:51Z
instructions: QA.md + notes/dec31.md section drag8467, fix branch feat/workspaces-drag-order-8467 @ 320292a86
next: read prbody/drag8467-fix, set up flutter, independent QA
heartbeat: 2026-12-31T08:33:57Z
wip: wip/qa-drag8467 ef962fe78
done so far: found a foreign drag (tab Draggable<OpenedTab> over the docked workspaces flyout) accepted by DragTarget<Object> -> TypeError 'item as Workspace'; test commit + fix (private _ReorderDrag data, same list only). test/workspaces 107/107.
next: check mutateWorkspaces/second window/backup, related suites branch vs dev, analyze/format/ui_lint, merge-tree open PRs, push to feat branch, prbody/drag8467-qa
heartbeat: 2026-12-31T08:43:45Z
wip: wip/qa-drag8467 a1a6b8b9e
done so far: 2nd finding: touch long-press + move opened the row menu, no drag (AppContextMenuRegion long-press beat DelayedMultiDrag). Test 9818f0061 + fix a1a6b8b9e (ContextMenuLongPressOwner + held press like the tab strip: move = drag, release = menu). merge-tree vs 125 recent PR heads: no new conflict. ui_lint 0 new, analyze/format clean.
running: suites /tmp/S.txt on branch and dev (-j 1 json)
next: suite results, rerun touched tests at a1a6b8b9e, push to feat/workspaces-drag-order-8467, prbody/drag8467-qa
heartbeat: 2026-12-31T08:49:48Z (loop, suites running)
heartbeat: 2026-12-31T09:04:52Z (loop, suites running)
done: prbody/drag8467-qa b1355e98b (READY feat/workspaces-drag-order-8467 @ a1a6b8b9e) at 2026-12-31T09:06:12Z
