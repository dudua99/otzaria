claim: fix-7771r
time: 2026-12-20T09:13:48Z
worker: 99-U1
instructions: FIX.md + notes/7771r.md
plan: new branch fix/drag-preview-follows-cursor-7771v2 from 5b2eec0c16 rebased on upstream/dev; LTR hotspot root fix, widget-driven startDrag tests at DPR 1/1.25/1.5/2, dispose ui.Picture
wip: wip/fix-7771r (none yet)
next: rebase + reproduce

--- 2026-12-20T09:23:39Z
wip: wip/fix-7771r 5ea773a382e0918a77c9c738123fbbb452296980
done so far:
- branch rebased on upstream/dev 7658a5566
- new test test/text_book/view/selection/selected_text_drag_hotspot_test.dart fails on rebased 5b2eec0 (8 LTR cases hotspot 150, picture not disposed), passes after fix
- fix: selectedTextDragDirection (first strong char, fallback page Directionality) passed on real path; textDirection now required; picture.dispose()
next: related suites branch vs base -j 1, analyze/format/ui_lint, BODY/VERDICT, shots per SHOTS.md

--- 2026-12-20T09:35:15Z
done: prbody/7771r-fix 15abc99fd (branch fix/drag-preview-follows-cursor-7771v2 @ fde6186ab)
