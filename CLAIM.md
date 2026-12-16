claim fix-7506dd
worker: 00-F
updated: 2026-12-16T13:38:01Z
instructions: FIX.md + notes/7506dd.md
wip: wip/fix-7506dd f6af88fec
done so far:
- failing test ffe9803a0 (library_grid_keyboard_focus_test '#7506': 148 vs 68 on dev)
- fix ec4223dd6: leadingCategoryCount always (library_browser) + drop width<800 cond in MyGridView; search folders-only grid banded too
- test expectation updates f6af88fec; 3 related files pass (89)
- chosen: narrow band (68px, full card with menu) not compact style (compact drops icon/actions menu)
next: shots BEFORE done (/tmp/out before_*.png), AFTER running (/root/shots/run.sh after in worktree ../shotswt @ shots-after-7506 = 3 commits cherry-picked on 449c20be9); then push qa-shots/7506-real + prbody/7506dd-fix (BODY draft ready)

done: prbody/7506dd-fix 9c467e49f (branch feat/compact-library-categories-7506 @ f6af88fec, shots qa-shots/7506-real @ 6c977dfbd) at 2026-12-16T13:45:14Z
