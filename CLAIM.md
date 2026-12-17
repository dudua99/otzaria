claim: fix-6893n
worker: 00-B
time: 2026-12-17T07:23:23Z
instructions: FIX.md + notes/6893n.md
plan: library list items — name full width, path on second line (like author line); tests first; real shots
wip: wip/fix-6893n (none yet)
next: setup flutter, find widgets, failing test

update 2026-12-17T07:38:33Z:
wip: wip/fix-6893n d72e20d95
done so far:
- failing test f061ec8dd (test/library/view/library_search_results_grid_test.dart 'שם המדף ברוחב מלא...' x3) fails on dev 9497f8c61
- fix d72e20d95: CategoryGridItem._buildCompact name full width + path 2nd line; MyGridView.compactLeadingTitles (replaces compactLeadingCategories) sizes band, title wraps to 2 lines if needed. root cause 80a35c9eb (#2691)
- library_search_results_grid_test 69/69 on branch
next: related suites branch vs base, ui_lint, then real shots (SHOTS.md), then prbody/6893n-fix
