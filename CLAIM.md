claim: fix-grip8467f by worker 00-G at 2026-12-31T22:35:05Z
what: grip8467f fix per notes/dec31.md section grip8467f, branch feat/workspaces-drag-autoscroll-8467 from 6584a7626
instructions: FIX.md + notes/dec31.md section grip8467f
wip: wip/fix-grip8467f (none yet)
done so far: -
next: read section, reproduce the two limits with a failing test
heartbeat: 2026-12-31T22:38:00Z worktree /root/g branch feat/workspaces-drag-autoscroll-8467 = 6584a7626 + cherry-pick ed2439b21 (f3cf77dbe). Writing failing tests: items_list_view_test (autoscroll near edge, wheel while dragging, both directions) + workspaces_view_test (new Workspace instance mid-drag keeps mark; self drop sends nothing).
plan: ReorderAutoScroll in _ItemsListViewState (EdgeDraggingAutoScroller on Scrollable.maybeOf(handle context), lives in list state so it survives the source row being disposed), wrapper Drag in _HeldDraggable recognizer re-sends a zero-delta update on every scroll so DragTarget re-hit-tests; compare rows by new itemKeyBuilder (workspaces: id).
update: 2026-12-31T22:51:21Z
wip: wip/fix-grip8467f 0d5a79818 (= feat/workspaces-drag-autoscroll-8467)
done so far: 4 commits over f3cf77dbe (QA tests of strict-8594): test+fix autoscroll (own frame-callback jumpTo scroller, because EdgeDraggingAutoScroller animateTo makes the Scrollable ignore hits => line vanishes), retarget after scroll (also wheel); test+fix compare by id (itemKeyBuilder). Targeted tests 30/30 pass.
next: verify each test fails without its fix (on 6584a7626 they fail: done for both), related tests branch vs 6584a7626 -j 1, workspaces 60 floating/docked check, shots (Xvfb) qa-shots/8467-autoscroll, BODY/VERDICT
update: 2026-12-31T22:56:48Z branch fd3b7ad9d (+ test 60 workspaces floating/docked, fails on 6584a7626). related tests branch 969 pass/1 skip/0 fail (base running). Shots: env installed (/root/env/setup.sh), building BEFORE in /root/shot (6584a7626), harness /root/env/shots_8467_test.dart.
next: run BEFORE frames, checkout fd3b7ad9d, AFTER frames, push qa-shots/8467-autoscroll, BODY/VERDICT -> prbody/grip8467f-fix
heartbeat: 2026-12-31T23:06:37Z (loop) related tests /root/m/g-*.txt

takeover: 2027-01-01T00:22:00Z from bc7e33c7d1530da2e1005533ea891a400cc961a7 by worker 00-C (no heartbeat since 23:06:37Z)
wip: wip/fix-grip8467f a35db2dbd (qa-shots/8467-autoscroll 5c617c9ed already pushed)
instructions: FIX.md + notes/dec31.md section grip8467f
done so far (re-verified by 00-C): targeted tests 107/107 pass at a35db2dbd; analyze + format clean on touched files; ui_lint 0 new
next: related tests branch vs 6584a7626, verify tests fail without fix, merge-tree, BODY/VERDICT -> prbody/grip8467f-fix
heartbeat: 2027-01-01T00:24:49Z verified: new tests fail on 6584a7626 lib (+99 -8, the 8 new autoscroll/wheel/id tests), pass on a35db2dbd (107/107). Running related tests (163 files from /tmp/relt.txt = test files importing lib/widgets/lists or lib/workspaces) branch (/root/g) and base 6584a7626 (/root/b), flutter test -j 2.
done: prbody/grip8467f-fix 43e72aba5 (READY, branch feat/workspaces-drag-autoscroll-8467 @ a35db2dbd) 2027-01-01T00:39:04Z
heartbeat: 2027-01-01T00:39:52Z (loop) related tests running
done: prbody/grip8467f-fix 43e72aba5 (READY; the last loop heartbeat above was a leftover, unit finished at 00:39Z)
