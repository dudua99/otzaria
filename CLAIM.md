claim fix-7928b
worker: 99-U10
claimed: 2026-12-21T17:36:03Z
instructions: FIX.md + notes/7928b.md + notes/in/7928.md
wip: wip/fix-7928b (not yet)
next: reproduce with widget test on reader screen (stale selection in context menu after right-click outside)
progress 2026-12-21T17:48:02Z: wip/fix-7928b 31077fd35. Root: ContextMenuRegion (packages/otzaria_context_menu) builds the menu at secondary pointer-down, BEFORE SelectableRegion's right-click (tap-down in the arena) collapses the selection → menu acts on stale text. Fix: in onPointerDown, if shouldPreserveSelectionOnSecondaryTap(p)==false → ancestor SelectableRegionState.clearSelection() before building the menu. Tests: test/widgets/misc/app_selection_area_right_click_outside_test.dart (same paragraph, other word) + combined_book_screen_test '#7928' (tooltip 'חיפוש "ראשונה"' stale on dev). Both fail on dev, pass with fix.
next: simple_text_viewer (page shape) falls back to savedTextAtBuild (stale) → needs flag; then suites, analyze, merge-tree, BODY
progress 2026-12-21T17:52:06Z: clean branch fix/right-click-cleared-selection-menu-7928 @ 5e23e11bd (test 1aef7f9a4 + fix). Page-shape viewer needed a 2nd part (savedTextAtBuild fallback). Running fail-on-base + related suites (branch /tmp/w/f7928, base /tmp/w/base @ dev): logs /tmp/w/r7928-{fix,base}.log
next: counts, ui_lint, merge-tree, shots (real app: select word, right-click other line, menu), BODY/VERDICT
heartbeat 2026-12-21T17:58:49Z: suites running. Found test/widgets/text/app_selection_migrations_test.dart (aramaic card) relied on the stale menu: right-click at the center of a wide Text box is OFF the selected glyphs → Flutter collapses the selection on dev too (verified: onSelectionChanged '' after the click on dev) but the menu still showed 'העתק'. Updated the test to click on the glyphs (local, to be a 3rd commit).
progress 2026-12-21T18:17:23Z: branch @ 39ab2d948 (3 commits: tests 1aef7f9a4, fix 5e23e11bd, existing-test updates 39ab2d948). Suites -j1 (test/widgets + page_shape + combined_view + reader_line + 3 files): branch 3294/7 fail before test updates (6 note_entry 'outside' + aramaic, both encoded the stale menu) → updated, those 2 files 46/46; base 3298/3 (the 3 new tests). otzaria_context_menu pkg 191/191 both. analyze/format clean, ui_lint 0. merge-tree: no new conflicts vs 47 open PRs. Real-app shots running (harness /tmp/w/harness/shots_7928_test.dart, book יסוד היראה).
next: shots after (5e23e11bd/39ab2d948), push qa-shots/7928b-real, prbody/7928b-fix
done: prbody/7928b-fix cbe704e4e (branch fix/right-click-cleared-selection-menu-7928 @ 39ab2d948; shots qa-shots/7928b-real b2c6b6ea0) 2026-12-21T18:23:44Z
