# CLAIM ta3 (worker S3)
start: 2026-12-14 11:54Z (run 1)

## LEDGER
test/widgets/adaptive_side_pane_test.dart | skipped(open PR)
test/widgets/context_overlay_panel_test.dart | skipped(open PR)
test/widgets/lists/commentators_selection_panel_category_button_test.dart | skipped(open PR)
test/widgets/misc/app_cursors_test.dart | skipped(open PR)
test/widgets/smart_text/anchor_marker_display_contract_test.dart | skipped(open PR)
test/widgets/smart_text/inline_markup_parity_test.dart | skipped(open PR)
test/widgets/smart_text/raised_markers_test.dart | skipped(open PR)
test/widgets/smart_text/smart_text_link_anchor_style_test.dart | skipped(open PR)

## run 1 notes (2026-12-14 12:11Z)
Automated scan over all 244 non-skipped files (no-expect tests, weak matchers, duplicate/near-duplicate names and bodies within and across files) then full read of flagged files. Files below are fully read or fully scanned with no findings; the rest of the area is still unaudited.
Batch ta3-1: branch test/audit-widgets-ta3-1 (head f5b1fed9a), prbody/ta3-1-fix READY.

test/helpers/seforim_fixture_db_test.dart | kept | batch ta3-1
test/main_deferred_load_library_test.dart | kept | batch ta3-1
test/main_local_plugin_path_test.dart | kept | batch ta3-1
test/main_notification_restore_gate_test.dart | kept | batch ta3-1
test/text_display/remove_marks_test.dart | kept | batch ta3-1
test/text_display/footnote_markers_follow_anchor_markers_test.dart | kept | batch ta3-1
test/widgets/action_buttons_test.dart | kept | batch ta3-1
test/widgets/exit_fullscreen_button_test.dart | kept | batch ta3-1
test/widgets/tertiary_tone_test.dart | kept | batch ta3-1
test/widgets/text_painter_direction_test.dart | kept | batch ta3-1
test/widgets/indexing_warning_test.dart | kept | batch ta3-1
test/widgets/app_top_bar_field_scale_test.dart | kept | batch ta3-1
test/widgets/app_top_bar_title_scale_test.dart | kept | batch ta3-1
test/widgets/top_bar_field_scale_sites_test.dart | kept | batch ta3-1
test/widgets/book_view_actions_test.dart | kept | batch ta3-1
test/widgets/app_dropdown_field_test.dart | audited | batch ta3-1 (1 FIX-WEAK)
test/widgets/app_top_bar_text_scale_test.dart | audited | batch ta3-1 (removed, DUP of app_top_bar_title_scale_test.dart)
