claim fix-7961b
started: 2026-12-21T22:22:04Z
worker: 99-U10
instructions: FIX.md + notes/7961b.md + prbody/7961r-shots:REPORT.md
wip: wip/fix-7961b (none yet)
next: read notes, write failing tests for A (end-of-book clamp) and C (search jump re-measure)

heartbeat: 2026-12-21T22:26:22Z
wip: wip/fix-7961b a42723c51
done so far:
- test 2c018df06 test/text_book/view/combined_view/jump_target_location_test.dart: base 2 pass 4 fail, branch 6/6
- fix a42723c51 LineScrollController._measure: landed target kept (edge incl. intraLineFraction, end-of-book clamp, persists until its edge moves); captureAnchor returns it
next: related suites -j1 branch vs base (tests importing line_scroll_controller / text_book view), analyze/format/ui_lint, merge-tree, real shots (A ערכין לד, C והאופה) or REAL SHOTS NEEDED marker
