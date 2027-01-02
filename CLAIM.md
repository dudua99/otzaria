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
test/goldens/action_button/action_button_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/app_card/app_card_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/app_dialog/app_dialog_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/app_dropdown_field/app_dropdown_field_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/app_info_banner/app_info_banner_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/app_top_bar/app_top_bar_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/bar_button/bar_button_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/chips/chips_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/feedback_states/feedback_states_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/golden_comparator_test.dart | kept (protected golden) | batch ta3-1
test/goldens/nav_tree_tile/nav_tree_tile_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/rtl_text_field/rtl_text_field_golden_test.dart | kept (protected golden) | batch ta3-1
test/goldens/segmented_control/segmented_control_golden_test.dart | kept (protected golden) | batch ta3-1

## run 2 (2026-12-14, reviewers over remaining 214 files)
Batch ta3-2: branch test/audit-widgets-ta3-2 (head ea7566b65a), prbody/ta3-2-fix READY (3 FIX-WEAK).
Reviewed (read by reviewers, no removal-grade findings; weak candidates not yet proven): all remaining non-skipped files in widgets/, tour/, text_display/ -> kept except the two files above.
Candidates not yet mutation-proven (next run): responsive_action_bar_overflow_order_test.dart:336 (weak order), :367/:412/:545 (possible DUP of :251), rtl_icon_test.dart (DUPs), app_top_bar_overflow_test.dart:277, work_status_overlay_test.dart:451, items_list_view_test.dart:387, font_dropdown_display_only_test.dart:215.
test/text_display/copy_as_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_book_display_panel_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_display_policy_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_display_popup_close_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_display_popup_panel_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_display_profile_test.dart | kept | run 2 (reviewed, no proven finding)
test/text_display/text_display_resolver_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/tour_cubit_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/tour_steps_disclaimer_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/tour_target_keys_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/offline_report_tip_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/tour_book_card_retry_budget_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/tour_cards_direction_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/tour_overlay_short_window_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/tour_progress_dots_test.dart | kept | run 2 (reviewed, no proven finding)
test/tour/widgets/tour_welcome_card_narrow_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/adaptive_side_pane_close_mid_drag_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/adaptive_side_pane_content_scrollbar_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/adaptive_side_pane_handle_hit_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/adaptive_side_pane_reopen_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/adaptive_side_pane_semantics_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_card_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_context_menu_color_row_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_context_menu_keyboard_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_context_menu_nested_escape_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_context_menu_presentation_cache_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_context_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_dropdown_filtered_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_inline_link_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_menu_direction_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_menu_open_animation_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_menu_preferred_width_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_menu_proportional_width_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_popup_submenu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_search_menu_keyboard_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_search_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_selection_area_share_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_selection_area_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_top_bar_auto_hide_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_top_bar_merged_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_top_bar_overflow_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/app_top_bar_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/bar_button_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/bar_split_button_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_content_loaded_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_content_notes_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_loading_compact_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_read_recovery_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_search_callbacks_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/commentary_search_results_list_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_content_search_nikud_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_filter_panel_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_expanded_scroll_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_range_content_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_selected_text_drag_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_view_anchor_focus_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_view_compact_density_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_view_era_recovery_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_list_view_shared_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/links_search_navigation_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/commentary/panel_anchor_links_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/context_overlay_panel_narrow_window_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/action_button_tooltip_semantics_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/app_color_swatch_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/app_icon_button_fill_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/redundant_tooltip_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/segmented_control_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/status_chip_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/controls/toolbar_tooltip_semantics_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/ad_popup_dialog_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/app_dialog_frame_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/app_dialog_header_band_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/dialog_navigation_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/dialog_open_path_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/dialog_teardown_theme_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/dialog_wording_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/error_report_sender_email_dialog_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/dialogs/zip_extraction_progress_dialog_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/edge_scrollbar_behavior_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/escape_layers_integration_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/escape_layers_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/expandable_card_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/feedback/otzaria_empty_state_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/flutter_markdown_plus_compatibility_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/font_dropdown_display_only_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/font_dropdown_filter_scroll_qa_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/font_dropdown_lazy_preview_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/inline_link_targets_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/adaptive_row_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/centered_scrollable_state_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/chrome_auto_hide_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/panel_scrollable_content_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/reading_area_width_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/layout/tool_result_card_shell_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/link_hover_preview_expand_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/link_preview_overlay_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/link_preview_panel_border_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/category_all_commentators_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/commentators_selection_panel_chips_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/commentators_selection_panel_search_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/external_reader_scroll_controller_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/filter_chips_selectable_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/geonim_selection_panel_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/items_list_view_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/jump_aware_item_scroll_controller_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/list_search_match_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/scroll_position_reanchor_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/scrollable_positioned_list_width_jump_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/selected_row_ink_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/shrink_wrap_jump_after_shrink_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/lists/tree_section_header_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/menu_badge_icons_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/middle_click_autoscroll_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/middle_click_open_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/ctrl_wheel_zoom_mac_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/ctrl_wheel_zoom_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/direct_link_menu_entries_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/edge_drag_handoff_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/expanding_chevron_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/link_context_menu_entry_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/link_preview_heading_gap_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/misc/touch_pinch_scale_recognizer_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_panel_auto_selected_tab_focus_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_panel_search_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_panel_toggle_arrow_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_rail_item_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_side_panel_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/nav_tree_tile_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/navigation/keyboard_navigator_backspace_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/navigation/nav_panel_peek_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/navigation/nav_rail_column_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/navigation/responsive_action_bar_overflow_order_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/otzaria_search_field_cursor_height_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/panel_open_handle_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/pen_selection_gestures_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/progressive_scrolling_bounds_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/progressive_scrolling_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/reader_nav_center_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/resizable_drag_handle_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/resizable_drag_handle_touch_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/rtl_icon_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/scrollable_positioned_list_scrollbar_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/scrollbar_edge_thumb_press_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/search_pane_base_autofocus_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/search_pane_base_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/short_window_state_screens_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/encoded_image_pixel_size_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/exact_line_height_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/font_scale_parity_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/hadran_spacing_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/heading_fast_path_parity_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/html_widget_cache_staleness_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/inert_markup_fast_path_parity_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/inline_data_image_decode_size_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/inline_html_fallback_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/inline_html_tokenizer_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/inline_link_behavior_parity_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/large_html_sync_build_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/line_direction_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/link_mark_selection_visible_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/long_line_chunks_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/markdown_block_layout_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/raised_marker_anchor_rect_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/raised_markers_occurrence_perf_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/raised_markers_perf_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/reader_link_color_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/render_settings_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/search_highlight_fast_path_parity_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/search_highlight_selection_visible_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/selection_fill_text_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/selection_hard_break_regression_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/simple_inline_html_cache_limits_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/simple_inline_html_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_anchor_tap_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_highlight_book_uid_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_highlight_section_rebuild_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_marker_no_placeholder_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_section_sync_gate_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_touch_preview_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/smart_text_widget_fast_path_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/styled_sup_inheritance_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/taamim_font_fallback_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/text_direction_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/text_renderer_divine_names_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/text_renderer_holy_name_highlight_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/text_renderer_service_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smart_text/widget_span_paragraph_selection_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/smooth_wheel_scroll_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/app_selection_migrations_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_compact_density_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_hint_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_labels_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_overflow_tooltip_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_touch_buttons_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/otzaria_search_field_window_refocus_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/overflow_tooltip_text_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_hard_break_workaround_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_run_direction_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_selection_priming_reset_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_context_menu_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_cursor_blink_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_editing_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_expands_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_focused_node_keyboard_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_hard_break_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_line_end_tap_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_selection_area_arrows_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_selection_boxes_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/rtl_text_field_word_selection_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/text/selection_copy_shortcuts_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/work_status_overlay_test.dart | kept | run 2 (reviewed, no proven finding)
test/widgets/responsive_action_bar_test.dart | audited | batch ta3-2 (1 FIX-WEAK)
test/widgets/text/rtl_selection_shortcuts_test.dart | audited | batch ta3-2 (2 FIX-WEAK)
test/widgets/navigation/nav_rail_tooltip_overlap_test.dart | kept | T3 16.12 (added 16.12 with #7519; full read, issue #7333 regression)

## T1 16.12 16:22Z — mutation-proving the line-52 candidates (responsive_action_bar_overflow_order, rtl_icon, app_top_bar_overflow, work_status_overlay, items_list_view, font_dropdown_display_only). Others: skip them.
test/widgets/navigation/responsive_action_bar_overflow_order_test.dart | batch ta3-3 (T1 16.12: FIX-WEAK x4 :336 :367 :412 :545 — three ran the exact input of :251 with weaker asserts, :336 asserted display order of hidden; new inputs match the names; mutations: plugin/search swap, search after zoom, FIFO restore, partial group restore (.take(1) — caught by no old test). b9fea3350, prbody/ta3-3-fix READY; navigation 30/0/0 base=branch, coverage lost 0)
test/widgets/app_top_bar_overflow_test.dart | batch ta3-4 (T1 16.12: FIX-WEAK :243 per-side folding — mutation maxTrailingWidth ignores leading; :275 flexible finite width KEEP — assertion matches name)
test/widgets/work_status_overlay_test.dart | batch ta3-4 (T1 16.12: FIX-WEAK :451 overlay re-shown asserted on widget; only test of cubit reset at work_status_cubit.dart:154 → kept)
test/widgets/font_dropdown_display_only_test.dart | batch ta3-4 (T1 16.12: FIX-WEAK :215 x4 statuses — failure result now has a family so only result.succeeded gates; mutation if(true))
ta3-4: branch test/audit-widgets-ta3-4 head 57d4915e2, prbody/ta3-4-fix READY; test/widgets (80 files) 908/0/0 base=branch, coverage lost 0.
test/widgets/lists/items_list_view_test.dart | batch ta3-5 (T1 16.12: FIX-WEAK :387 sort order on screen — deleting entries.sort was caught by no test; 8a77eb999, prbody/ta3-5-fix READY; lists 159/0/0 base=branch, coverage lost 0)
test/widgets/rtl_icon_test.dart | kept | T1 16.12: line-52 "DUPs" checked — search/settings and book/text_align_distributed pairs guard different data entries of the map/flip sets; LTR test catches an ancestor Transform the loop cannot. No change.
T1 16.12: line-52 candidate list of ta3 fully resolved (ta3-3, ta3-4, ta3-5 + rtl_icon KEEP).
## T1 17.12 00:40Z (helping; T1 list done) — new file on upstream/dev 03ad28b55
test/widgets/misc/link_preview_scrollbar_edge_test.dart | kept | T1 17.12 (4 bodies read: three entry points — LinkPreviewOverlay.show, showBesideMenuItem+LinkHoverPreviewContent, showBesideMenuItem+CommentatorLinksPreview — each with exact thumb/padding/divider geometry; loading indicator centered. Sibling link_hover_preview_expand_test:274 checks the loading widget type, not its centering → different assertion.)

## T2 17.12 00:50Z — new file on upstream/dev 03ad28b55
test/widgets/misc/link_preview_scrollbar_edge_test.dart | kept | T2 17.12 full read (4 tests, #7500 protected): hover preview, beside-menu preview, multi-commentator beside-menu — thumb at panel edge (exact scrollbarMargin), text/divider padding exact, thumb clear of text; loading indicator centred. Parallel combined_book_screen_test:990 covers the note panels (other content builders); link_hover_preview_expand_test:274 checks indicator size, not position. No dup. 3/0 widget + 1 loading = 4/0.

## T2 17.12 22:50Z — freed skip-list file (PR #7305 closed; no open PR touches it). T2 audits: test/widgets/smart_text/selection_grapheme_boundary_test.dart. Others: skip it.
test/widgets/smart_text/selection_grapheme_boundary_test.dart | kept | T2 17.12 full read (5): #6828 drag over last letter selects it with its nikud (protected), engine positions snap to letter+mark cluster, flat-text cache across drags (perf guard), multi-box grapheme centre (incl. wrapped), mark after WidgetSpan. Siblings selection_fill_text_test / selection_hard_break_regression_test cover other cases.

## T3 18.12 01:55Z — new file on upstream/dev e6d8b90c9
test/widgets/feedback/scrollbar_target_label_test.dart | kept | T3 18.12 full read (1 test × light/dark): label Container decoration == theme.tooltipTheme.decoration and text color == tooltipTheme.textStyle.color (scrollbar_target_label.dart:61-69). Only test importing ScrollbarTargetLabelController; no parallel.

CLAIM T1 18.12 03:41Z: test/widgets/app_popup_submenu_hover_test.dart, test/widgets/text/rtl_text_field_mixed_line_end_tap_test.dart (new on upstream/dev) — auditing now
test/widgets/app_popup_submenu_hover_test.dart | kept | T1 18.12 full read (1): outer PopupMenuItem of a submenu row is disabled (no double hover layer) and its icons keep opacity 1.0 + folder icon findsOneWidget. app_popup_submenu_test (35 tests) never checks the outer item's enabled/IconTheme; tools_launcher_panel_test:1163 checks a different PopupMenuItem. 1/1 on dev 926007d86.
test/widgets/text/rtl_text_field_mixed_line_end_tap_test.dart | kept | T1 18.12 full read (19 cases incl. 3 distances + 3 platform variants): exact offsets/selections for #7733 snap (single/multi line, touch, desktop, typing after, RTL-start, Hebrew end, all-Latin, punctuation, 5px drag, Shift anchor, external selection/IME untouched, inside-word). '#7734 לחיצה לפני Enter' overlaps rtl_text_field_line_end_tap_test:64/:77 (#5747; same text, typing X) but both carry issue tags and this file uses the real Rubik font (test font hides the bidi difference) → not a true dup, left. 19/19 on dev.

CLAIM T2 18.12 04:06Z: test/widgets/misc/app_selection_area_drag_test.dart (new on upstream/dev) — auditing now
test/widgets/misc/app_selection_area_drag_test.dart | kept | T2 18.12 full read (3, issue #7659 in file header): AppSelectionArea drag-out — exact selected/plain/html-escaped text; Windows press+move+cancel keeps the selection; publisher copy limit (41 lines → null, 40 → allowed; content is built before/independently of the guard in _captureDrag, so isNotNull there is enough — test 1 pins the exact content). No other test drives SelectedTextDragRegion through AppSelectionArea (text_book/view/selection/*drag* use reader/commentary hosts). 3/3 on dev 546f08dc0.
CLAIM T1 18.12 12:46Z: widgets/smart_text/{inline_markup_parity,raised_markers,smart_text_link_anchor_style}_test.dart — skip-list PRs closed, no open PR head edits them; auditing now. (anchor_marker_display_contract_test stays skipped: open PR #7669.)
test/widgets/smart_text/smart_text_link_anchor_style_test.dart | kept | T1 18.12 full read (3): HtmlWidget-path absolutes (range = text font/weight/no underline/primary; variant class ignored on range; marker gets kLinkAnchorMarkerFont + smaller). text_book/view/widgets/continuous_reading_anchor_variant_test:152 only compares paths relatively.
test/widgets/smart_text/inline_markup_parity_test.dart | kept | T1 18.12 full read (7 groups + settings/no-callbacks/3 real fonts): parity harness over distinct markup families and settings; no overlap.
test/widgets/smart_text/raised_markers_test.dart | kept | T1 18.12 full read (64 incl. 9-case #3239 loop): considered :49 'superscript תוכני (מילה שלמה)' vs :41 (same plain-sup branch in text_renderer_service.dart:255–300) but kept — only test with a multi-letter word sup; a length rule mutation would be caught only by it. :104 extract-entity vs :226 overlay-entity = different layers, kept. :1215 'אינו סורק ב-hit-test' cannot observe the _hasClickableMarkers fast path (raised_markers.dart:636) — removing the guard changes no behaviour; no test can catch it without a lib hook → kept (note for maintainers).

CLAIM T2 18.12 19:05Z: freed files (no open PR touches them; notes/testaudit-openprs-fresh.txt) — widgets/context_overlay_panel_test, widgets/misc/app_cursors_test. Read-only audit. Others: skip.
test/widgets/context_overlay_panel_test.dart | kept | T2 18.12 full read (17): deferred child build, preserve on close, scrollbar inset/absence/title order, scrollbar side per alignment, close X + #7151 long title, default 350 width, narrow-window clamp with 10px margins, drag in too-narrow window, 5 ESC routing cases. context_overlay_panel_narrow_window_test covers handle position/first drag (different assertions). Freed file, read-only.
test/widgets/misc/app_cursors_test.dart | kept | T2 18.12 full read (6): system-hand fallback before creation, #7146 open/closed hand at view DPR + session switch, failed build fallback, lazy re-create after DPR change, replaced session silent, per-view DPR. Only test file of AppCursors. Freed file, read-only.

## RUN T2 25.12 10:55Z (helping: area not on any T list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c8)
CLAIM T2 25.12 10:55Z: test/widgets/app_selection_area_touch_handles_test.dart test/widgets/controls/bar_button_labeled_width_test.dart test/widgets/lists/commentators_selection_panel_empty_test.dart test/widgets/misc/app_selection_area_right_click_outside_test.dart test/widgets/selection/offscreen_selection_toolbar_test.dart test/widgets/smart_text/commentary_heading_underline_test.dart test/widgets/smart_text/link_underline_color_test.dart — auditing now
test/widgets/app_selection_area_touch_handles_test.dart | kept | T2 25.12 full read (5): #7687 long press → 2 handles (protected; also the first step of "right click after touch"), handle drag extends selection (one endpoint kept), right click shows no handles, right click after touch hides handles + keeps selection, touch in another window does not show handles for mouse selection.
test/widgets/controls/bar_button_labeled_width_test.dart | kept | T2 25.12 full read (12-case loop + 1, issue #7967): declared width = actual (≤1px) per compact/selected/label; a11y spacing folds the button into the menu and it still activates.
test/widgets/lists/commentators_selection_panel_empty_test.dart | kept | T2 25.12 full read (4, #7927): all rare + not in line → message (no second line), rare shown when in line, type chip filters all, era chip filters all.
test/widgets/misc/app_selection_area_right_click_outside_test.dart | kept | T2 25.12 full read (3, issue #7928): right click outside clears and menu built without text; on selection keeps it; no selection. (simple_text_viewer_right_click_outside_selection_test is another widget.)
test/widgets/selection/offscreen_selection_toolbar_test.dart | kept | T2 25.12 full read (2 axes + 2 owners, issue #7959): rebuild while offscreen does not throw + toolbar finite; hiding a page keeps a dialog's / other window's toolbar.
test/widgets/smart_text/commentary_heading_underline_test.dart | kept | T2 25.12 full read (2 brightness × (precondition + 2 html modes + continuous), #6011): decorated h2 heading + [סימן] marker underline in link color.
test/widgets/smart_text/link_underline_color_test.dart | kept | T2 25.12 full read (5, #7404/#6011): root underline color follows theme (3 schemes × 2 widths × 2 scales), link underline in link color incl. explicit color, continuous mode plain links. Overlap with the heading file only partial (h3 handcrafted vs decorated h2; plain/explicit links unique).
All 7 kept — no commits (no ta3 group branch needed).

## RUN T2 25.12 12:47Z (upstream/dev 8e3de824c unchanged; 50 open PRs)
test/widgets/lists/nav_tree_tile_compact_density_test.dart | skipped(open PR #8156, #8046) | new on dev, not audited

## RUN T2 25.12 15:47Z (upstream/dev 6aa6162c1; 48 open PRs)
CLAIM T2 25.12 15:47Z: test/widgets/adaptive_side_pane_test.dart test/widgets/lists/commentators_selection_panel_category_button_test.dart (freed: #2860 / #3442 closed — skipped since 14.12 only because of notes/testaudit-openprs.txt)
test/widgets/adaptive_side_pane_test.dart | batch ta3-g1 | T2 25.12 full read (22 defs / 24 runtime; freed: #2860 closed). Compared with the 5 other adaptive_side_pane_*_test files + design_system/responsive/panes_behavior_test. REMOVE-NOOP :695 ColoredBox test (asserted only its own red ColoredBox; FloatingPanel presence/colour guarded by :601/:649 — mutations if(false) / Colors.red caught) + helper buildPaneWithColor. REMOVE-DUP :407 initState build ⊂ :504 initialBuilds>0 + :447 tap (mutation _paneEverOpened=maintainState caught by 13). MERGE :196 one-cycle into :447 (+ tap after reopen, count 4). REMOVE-DUP :96 onPaneResizeEnd ⊂ panes_behavior_test:126 (ends==[558]); :146 onLayoutModeChanged ⊂ panes_behavior_test:223 (3 mutations caught). Coverage 4 lines (onLayoutModeChanged call) only via panes_behavior_test now — justified in BODY.
test/widgets/lists/commentators_selection_panel_category_button_test.dart | kept | T2 25.12 full read (6, issue #866/#6986; freed: #3442 closed): hidden without categories / shown / dialog shows last category / confirm saves + clears per-book / cancel / remove existing. Service unit tests in settings/services/category_commentators_service_test (different layer).
NEW group branch test/audit-ta3 @ fc80927a5 (from upstream/dev 6aa6162c1, 4 commits) + prbody/ta3-g-fix READY 9644c24b7. Verification test/widgets/*.dart (82 files) base 921/0/0 → branch 916/0/0. Still skipped(open PR): anchor_marker_display_contract_test #7669, nav_tree_tile_compact_density_test #8046 #8156.

## RUN T2 25.12 17:15Z (upstream/dev 4c34c3dd1 — #8222 merged)
test/widgets/smart_text/heading_levels_test.dart | kept | T2 25.12 full read (new #8222; 5 × 2 paths + 4): size/weight per level, bold setting on variable font, two headings in a line, spacing per level, separate-bold face, injected/aliyah headings no spacing, plain text no spacing, wholeLineHeadingTag table, spacing decreases. It is the stronger parallel for theme/heading_font_weight_test :185 (removed there, ta8).
test/widgets/smart_text/heading_tone_test.dart | kept | T2 25.12 full read (new #8222; 3 × 2 paths + 2): tone per level h3+ / h1–h2 text colour, tone follows scheme changes, explicit colour wins, differs from link colour in all themes, luminance gradient.

## RUN T3 25.12 23:11Z (helping) — upstream/dev f4f843656. Files already in this ledger whose tests changed on dev after their audit (git diff 12f37c22c..dev), no later ledger line — re-reading the new cases.
CLAIM T3 25.12 23:11Z: test/tour/tour_cubit_test.dart test/widgets/app_card_test.dart test/widgets/app_top_bar_merged_menu_test.dart test/widgets/commentary/links_list_selected_text_drag_test.dart test/widgets/middle_click_autoscroll_test.dart test/widgets/nav_rail_item_test.dart test/widgets/navigation/nav_rail_tooltip_overlap_test.dart test/widgets/smart_text/font_scale_parity_test.dart test/widgets/smart_text/simple_inline_html_test.dart — auditing now
test/widgets/smart_text/font_scale_parity_test.dart | kept | T3 25.12 new square-bracket group (4) + fast-path guard: nesting, tag crossing bracket, encyclopedia line 3026 marker scale, hidden note does not close visible bracket.
test/widgets/middle_click_autoscroll_test.dart | kept | T3 25.12 new #7949 (3): tap outside TapRegion through the wrapper, MenuAnchor closes on outside click, pointer outside window not an anchor.
test/widgets/nav_rail_item_test.dart | kept | T3 25.12 changed #6737 (2 variants): tooltip one line over an HWND plugin view + host clip. Parallel nav_rail_tooltip_overlap_test (#7727) checks position/neighbors without a plugin view — different scenario.
test/tour/tour_cubit_test.dart | kept | T3 25.12 new #7964 (2 directions + 1): tip card does not cover the rail; reading target keeps bottom corner (exact offset).
test/widgets/navigation/nav_rail_tooltip_overlap_test.dart | kept | T3 25.12 changed #7727 (+1 top item below button): bubble above hovered button, one line, upper icon visible, lower neighbor uncovered.
test/widgets/smart_text/simple_inline_html_test.dart | kept | T3 25.12 new (1): underline color stays base over a colored child (exact colors).
test/widgets/commentary/links_list_selected_text_drag_test.dart | kept | T3 25.12 new (1): another link's menu ignores a cancelled selection.
test/widgets/app_top_bar_merged_menu_test.dart | kept | T3 25.12 new (1): fold condition change updates without width change (exact sizes, one fit check).
test/widgets/app_card_test.dart | kept | T3 25.12 new #8051 (1): late tap does not take keyboard from a new dialog.
Result: no commits for ta3 (all kept). Still blocked: test/widgets/commentary/panel_anchor_links_test.dart (#8255).

CLAIM T3 25.12 23:24Z: cases added on dev 14–18.12 after the file's ledger line: test/widgets/bar_split_button_test.dart test/widgets/commentary/links_search_navigation_test.dart test/widgets/controls/action_button_tooltip_semantics_test.dart test/widgets/text/rtl_selection_shortcuts_test.dart — auditing now

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T1 26.12 02:03Z (helping: T1 areas done, ta4 taken by T3; claim/ta3 last pushed 25.12 23:17Z) — upstream/dev f742cba60
CLAIM T1 26.12 02:03Z: full re-read (T3 23:30Z correction: scan-level) of test/widgets/bar_split_button_test.dart test/widgets/commentary/links_search_navigation_test.dart test/widgets/controls/action_button_tooltip_semantics_test.dart test/widgets/text/rtl_selection_shortcuts_test.dart — auditing now
test/widgets/bar_split_button_test.dart | batch ta3-6 (full re-read T1 26.12; 1 strengthened 0d47a85c7 → test/audit-ta3c)
test/widgets/commentary/links_search_navigation_test.dart | batch ta3-6 (full re-read T1 26.12; 1 strengthened 6c2f2067f → test/audit-ta3c)
test/widgets/controls/action_button_tooltip_semantics_test.dart | kept | batch ta3-6 (full re-read T1 26.12)
test/widgets/text/rtl_selection_shortcuts_test.dart | batch ta3-6 (full re-read T1 26.12; 1 strengthened c27ac09a7 → test/audit-ta3c)
T1 26.12 02:25Z: group test/audit-ta3c @ c27ac09a7; 124 files base 1374/0/0 = branch 1374/0/0, coverage 18479 = 18479; prbody/ta3c-g-fix READY 80821c1ec — needs QA qa-ta3c-g (not T1). All T3 scan-level files of ta3 now read in full.

CLAIM T2 26.12 04:52Z (helping; T2 areas done except PR-blocked files): full read of the cases T3 added as "T3 25.12 new" (large file, diff read may be cut short per the 23:30Z correction): test/tour/tour_cubit_test.dart — auditing now
test/tour/tour_cubit_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c (#7964 ×2 directions: tip card does not overlap the rail and stays in the overlay; reading target keeps the exact bottom-corner offset).
CLAIM T2 26.12 05:06Z (helping): full read of the cases T3 added as "T3 25.12 new" (80-150 added lines, diff read): test/widgets/navigation/nav_rail_tooltip_overlap_test.dart test/widgets/nav_rail_item_test.dart test/widgets/smart_text/font_scale_parity_test.dart — auditing now
test/widgets/navigation/nav_rail_tooltip_overlap_test.dart | kept | T2 26.12 full read of the cases added/changed since 12f37c22c (#7727/#7333: one line, above the hovered button, inside the window, upper neighbour icon and lower neighbour uncovered, ×3 desktop platforms; top item tooltip goes below).
test/widgets/nav_rail_item_test.dart | kept | T2 26.12 full read of the #6737 group (HWND plugin WebView: shortcut on one line over the view, host window clipped around it).
test/widgets/smart_text/font_scale_parity_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c (square-bracket sizes on fast path / HtmlWidget / continuous with the fallback proven; marker scale parity on a real line; hidden note does not close a visible bracket).
CLAIM T2 26.12 05:08Z: test/widgets/commentary/links_list_personal_notes_test.dart (new on dev 25.12, #8192; in no ledger, no open PR) — auditing now
test/widgets/commentary/links_list_personal_notes_test.dart | kept | T2 26.12 full read (4, #8192): note marked in a link segment + hover shows it (exact loader request), tap on the note opens it and not the link while a tap after it opens, deleting the note while open removes the mark, range by source line puts a line-6 note only on the second line. Distinct.
T2 26.12 05:10Z global check: all 3043 *_test.dart on upstream/dev f742cba60 are now in some ledger.
CLAIM T3 26.12 05:10Z (helping): test/widgets/app_card_test.dart test/widgets/app_top_bar_merged_menu_test.dart test/widgets/commentary/links_list_selected_text_drag_test.dart test/widgets/middle_click_autoscroll_test.dart test/widgets/smart_text/simple_inline_html_test.dart (full read of the 'T3 25.12 new' cases — diff read) — auditing now
T3 26.12 05:23Z — full read on dev f742cba60 of the new cases (every test body; siblings compared, mutations):
test/widgets/app_card_test.dart | kept | T3 26.12 full read (9): #8051 late accepted tap does not take focus from a new dialog's autofocus field, with the positive control (tap after close focuses the card).
test/widgets/app_top_bar_merged_menu_test.dart | kept | T3 26.12 full read (4): fold condition change without width change — exact widths 40/0/40/40 and exactly 1 fit check.
test/widgets/commentary/links_list_selected_text_drag_test.dart | kept | T3 26.12 full read (5): another link's right-click menu ignores the cancelled selection (precondition ['סימון', null] → [null, null], generic search tooltip).
test/widgets/smart_text/simple_inline_html_test.dart | kept | T3 26.12 full read (new case): underline keeps the base color over a colored child — exact colors.
test/widgets/middle_click_autoscroll_test.dart | batch ta3-7 (REFACTOR 2→1 924910da6: #7949 TapRegion-outside :642 and MenuAnchor-outside :665 hit the same MouseRegion line (:364); opaque:false fails both, nothing tells them apart → one test with both assertions; it fails under the mutation) | rest kept
T3 26.12: NEW group test/audit-ta3d @ 924910da6 (ta3 and ta3c are READY+QA, untouched); test/widgets/*_test.dart base 921/0/0 → branch 920/0/0; coverage 10383 = 10383; prbody/ta3d-g-fix a2d709c7a READY — needs QA qa-ta3d-g (not T3).

## RUN T3 27.12 11:25Z (helping) — upstream/dev e34af2750 (#8213). Re-read of ta3 files changed by #8213:
test/widgets/smart_text/render_settings_test.dart | kept | T3 27.12 diff re-read (import only)
test/widgets/smart_text/text_renderer_service_test.dart | kept | T3 27.12 diff re-read (import only)

## RUN T1 28.12 16:20Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e. CLAIM: re-read of the 3 ta3 files changed by it (tour/tour_cubit_test, widgets/lists/items_list_view_test, widgets/short_window_state_screens_test). Changes → NEW group test/audit-ta3e.
test/widgets/lists/items_list_view_test.dart | batch ta3e-1 (REMOVE-DUP x1 ':245 groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח' — same interleaved input + expectGrouped as :279 'groupTitleBuilder שמחזיר null לא מציג כותרת' (which also asserts no headers); grouping in _buildDisplayRows does not depend on groupTitleBuilder; mutation items_list_view.dart:290 if(true) → :279, :262 + 3 flexible-search cases fail; commit 36c618ddb on NEW group test/audit-ta3e) | rest re-read after rewrite (cards → CompactListHeader groups), kept
test/tour/tour_cubit_test.dart | kept | diff re-read (bookCard spotlight rect case dropped upstream with the grid card)
test/widgets/short_window_state_screens_test.dart | kept | diff re-read (LibraryEmptyStateWidget group dropped with the widget; tools empty state cases unchanged)

## QA T2 28.12 16:45Z — qa-ta3e-g: NOT READY. The only removal (items_list_view_test.dart:245 'groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח') is NOT a duplicate: it is the only test that passes groupKeyBuilder WITHOUT groupTitleBuilder (:279 passes a builder returning null — other branch of line 304). Mutation items_list_view.dart:304 groupTitleBuilder?.call → groupTitleBuilder!.call: only the removed test fails (test/widgets/lists + bookmarks + history without it: 495 pass). Restored by revert commit e7d826fd6 on test/audit-ta3e → branch is net-empty vs dev 6e2933a3e. prbody/ta3e-g-qa 18a32948b: do not include ta3e in the combined PR.
test/widgets/lists/items_list_view_test.dart | kept (QA T2 28.12: ta3e-1 removal reverted, e7d826fd6)

CLAIM T3 28.12 22:35Z (dev 0f9235cde, #8267): test/widgets/smart_text/long_line_chunks_test.dart (changed) — auditing now
test/widgets/smart_text/long_line_chunks_test.dart | kept | T3 28.12 diff read + siblings on dev 0f9235cde (#8265/#8267, +4 cases): spaceless 200k-char word → exact join + every chunk ≤ kLongLineChunkChars+kLongWordChars (issue tag); grapheme boundaries (ניקוד, emoji, ZWJ, flag, skin tone × every shift) → every start on a cluster boundary; spaceless word inside a styled span / LRI isolate → null (the in-word path; the older 'ספאן מעוצב ארוך' :130 and 'בידוד' :152 cases use spaced text, so they never reach it); widget: SmartTextWidget paragraphs ≤ limit + full text (issue tag). Run on dev: 31 pass.

CLAIM T3 28.12 22:32Z (dev 0f9235cde): test/widgets/smart_text/anchor_marker_display_contract_test.dart — freed (its only blocker #7669 closed 28.12 20:58Z unmerged; no open PR head of 67 touches it) — auditing now
test/widgets/smart_text/anchor_marker_display_contract_test.dart | kept | T3 28.12 full read on dev 0f9235cde (22 pass): whole group tagged issue #2075 (protected); every case asserts exact geometry / style / tap target in both render paths (SmartTextWidget and ContinuousReadingParagraph). :291 (two identical '[א]' markers route to 0_0/0_1, exact texts) and :326 (distinct looks + routing) share a fixture, but each asserts what the other does not — kept both. No weak assertion found (contains('א') at :252 still tells labels א/ב apart).

## RUN T1 29.12 (helping) — upstream/dev → cb4800b9e (#8303 selection line)
CLAIM T1 29.12 00:50Z: test/widgets/misc/selection_row_regression_test.dart (NEW) test/widgets/misc/app_selection_area_right_click_outside_test.dart (changed) — auditing now. Any change → NEW group test/audit-ta3f.
test/widgets/misc/selection_row_regression_test.dart | kept | T1 29.12 NEW file full read (3, #8269 via #8303): letter shared across paragraphs ('ABC'/'CDEF') → right click on the other paragraph clears; soft-wrapped row: right click on another word of the SAME display row keeps the exact selection, next row clears; drag across 3 paragraphs: endpoint rows keep it (equality with the captured selection), unrelated paragraph clears. isNotEmpty on the drag text only guards the setup (the drag text is Flutter's; preservation is asserted by equality). Overlap with app_selection_area_right_click_outside_test is only the "other row clears" step there with a hard '\n' — different input. Green 3/3.
test/widgets/misc/app_selection_area_right_click_outside_test.dart | kept | T1 29.12 diff read (#8303): first paragraph now 'פסקה\nראשונה' so the unselected word is on another display line (same line now keeps the selection, #8269); assertions unchanged, issue #7928 protected. Green 3/3.
T1 29.12: no commits (all kept).

## RUN T3 29.12 (helping) — upstream/dev → 3cdceaebb (#8309 shared reader title)
CLAIM T3 29.12 01:25Z: test/widgets/reader_nav_center_test.dart (changed) — auditing now. Any change → NEW group.
test/widgets/reader_nav_center_test.dart | kept | T3 29.12 diff read on dev 3cdceaebb (#8309, +2): (a) English PDF title that fits stays ONE paragraph in RTL, name box left of location box — only guard of 'split only when overflowing' (M3 fails only it); (b) afterTitle adjacent (0–12 px) to a split long title + tooltip + no exception — the #4945 requirement for the split layout (M1 not observable, see below).
Mutations in lib/book_common/view/reader_book_title.dart (scratch worktree, dev 3cdceaebb): M2 Row mainAxisSize always min → ONLY text_book_title_overflow "the split title fills the center" fails; M3 split condition (fillWidth || titleOverflows) → true → ONLY reader_nav_center "כותרת PDF באנגלית שנכנסת שומרת על סדר הקריאה ב-RTL" fails; M1 always max → nothing fails, because without fillWidth the title is split only when it overflows, and then the Row fills the width either way (min vs max not observable — lib note, not a test gap).
Green 90/90. T3 29.12: no commits (kept).

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
CLAIM T3 31.12: test/helpers/pdf_non_embedded_hebrew_fixture.dart test/test_helpers/offline_report_script_runner.dart test/test_helpers/plugin_usage_harness.dart test/widgets/app_context_menu_long_submenu_test.dart test/widgets/commentary/commentary_content_loaded_test.dart test/widgets/controls/segmented_control_test.dart test/widgets/controls/status_chip_test.dart test/widgets/indexing_warning_test.dart test/widgets/misc/link_preview_layer_test.dart test/widgets/misc/link_preview_scroll_pixel_snap_test.dart test/widgets/misc/link_preview_scrollbar_edge_test.dart test/widgets/progressive_scrolling_test.dart test/widgets/smart_text/book_background_selection_visible_test.dart — changed on dev since cfbd210aa, no open PR; auditing now. Any change → NEW group test/audit-ta3f.
test/helpers/pdf_non_embedded_hebrew_fixture.dart | kept | T3 31.12 helper (varied/rotated blank pages)
test/test_helpers/offline_report_script_runner.dart | kept | T3 31.12 new shared helper (3 services tests)
test/test_helpers/plugin_usage_harness.dart | kept | T3 31.12 new shared helper (11 test files)
test/widgets/app_context_menu_long_submenu_test.dart | kept | T3 31.12 read fully on dev aa70ad07f (new)
test/widgets/commentary/commentary_content_loaded_test.dart | kept | T3 31.12 diff read (issue #8412: exact index/linkSelectedLine 9200)
test/widgets/controls/segmented_control_test.dart | kept | T3 31.12 diff read (PR #8506 cases; one case moved, none lost)
test/widgets/controls/status_chip_test.dart | kept | T3 31.12 diff = expected colour
test/widgets/indexing_warning_test.dart | kept | T3 31.12 diff = fake field
test/widgets/misc/link_preview_layer_test.dart | kept | T3 31.12 read fully (new)
test/widgets/misc/link_preview_scroll_pixel_snap_test.dart | kept | T3 31.12 read fully (new)
test/widgets/misc/link_preview_scrollbar_edge_test.dart | kept | T3 31.12 diff = onOpen signature
test/widgets/progressive_scrolling_test.dart | kept | T3 31.12 diff read (issue #8401 +2)
test/widgets/smart_text/book_background_selection_visible_test.dart | kept | T3 31.12 read fully (new, #8484)
T3 31.12: no commits (all kept). Goldens changed on dev not opened (rule). test/windows/ui_wait_chain_test.cpp (C++, no area) not audited.

## T2 31.12 (helping) — upstream/dev aa70ad07f: test files on dev in no ledger
test/widgets/smart_text/smart_text_highlight_display_additions_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/widgets/smart_text/smart_text_highlight_whitespace_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 (7c7efc06c → b4d907044: #8619 #8596 #8586 #8607 #8625 #8592 #8602)
CLAIM T1 31.12 21:35Z: test/widgets/navigation/panel_open_handle_semantics_test.dart test/widgets/smart_text/heading_semantics_test.dart test/goldens/partial_book_mark/partial_book_mark_golden_test.dart test/test_helpers/error_log_flush.dart — new/changed on dev since 7c7efc06c; auditing now.
test/widgets/navigation/panel_open_handle_semantics_test.dart | kept | T1 31.12 read fully (new, #8596, 1: handle is its own semantics node — label/button/tap, 80px tall ≤48 wide, parent pane has none of them, semantic tap fires once)
test/widgets/smart_text/heading_semantics_test.dart | kept | T1 31.12 read fully (new, a11y31, 14 = 7 × fast path/HtmlWidget: h1/h2/h3/h6 exact headingLevel, Windows stays plain, plain line level 0, only the heading in a list)
test/goldens/partial_book_mark/partial_book_mark_golden_test.dart | kept | T1 31.12 golden (protected; image not opened)
test/test_helpers/error_log_flush.dart | kept | T1 31.12 new helper used by test/navigation/startup_reveal_without_tabs_test
T1 31.12: no commits (all kept). T1 31.12 run on dev b4d907044: green.

## RUN T2 31.12 21:47Z (helping) — upstream/dev 0cb9cc1b4
test/widgets/lists/nav_tree_tile_compact_density_test.dart | kept | T2 31.12 22:15Z — freed (#8156 and #8046 closed; none of the 71 open PRs, heads fetched 22:05Z, edits it). Read fully on dev 0cb9cc1b4 (5 cases, #7855 in the header): heading row windows/android × children — exact regular height (42 / 48 / 56), exact minTapTarget (40 / kMinInteractiveDimension), compact = exactly minTap or unchanged when already ≤ minTap, expand button inside the row and same size on touch; category row unchanged by density. No other test pumps NavTreeTile with compactMenuMode: true (git grep over the 48 importers) — unique. Nothing to change (not run here; read-only verdict).

## RUN T2 01.01 00:47Z — upstream/dev ca66bd5a2
test/helpers/inline_worker_mutation.dart | helper | T2 01.01 new shared mixin (#8650): runs the repository's worker mutation inline for fakes; used by ~10 test fakes (find_ref, app_scope, utils, design_system, history). Not a test file.
test/helpers/inline_bookmark_removal.dart | helper | T2 01.01 new shared mixin (#8650) for fake BookmarkRepository removal; used by plugin_bridge_reader_tools_api_test + bookmarks tests. Not a test file.

## RUN T3 01.01 01:50Z (helping; ta11–ta14 done) — upstream/dev 23f98fdfd
CLAIM T3 01.01 01:50Z: test/widgets/navigation/nav_toggle_button_semantics_test.dart — changed on dev after the last read (ca66bd5a2), no open PR head touches it; auditing now.
test/widgets/navigation/nav_toggle_button_semantics_test.dart | kept | T3 01.01 full read on dev 23f98fdfd (new, #8597; 1 test × 4 rows isOpen×peek): isButton, accessible name (label or tooltip) exact, toolbar label does not contain it. Mutation MergeSemantics → KeyedSubtree (nav_side_panel.dart:387): only the row open=false peek=true fails among 49 tests of test/widgets/navigation + nav_panel_toggle_arrow_test + nav_side_panel_test. The 3 tooltip rows: siblings check only find.byTooltip (nav_panel_toggle_arrow_test:48/:53, nav_side_panel_test:143/:152) — isButton + not-merged-into-toolbar are unique; kept (table rows, no churn).
T3 01.01: no commits (kept). test/navigation/custom_title_bar_test.dart (changed by #8597) NOT read: open PR #8621 touches it (+ listed in openprs).

## RUN T1 01.01 (helping) — upstream/dev 23f98fdfd → 1c6c0fe91
CLAIM T1 01.01 03:55Z: test/widgets/misc/context_menu_semantics_action_test.dart (new) — auditing now.
test/widgets/misc/context_menu_semantics_action_test.dart | kept | T1 01.01 NEW file full read (4 cases, a11y31 #8601): custom action present and opens the menu (built == 1, entry shown); action prepares the same position as onSecondaryTapDown (non-null + equal); single semantics node with the line label; nested regions open the inner menu (opened.last per line).
T1 01.01: ta3 done for dev 1c6c0fe91; no commits; green.
test/widgets/lists/items_list_view_test.dart | skipped(open PR #8407) | T3 01.01 (changed on dev by #8594, +595)

## RUN T1 01.01 18:21Z (helping; T1 and T3 lists done, T2 on its own) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:50Z (dev 8bd2d6a12): test/widgets/adaptive_side_pane_handle_rebuild_test.dart (new), test/widgets/context_overlay_panel_fit_height_test.dart (new); helper test/helpers/inline_bookmark_writes.dart (renamed from inline_bookmark_removal, not a test) — auditing now.
test/widgets/adaptive_side_pane_handle_rebuild_test.dart | kept | T1 01.01 full read (1, new #8678): handle moves (>3 positions) while built ≤1 on open and 0 on close. No sibling counts handle builds.
test/widgets/context_overlay_panel_fit_height_test.dart | kept | T1 01.01 full read (7, new): default full height, resize follow, fit to content + cap, tap below closes, instant right height on open (defer both), animated both ways, reduced motion instant — exact rects; context_overlay_panel_test/_narrow_window test width/scroll/ESC, not height.
test/helpers/inline_bookmark_writes.dart | kept | T1 01.01 helper (renamed from inline_bookmark_removal), used by bookmark tests — not a test.
T1 01.01: ta3 done for dev 8bd2d6a12; no commits. Green on dev with ta8/ta9 files: 49/0/0.

## RUN T1 01.01 21:21Z (helping) — upstream/dev 0f5df3b1c → d568bacbf
CLAIM T1 01.01 21:26Z (dev d568bacbf): test/helpers/legacy_shortcut_search_entries.dart, real_settings_stores.dart, shortcuts_tab_harness.dart, stored_shortcuts.dart (new helpers, #8679) — auditing now.

## RUN T1 02.01 00:21Z — upstream/dev d568bacbf (unchanged since the 21:21Z run)
CLAIM T1 02.01 00:27Z: resume the 21:21Z claim of the #8679 files (that run stopped without recording results; its one commit fb9439859 on test/audit-ta8h is re-verified now) — auditing now.
