claim: fix-7633b
claimed: 2026-12-16T22:09:25Z worker 00-C
instructions: FIX.md + notes/7633b.md
plan: fix save-row alignment in search scope menu (#7633 part ב), tests, real shots -> prbody/7633b-fix
wip: wip/fix-7633b (not yet)
heartbeat: 2026-12-16T22:25:06Z
wip: wip/fix-7633b f1ddcb07e (branch fix/search-scope-save-row-align-7633)
done so far:
- measured: when the list scrolls, ScrollbarGutter (12px, right side) shrinks list rows; save footer outside the list -> RTL save text 282 vs rows 270 (save is 12px RIGHT of rows). Reporter asked to move it RIGHT -> direction mismatch, screenshot (otzaria.org) not reachable here.
- test test/search/search_scope_menu_save_row_align_test.dart fails on dev (2cceed125), fix f1ddcb07e passes 7/7
next: related suites branch vs base, analyze, ui_lint, merge-tree vs #7534, prbody (likely NOT READY: screenshot direction check)
2026-12-16T22:38:59Z done: prbody/7633b-fix cad27eaa6 (NOT READY: direction check vs screenshot; branch fix/search-scope-save-row-align-7633 @ fa467a053)
