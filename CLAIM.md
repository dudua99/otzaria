claim: fix-re8564
time: 2026-12-30T21:04Z
worker: U1 (99-U1)
what: re8564 — PR #8564 rework (Windows contrast themes: selected-row text pairs). Following FIX.md + notes/pal30.md section re8564.
wip: wip/fix-re8564 (none yet)
next: set up repo, branch feat/windows-contrast-theme-3012b from 3a2c1889f rebased on upstream/dev, write contrast detector test helper.

heartbeat: 2026-12-30T21:35Z
instructions: FIX.md + notes/pal30.md section re8564 (cloud-notes)
done so far:
- branch feat/windows-contrast-theme-3012b = 3a2c1889f rebased cleanly on upstream/dev 0c56c6f67 (local)
- env: flutter 3.50.1 at /opt/flutter, apt libgtk-3-dev needed for native assets in flutter test
next: test/support/contrast_audit.dart (pixel detector), component gallery test for 5 palettes; push to wip/fix-re8564

heartbeat: 2026-12-30T21:21:43Z
wip: wip/fix-re8564 a32a39faa
done so far:
- commit 1 (test only) d50cb7c18: test/support/contrast_audit.dart (pixel detector) + test/theme/contrast_pairs_test.dart — fails on 3a2c1889f (1.00–1.91)
- fix wip: WindowsContrastTheme.onSelected / AppSurfaces.onSelectedTheme + OnSelectedRow widget (paired highlight/highlightText scheme), selectedLabel, selectedTint, lineTint; applied to nav_tree_tile, app_card, result_card_frame, nav_rail_item, status_chip, library_rows, history tab, find_ref tiles. contrast_pairs_test 230/230 pass.
next: remaining sites (calendar_top_bar, mark_range_dialog, shamor book_detail, tour card, action_buttons, segmented_control, pdf_thumbnails, tools_launcher, plugin_group_member_tile, tab_search_menu, custom_title_bar, text_correction_editor, TabBar theme); normal-theme pixel identity test; related suites; Windows run.

heartbeat: 2026-12-30T21:28:00Z
wip: wip/fix-re8564 a47a0083c
done so far:
- all sites converted (see wip commits); test/theme 529/529 pass
- Windows run: branch tmp/re8564-run1, workflow tmp-re8564, run 52843436791 (before=0cd550059 = 3a2c1889f rebased, after=a47a0083c); results pushed by runner to tmp/re8564-out-<label>-<run>
next: normal-theme pixel identity vs dev; related suites branch vs base; ui_lint; squash wip into fix commit; read Windows results; BODY/VERDICT.
heartbeat: 2026-12-30T21:43:02Z (loop)
heartbeat: 2026-12-30T21:58:04Z (loop)
heartbeat: 2026-12-30T22:13:06Z (loop)

done: prbody/re8564-fix d8e999c (NOT READY: 3 small leftovers, see VERDICT; branch feat/windows-contrast-theme-3012b @ 0059c747f; tmp/re8564-run1 kept for the follow-up probe)
