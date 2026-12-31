claim: 2026-12-31T16:13:00Z worker 00-B
item: grip8467b fix
instructions: WORKER.md + FIX.md + notes/dec31.md section grip8467b (and grip8467)
wip: wip/grip8467b (from 2084ecc6f)
done so far: -
next: setup flutter, read branch feat/workspaces-drag-order-8467 @ 2084ecc6f

update 2026-12-31T16:30:55Z:
wip: wip/grip8467b a39282cc4 (messy split, do not use); clean branch feat/workspaces-grip-edge-8467 @ 18e7b412a (test commit + fix commit on 2084ecc6f). Ignore feat/workspaces-drag-handle-8467b (stale, delete refused).
done so far:
- lib/widgets/lists/reorder_handle.dart (ReorderHandleRow hit-all stack, ReorderHandle, 50 ms held drag); row ReorderDraggable removed; plugin_reorder_draggable back to dev
- test/workspaces/workspaces_view_test.dart: 40/40 pass on branch; 4 new tests fail on 2084ecc6f
next: related suites branch vs 2084ecc6f, analyze/format/ui_lint, merge-tree, real shots (notes/linuxshots/SHOTS.md) -> qa-shots/8467-grip-real2, prbody

heartbeat 2026-12-31T16:35:41Z: running related suites (branch + base 2084ecc6f, /tmp logs) and real-app BEFORE shots build (integration_test/shots_8467b_test.dart from prbody/drag8467-shots harness, adapted; kept in prbody when done)

heartbeat 2026-12-31T16:50:46Z: suites done (branch 625/0, base 618/0), flutter analyze clean, ui_lint 0 new, merge-tree clean vs dev + 73 open PRs. Shots: final before/after runs in progress (/tmp/w/both.sh). next: push qa-shots/8467-grip-real2 + prbody/grip8467b-fix

done: prbody/grip8467b-fix 7da2b4419 (branch feat/workspaces-grip-edge-8467 @ 18e7b412a, shots qa-shots/8467-grip-real2 @ 5386e899b) 2026-12-31T16:55:26Z
