claim: fix-grip8467c
worker: otzaria worker 00-B
time: 2026-12-31T17:13:21Z
instructions: WORKER.md + FIX.md + notes/dec31.md section grip8467c
plan: drag handle in the list gutter, base feat/workspaces-drag-order-8467 @ 18e7b412a, branch feat/workspaces-grip-gutter-8467

progress 2026-12-31T17:28:23Z:
wip: wip/fix-grip8467c 8ce260c34
done so far:
- test commit d1439abaf (9 new tests fail on 18e7b412a, all pass on 8ce260c34), fix commit 8ce260c34
- env: flutter 3.50.1, apt deps, WPE SDK + lunar libs + libjpeg62, library v44 in ~/.local/share/otzaria (sha ok)
next: real-app shots (harness from prbody/grip8467b-fix REPORT.md), 22 related test files branch vs 18e7b412a, analyze/format/ui_lint, merge-tree, prbody
finding: ScrollablePositionedListScrollbar puts the rail at the START side by design (dev), outside the list, so on a long list the dots sit next to the rail (no overlap, tested)

heartbeat 2026-12-31T17:46:31Z: shots pushed qa-shots/8467-grip-real3 @ 6d34267e9; related tests running (/work/rel.sh); next: move onReorder line in items_list_view_test to avoid #8407 conflict, prbody

done: prbody/grip8467c-fix dc5e48d65c81eeef8981ee4272749747849c93a3 (branch feat/workspaces-grip-gutter-8467 @ b539fbd6a, shots qa-shots/8467-grip-real3) 2026-12-31T17:53:09Z
