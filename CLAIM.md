claim: fix-grip8467f by worker 00-G at 2026-12-31T22:35:05Z
what: grip8467f fix per notes/dec31.md section grip8467f, branch feat/workspaces-drag-autoscroll-8467 from 6584a7626
instructions: FIX.md + notes/dec31.md section grip8467f
wip: wip/fix-grip8467f (none yet)
done so far: -
next: read section, reproduce the two limits with a failing test
heartbeat: 2026-12-31T22:38:00Z worktree /root/g branch feat/workspaces-drag-autoscroll-8467 = 6584a7626 + cherry-pick ed2439b21 (f3cf77dbe). Writing failing tests: items_list_view_test (autoscroll near edge, wheel while dragging, both directions) + workspaces_view_test (new Workspace instance mid-drag keeps mark; self drop sends nothing).
plan: ReorderAutoScroll in _ItemsListViewState (EdgeDraggingAutoScroller on Scrollable.maybeOf(handle context), lives in list state so it survives the source row being disposed), wrapper Drag in _HeldDraggable recognizer re-sends a zero-delta update on every scroll so DragTarget re-hit-tests; compare rows by new itemKeyBuilder (workspaces: id).
