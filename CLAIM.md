claim fix-7506dd
worker: 00-F
updated: 2026-12-16T13:25:26Z
instructions: FIX.md + notes/7506dd.md
wip: wip/fix-7506dd f6af88fec
done so far:
- failing test ffe9803a0 (library_grid_keyboard_focus_test '#7506': 148 vs 68 on dev)
- fix ec4223dd6: leadingCategoryCount always (library_browser) + drop width<800 cond in MyGridView; search folders-only grid banded too
- test expectation updates f6af88fec; 3 related files pass (89)
- chosen: narrow band (68px, full card with menu) not compact style (compact drops icon/actions menu)
next: (tests done: branch 1200 pass ~1 skip, base 1199 pass ~1; lint same; analyze/format clean; conflicts: #7524 + #7438 same leadingCategoryCount lines) — now real shots env setup running (SHOTS.md), then prbody
