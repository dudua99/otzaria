claim fix-grip8467
start: 2026-12-31T13:36:01Z
worker: 00-D
plan: six-dots drag handle in workspaces list on top of feat/workspaces-drag-order-8467 @ a1a6b8b9e, wip/fix-grip8467, shots qa-shots/8467-grip-real
instructions: WORKER.md + FIX.md + notes/dec31.md section grip8467
wip: wip/fix-grip8467 6dd883b5f7694bb6082fdd5a6803d51d4a43c5dc
done so far:
- test commit (6 new tests workspaces_view_test 'ידית גרירה' + items_list_view_test no handle w/o onReorder), 4 fail on a1a6b8b9e
- fix commit: CompactListRow.dragHandle (start side, iconLG, onSurfaceVariant), ItemsListView._ReorderHandle (plain Draggable = immediate on touch, grab cursor, tooltip 'גרור ושחרר לשינוי סדר'); 67/67 pass
next: related tests branch vs base, analyze/format/ui_lint, merge-tree, real shots qa-shots/8467-grip-real
heartbeat: 2026-12-31T13:47:37Z
update 2026-12-31T14:02:55Z: final branch feat/workspaces-drag-handle-8467 @ 2084ecc6f (pushed to origin; 2 commits on a1a6b8b9e). Handle composed into the icon slot in ItemsListView (no CompactListRow change -> no conflict with #8428/#8407). Related tests 863/856 base (+7), analyze/ui_lint clean.
next: real shots qa-shots/8467-grip-real (before a1a6b8b9e vs after 2084ecc6f), then prbody/grip8467-fix
heartbeat 2026-12-31T14:07:05Z: building real app for shots (phase.sh before/after, harness integration_test/shots_grip_test.dart from prbody/drag8467-shots adapted)
done: prbody/grip8467-fix 595a5b5be (2026-12-31T14:18:41Z); branch feat/workspaces-drag-handle-8467 @ 2084ecc6f; shots qa-shots/8467-grip-real @ 0708473e6
