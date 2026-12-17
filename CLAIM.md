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

heartbeat 2026-12-17T07:42:47Z: ui_lint ok, format ok, no new conflicts (open PRs 7438/7524 touch library_browser, merge clean). Related suites (59 files: test/library/view + importers of grid_items/library_browser) running branch then base: logs /tmp/branch_suite.log, /tmp/base_suite.log (script /tmp/suites.sh). Shots env ready (WPE+lunar libs, lib v41 verified). Shots test = qa-shots/6893fd-real shots_6893_test adapted (queries שולחן ערוך / באר היטב, 1600/900, light/dark) — will be saved to wip.
next: wait suites, then build+shots BEFORE (dev 9497f8c61) / AFTER (d72e20d95)
heartbeat: 2026-12-17T08:09:50Z (loop, real-app build/shots running; /root/shots/run.sh)

done: prbody/6893n-fix cacbbf9affa2afd71cfb8441e5f76b3bfedc4b3d (2026-12-17T08:11:28Z) — VERDICT READY; branch feat/library-names-path-second-line-6893 d72e20d95; shots qa-shots/6893n-real 0888a7aa7
