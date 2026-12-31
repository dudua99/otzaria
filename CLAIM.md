claim: 2026-12-31T14:36Z worker 00-G
will: QA of prbody/grip8467-fix (feat/workspaces-drag-handle-8467 @ 2084ecc6f) per QA.md + notes/dec31.md grip8467
instructions: QA.md + notes/dec31.md grip8467
done so far:
- author tests: 4 fail on PR head a1a6b8b9e, all 67 pass on branch (workspaces_view_test + items_list_view_test)
- 7 own scenarios (single feedback, drop in place, mouse click opens, right click menu, selected colour, touch tap, row drag outside handle): all pass, no bug found
next: related tests (22 files importing items_list_view/workspaces_view/history/bookmark/compact_list_row/reorder_draggable) branch vs a1a6b8b9e running; then analyze/format/ui_lint, merge-tree, prbody/grip8467-qa
heartbeat: 2026-12-31T14:35:27Z
done: prbody/grip8467-qa 78f5732da 2026-12-31T14:40:10Z
