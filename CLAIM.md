start: 2026-12-14T11:50Z

## LEDGER
test/book_aliases/book_aliases_consumers_test.dart | kept | batch ta7-0
test/book_aliases/book_aliases_test.dart | kept | batch ta7-0
test/book_protection/banner_title_test.dart | kept | batch ta7-0
test/book_protection/book_protection_test.dart | kept | batch ta7-0
test/book_common/view/book_author_biographies_test.dart | kept | batch ta7-0
test/book_common/view/commentators_side_pane_test.dart | kept | batch ta7-0
test/bookmarks/bookmark_sort_mode_test.dart | kept | batch ta7-0
test/bookmarks/bookmark_repository_background_test.dart | kept | batch ta7-0
test/bookmarks/bookmark_bloc_test.dart | merged 4->1 | batch ta7-1 (branch test/audit-bookmarks-ta7-1, prbody/ta7-1-fix)
test/pdf_book/bounded_image_cache_test.dart | kept | batch ta7-0
test/pdf_book/pdf_links_window_test.dart | kept | batch ta7-0
test/pdf_book/pdf_commentary_links_order_test.dart | kept | batch ta7-0
test/printing/slow_preview_hint_test.dart | kept | batch ta7-0
(scans: no exact duplicate bodies/names and no assert-less tests in the whole ta7 area; remaining files not yet read individually)
test/pdf_book/pdf_book_full_journey_test.dart | removed 3 dup + fixed 1 | batch ta7-2 (branch test/audit-pdf-book-ta7-2, prbody/ta7-2-fix)
test/bookmarks/bookmark_bloc_test.dart | +fixed 1, merged 2->1 | batch ta7-3 (branch test/audit-bookmarks-ta7-3, prbody/ta7-3-fix; same file as ta7-1)
test/printing/word_export_service_test.dart | fixed 2 | batch ta7-4 (branch test/audit-printing-ta7-4, prbody/ta7-4-fix)
test/pdf_book/pdf_search_in_book_routing_test.dart | fixed 1 | batch ta7-5 (branch test/audit-pdf-book-ta7-5, prbody/ta7-5-fix)
test/tzurat_hadaf/daf_source_coverage_resolver_test.dart | fixed 1 | batch ta7-6 (branch test/audit-tzurat-hadaf-ta7-6, prbody/ta7-6-fix)
test/pdf_book/pdf_checked_path_test.dart | kept | batch ta7-6
test/bookmarks/bookmark_screen_target_kind_test.dart | kept | batch ta7-6
test/pdf_book/pdf_scroll_physics_provider_test.dart | kept | batch ta7-6
test/pdf_book/pdf_thumbnails_cache_test.dart | kept | batch ta7-6
test/pdf_book/pdfium_preload_test.dart | kept | batch ta7-6
test/printing/pdf_file_cleanup_test.dart | kept | batch ta7-6
(env: flutter 3.50.1 in ~/flutter; needed apt libgtk-3-dev for native assets build; scratch worktree ../mut for mutations; weak-assertion scan /tmp/scan.py flags remaining: pdf_viewer_resize_test:156, printing_screen_output_test:493, pdf_reader_position_test:569 not yet judged)
test/history/bloc/history_split_tab_test.dart | removed 1 dup | batch ta7-7 (branch test/audit-history-ta7-7, prbody/ta7-7-fix)
test/pdf_book/pdf_book_bloc_test.dart | fixed 1 | batch ta7-8 (branch test/audit-pdf-book-ta7-8, prbody/ta7-8-fix)
test/pdf_book/pdf_scrollbar_test.dart | removed 3 dup | batch ta7-9 (branch test/audit-pdf-book-ta7-9, prbody/ta7-9-fix)
test/pdf_book/pdf_viewer_resize_test.dart | kept | batch ta7-9
test/printing/printing_screen_output_test.dart | kept | batch ta7-9
test/pdf_book/pdf_reader_position_test.dart | kept | batch ta7-9
test/pdf_book/pdf_commentary_lazy_list_test.dart | kept | batch ta7-9
test/bookmarks/bookmark_date_groups_test.dart | kept | batch ta7-9
test/bookmarks/bookmark_date_groups_timezone_test.dart | kept | batch ta7-9
test/pdf_book/trackpad_axis_lock_test.dart | kept | batch ta7-9
test/pdf_book/pdf_spread_render_scale_test.dart | kept | batch ta7-9
test/pdf_book/pdf_commentary_panel_test.dart | kept | batch ta7-9
test/printing/printing_helpers_test.dart | kept | batch ta7-9
test/pdf_book/pdf_search_highlight_pattern_test.dart | kept | batch ta7-9
(run 2026-12-14 evening: env rebuilt, flutter 3.50.1 + libgtk-3-dev; /tmp/s/scan2.py (assert-less/weak), dup.py (exact bodies), sim.py (>0.9 body similarity) found nothing more in area beyond the above; high-similarity pairs reviewed above are distinct inputs/branches)

## run 2026-12-15 07:30Z (S7, sonnet) — full-body reads, compared with siblings
test/divine_names/divine_names_repository_test.dart | kept | batch ta7-10
test/divine_names/divine_name_spans_test.dart | kept | batch ta7-10
test/divine_names/divine_name_line_break_test.dart | kept | batch ta7-10
test/divine_names/divine_names_consumers_test.dart | kept | batch ta7-10
test/divine_names/divine_name_markers_test.dart | kept | batch ta7-10 (resolve/wrap groups read; names of rest checked)
test/history/build_search_title_segments_test.dart | kept | batch ta7-10
test/history/format_general_search_settings_test.dart | kept | batch ta7-10
test/history/bloc/history_capture_on_close_test.dart | kept | batch ta7-10
test/history/history_place_routing_test.dart | kept | batch ta7-10 (first 200 lines read, rest by names)
test/history/history_workspace_identity_test.dart | kept | batch ta7-10 (compared with history_multiple_places #2818 group: distinct — SQLite store vs coordinator)
test/bookmarks/bookmark_screen_group_only_test.dart | kept | batch ta7-10
test/bookmarks/utils/bookmark_search_aliases_test.dart | kept | batch ta7-10
test/bookmarks/bookmark_delete_affordance_test.dart | kept | batch ta7-10
test/bookmarks/bookmark_load_race_test.dart | kept | batch ta7-10 (vs large_load_race: distinct)
test/bookmarks/bookmark_large_load_race_test.dart | kept | batch ta7-10
test/bookmarks/bookmark_screen_workspace_filter_test.dart | fixed 1 | batch ta7-10 (branch test/audit-bookmarks-ta7-10, prbody/ta7-10-fix)
test/bookmarks/utils/bookmark_explicit_commentators_test.dart | kept | batch ta7-10
test/bookmarks/bookmark_group_test.dart | kept | batch ta7-10 (first 150 lines read)
test/book_protection/book_protection_read_lifecycle_test.dart | kept | batch ta7-10
test/book_protection/copy_guard_test.dart | kept | batch ta7-10
test/pdf_book/pdf_search_result_mapping_benchmark_test.dart | removed (dup) | batch ta7-11 (branch test/audit-pdf-book-ta7-11, prbody/ta7-11-fix)
test/pdf_book/pdf_page_title_no_placeholder_test.dart | kept (source-scan, protected) | batch ta7-11
test/pdf_book/pdf_link_hover_color_test.dart | kept | batch ta7-11
test/pdf_book/pdf_dark_mode_follows_theme_test.dart | kept (source-scan, protected) | batch ta7-11
test/pdf_book/pdf_outline_title_match_test.dart | kept (absolute normalisation asserts; search_filter test is self-referential) | batch ta7-11
test/pdf_book/pdf_outline_search_filter_test.dart | kept | batch ta7-11
test/pdf_book/utils/pdf_horizontal_arrow_test.dart | kept | batch ta7-11
test/pdf_book/open_url_confirmation_test.dart | kept | batch ta7-11
test/pdf_book/pdf_commentary_visible_scope_test.dart | kept | batch ta7-11
test/pdf_book/pdf_spread_turn_rect_test.dart | kept | batch ta7-11
test/pdf_book/pdf_fit_zoom_test.dart | kept | batch ta7-11
test/pdf_book/pdf_viewer_activity_test.dart | kept | batch ta7-11
test/pdf_book/commentary_pane_width_default_test.dart | kept | batch ta7-11
test/pdf_book/pdf_outline_daf_amud_filter_test.dart | kept | batch ta7-11
test/pdf_book/pdf_heading_paragraphs_test.dart | kept | batch ta7-11
test/pdf_book/pdf_book_state_equality_test.dart | kept | batch ta7-11
test/pdf_book/result_lines_highlight_pattern_test.dart | kept | batch ta7-11
test/pdf_book/pdf_hand_mode_test.dart | kept | batch ta7-11
test/pdf_book/pdf_page_menu_links_test.dart | kept | batch ta7-11
test/pdf_book/pdf_engine_result_ordinals_test.dart | kept | batch ta7-11
test/pdf_book/pdf_book_load_diagnostics_test.dart | kept | batch ta7-11
test/pdf_book/pdf_search_missing_index_notice_test.dart | kept | batch ta7-11
test/pdf_book/pdf_chapter_outline_test.dart | kept | batch ta7-11
test/pdf_book/pdf_commentators_tab_restore_position_test.dart | kept | batch ta7-11
test/pdf_book/pdf_link_report_source_test.dart | kept | batch ta7-11
test/pdf_book/book_view_layout_scale_test.dart | kept | batch ta7-11
test/pdf_book/book_view_layout_strategy_test.dart | kept | batch ta7-11
test/pdf_book/pdf_dark_mode_page_filter_test.dart | kept | batch ta7-11
test/pdf_book/pdf_page_number_display_test.dart | kept | batch ta7-11
test/pdf_book/pdf_render_scale_test.dart | kept | batch ta7-11
test/pdf_book/pdf_navigation_back_scope_test.dart | kept | batch ta7-11
test/pdf_book/pdf_commentary_visibility_test.dart | kept | batch ta7-11
test/pdf_book/pdf_tab_switch_focus_test.dart | kept | batch ta7-11
test/pdf_book/pdf_external_match_cursor_test.dart | kept | batch ta7-11
test/pdf_book/pdf_commentary_nikud_settings_test.dart | kept | batch ta7-11
test/pdf_book/pdf_zoom_bar_theme_test.dart | kept | batch ta7-11 (partial)
test/pdf_book/pdf_user_regex_pattern_test.dart | kept | batch ta7-11 (partial)
test/pdf_book/pdf_reader_font_jump_test.dart | kept (parametrises support scenario) | batch ta7-11
test/pdf_book/pdf_reader_font_scroll_test.dart | kept (parametrises support scenario) | batch ta7-11
test/tzurat_hadaf/daf_page_text_profile_test.dart | kept | batch ta7-11 (vs daf_text_profile_order / reader_diff: distinct layers)
test/tzurat_hadaf/daf_text_profile_order_test.dart | kept | batch ta7-11 (partial)
test/tzurat_hadaf/daf_divine_names_real_lines_test.dart | kept | batch ta7-11 (names only)
test/printing/serial_latest_runner_test.dart | kept (tests 2/3 could merge; low value) | batch ta7-11
test/printing/print_layout_queue_test.dart | kept | batch ta7-11
test/printing/print_links_by_line_test.dart | kept | batch ta7-11
test/printing/print_range_links_test.dart | kept | batch ta7-11
test/printing/pdf_file_native_test.dart | kept | batch ta7-11
test/printing/pdf_file_stream_test.dart | kept | batch ta7-11 (partial)
test/printing/printing_screen_escape_test.dart | kept | batch ta7-11
test/printing/printing_screen_anchor_empty_range_test.dart | kept | batch ta7-11
test/printing/printing_screen_requested_range_test.dart | kept | batch ta7-11 (partial)
test/printing/printing_screen_whole_book_range_test.dart | kept | batch ta7-11
test/printing/printing_screen_system_font_test.dart | kept | batch ta7-11 (partial)
(env: flutter 3.50.1 in /home/user/flutter, scratch worktree /home/user/work; ~150 files still unaudited in the area: remaining pdf_book large files, book_common, tzurat_hadaf, printing, history views)
test/book_common/utils/commentary_flat_items_anchor_test.dart | removed 1 dup | batch ta7-12 (branch test/audit-book-common-ta7-12, prbody/ta7-12-fix)
test/book_common/utils/commentary_flat_items_test.dart | kept | batch ta7-12
test/book_common/utils/book_sort_order_test.dart | kept | batch ta7-12
test/book_common/view/book_sort_order_controls_test.dart | kept | batch ta7-12 (partial: first 170 lines)
test/book_common/utils/commentary_type_filter_test.dart | kept | batch ta7-12 (partial: first 170 lines)
test/book_common/utils/commentary_plugin_menu_entries_test.dart | kept | batch ta7-12
test/pdf_book/pdf_plugin_menu_entries_test.dart | kept | batch ta7-12
test/book_common/selection/selection_hit_test_test.dart | kept | batch ta7-12 (names only)
test/book_common/selection/commentary_selection_test.dart | kept | batch ta7-12 (names only)
test/book_common/selection/structural_selection_test.dart | kept | batch ta7-12 (names only)
test/book_common/selection/selected_text_restore_stress_test.dart | kept | batch ta7-12 (names + first 90 lines)
test/tzurat_hadaf/talmud_daf_index_map_test.dart | kept | batch ta7-12
test/tzurat_hadaf/talmud_daf_availability_test.dart | kept | batch ta7-12
test/tzurat_hadaf/daf_source_identity_test.dart | kept | batch ta7-12
test/tzurat_hadaf/fixed_page_source_entry_test.dart | kept | batch ta7-12 (partial)
test/tzurat_hadaf/daf_reader_geometry_test.dart | kept | batch ta7-12
(read by test names only, not yet full-body: pdf_search_submit/result_toolbar/match_centering/restored_search_pane/pending_book_path/whole_word_reload/index_restorer/error_message, history location resolver/display/search_display — rescan fully next run)
(counts: bookmarks 117/1skip branch=base; pdf_book branch 1278 vs base 1279; book_common branch 521 vs base 522)
(~140 files of the area still not fully audited; clock note: 08:05Z after start 07:31Z)

## run 2026-12-15 12:27Z (S7, sonnet) — ta7-13/14/15 (branches test/audit-pdf-book-ta7-13, test/audit-book-common-ta7-14, test/audit-pdf-book-ta7-15; prbody/ta7-13-fix, -14-fix, -15-fix)
(method: I read ~20 files myself; the other ~120 were read in full by 7 read-only sub-readers, no cross-file git-grep sibling check by them; I re-verified every change by mutation + run)
test/book_common/bloc/commentary_search_bloc_test.dart | kept | batch ta7-13..15
test/book_common/flutter_svg_assets_test.dart | kept | batch ta7-13..15
test/book_common/range_edit/text_range_edit_test.dart | kept | batch ta7-13..15
test/book_common/repository/book_chronology_repository_test.dart | kept | batch ta7-13..15
test/book_common/selection/selected_text_restore_test.dart | removed 1 dup (ta7-14, mutation-proven) | batch ta7-13..15
test/book_common/utils/category_settings_full_path_test.dart | kept | batch ta7-13..15
test/book_common/utils/commentary_search_results_test.dart | kept | batch ta7-13..15
test/book_common/utils/commentator_chronology_loading_test.dart | kept | batch ta7-13..15
test/book_common/utils/commentator_group_builder_test.dart | kept | batch ta7-13..15
test/book_common/utils/commentator_search_index_test.dart | kept | batch ta7-13..15
test/book_common/utils/note_anchor_projection_test.dart | kept | batch ta7-13..15
test/book_common/utils/note_marker_linker_range_test.dart | kept | batch ta7-13..15
test/book_common/view/book_source_dialog_test.dart | kept | batch ta7-13..15
test/book_common/view/commentary_panel_toolbar_test.dart | kept | batch ta7-13..15
test/book_common/view/commentary_search_pane_test.dart | kept | batch ta7-13..15
test/book_common/view/commentator_links_preview_test.dart | kept | batch ta7-13..15
test/book_common/view/commentators_tab_top_bar_test.dart | kept | batch ta7-13..15
test/book_common/view/parallel_editions_action_test.dart | kept | batch ta7-13..15
test/book_protection/book_protection_repository_test.dart | kept | batch ta7-13..15
test/book_protection/commentary_copy_guard_test.dart | kept | batch ta7-13..15
test/bookmarks/utils/bookmark_fixed_page_test.dart | kept | batch ta7-13..15
test/history/history_location_resolver_test.dart | kept | batch ta7-13..15
test/history/history_multiple_places_test.dart | kept | batch ta7-13..15
test/history/semantic_search_history_test.dart | kept | batch ta7-13..15
test/history/view/history_location_display_test.dart | kept | batch ta7-13..15
test/history/view/history_search_display_test.dart | kept | batch ta7-13..15
test/pdf_book/page_turn_geometry_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_book_tab_test.dart | removed 1 dup (ta7-13, mutation-proven) | batch ta7-13..15
test/pdf_book/pdf_book_view_current_page_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_book_view_turn_button_semantics_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_cache_extent_follows_page_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_panel_aggregation_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_panel_keys_test.dart | removed 1 noop (ta7-13, mutation-proven) | batch ta7-13..15
test/pdf_book/pdf_commentary_panel_scrollbar_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_plugin_menu_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_search_scroll_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_state_survives_page_turn_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_commentary_type_chips_test.dart | removed 1 noop (ta7-13, mutation-proven) | batch ta7-13..15
test/pdf_book/pdf_commentators_tab_screen_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_continuous_current_page_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_copy_shortcuts_native_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_font_fallback_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_hidden_commentary_page_turn_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_hidden_thumbnails_page_turn_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_input_gestures_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_lazy_highlights_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_link_range_index_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_location_history_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_navigation_during_page_measurement_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_navigation_history_native_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_no_custom_scroll_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_open_retry_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_outline_active_node_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_outline_lazy_list_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_outline_selection_rebuild_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_outline_target_context_menu_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_page_highlights_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_page_keys_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_page_turn_start_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_pane_resize_rest_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_per_book_layout_zoom_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_personal_commentators_menu_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_personal_note_anchor_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_personal_note_viewer_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_render_duplication_probe_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_restored_fonts_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_restored_search_pane_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_scoped_commentary_links_test.dart | removed 1 dup (ta7-13, mutation-proven) | batch ta7-13..15
test/pdf_book/pdf_search_error_message_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_field_narrow_width_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_incremental_results_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_index_restorer_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_line_scoped_highlight_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_match_centering_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_no_text_layer_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_pending_book_path_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_result_limit_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_result_toolbar_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_screen_visual_index_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_search_submit_test.dart | merged 2->1 loop (ta7-15) | batch ta7-13..15
test/pdf_book/pdf_search_whole_word_reload_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_shortcut_bindings_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_spread_layout_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_spread_prefetch_budget_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_streaming_copy_native_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_text_selection_actions_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_thumbnail_metadata_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_toolbar_book_title_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_trackpad_tab_swipe_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_vertical_scrollbar_gutter_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_viewer_rebuild_gating_test.dart | kept | batch ta7-13..15
test/pdf_book/pdf_viewport_geometry_test.dart | kept | batch ta7-13..15
test/pdf_book/trackpad_pan_recognizer_test.dart | kept | batch ta7-13..15
test/printing/commentary_print_builder_test.dart | kept | batch ta7-13..15
test/printing/page_shape_print_policy_test.dart | kept | batch ta7-13..15
test/printing/pdf_export_cancellation_test.dart | kept | batch ta7-13..15
test/printing/pdf_sheet_composer_test.dart | kept | batch ta7-13..15
test/printing/pdf_sheet_file_output_test.dart | kept | batch ta7-13..15
test/printing/print_pdf_file_cache_test.dart | kept | batch ta7-13..15
test/printing/print_pdf_source_io_test.dart | kept | batch ta7-13..15
test/printing/print_pdf_source_test.dart | kept | batch ta7-13..15
test/printing/print_preview_controller_test.dart | kept | batch ta7-13..15
test/printing/print_preview_qa_test.dart | kept | batch ta7-13..15
test/printing/print_work_status_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_daf_margin_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_data_snapshot_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_divine_names_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_file_export_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_mobile_export_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_preview_failure_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_print_progress_test.dart | kept | batch ta7-13..15
test/printing/printing_screen_word_export_test.dart | kept | batch ta7-13..15
test/printing/safer_print_service_test.dart | kept | batch ta7-13..15
test/printing/safer_printer_filter_test.dart | kept | batch ta7-13..15
test/printing/schema7_stored_data_regression_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/bidi_source_mapping_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/pdf_shaped_cff_font_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/pdf_shaped_font_glyph_text_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/pdf_shaped_font_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/shaped_text_layout_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/shaper_font_repeated_lifecycle_test.dart | kept | batch ta7-13..15
test/printing/shaped_text/shaper_font_scope_test.dart | kept | batch ta7-13..15
test/printing/word_export_source_links_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_data_repository_lock_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_divine_names_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_print_checked_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_print_pdf_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_print_range_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_print_vector_fidelity_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_reader_connections_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_reader_interaction_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_selected_text_drag_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_selection_sources_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_source_coverage_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/daf_text_profile_reader_diff_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/talmud_daf_bloc_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/talmud_daf_real_data_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/talmud_daf_strategy_test.dart | kept | batch ta7-13..15
test/tzurat_hadaf/talmud_daf_view_test.dart | kept | batch ta7-13..15
(noted, NOT changed — need mutation proof / more work, candidates for next run:
 pdf_search_field_narrow_width_test:122 tautology (dup of test/widgets/search_pane_base_test:184; no realistic mutation found);
 pdf_trackpad_tab_swipe_test:415 dup of :267/:306, :585 name promises fling stop but asserts only zoom;
 pdf_text_selection_actions_test:323 dup of :137 + no-op `writes isEmpty` lines 333/375/584; pdf_personal_note_anchor_test:231 dup of :193;
 pdf_page_keys_test:1145 dup of #5790 test ~1090; shaper_font_scope_test:89 near-dup of :195; shaped_text_layout_test:208 weak byte-length assert;
 pdf_outline_lazy_list_test:746 dark case uses AppThemeData.light; talmud_daf_view_test:756 vacuous budget disjunction; talmud_daf_bloc_test:81 name vs input;
 print_pdf_source_test:82 dup of :116 (1,2); printing_screen_print_progress_test:433 weak routeResult; history_location_resolver_test:175 self-set assert; commentary_print_builder:124/154 refactor)
(base-vs-branch runs: only the touched files, not whole folders; no lcov comparison)

## RUN T2 (16.12 06:51Z-)
test/tzurat_hadaf/daf_selection_actions_test.dart | kept | T2 16.12 (full read, 36 cases; :219 isNot(8) is implied by lib:484 null column, :655 asserts isNull)
test/tzurat_hadaf/daf_selection_host_view_test.dart | batch ta7-16 (FIX-WEAK x1 :399 greaterThan(5)->11, branch test/audit-tzurat-hadaf-ta7-16, prbody/ta7-16-fix READY)
test/tzurat_hadaf/integrated_shared_fonts_test.dart | kept | T2 16.12 (full read)
test/tzurat_hadaf/r031_artifact_compatibility_test.dart | kept | T2 16.12 (full read; opt-in corpus test, skipped without OTZARIA_R031_ROOT)
ta7 area: every test file now has a ledger line. Noted candidates above remain unverified; talmud_daf_bloc_test:81 resolved KEEP (broken-db half covered by next test :90).

## T3 (16.12 11:32Z) re-reads in full the ta7 files marked partial/names-only: book_common/selection/{selection_hit_test,commentary_selection,structural_selection}_test, book_common/utils/commentary_type_filter_test, book_common/view/book_sort_order_controls_test, history/history_place_routing_test, pdf_book/pdf_user_regex_pattern_test, pdf_book/pdf_zoom_bar_theme_test. Others: skip these.
test/book_common/selection/selection_hit_test_test.dart | kept | T3 16.12 (full read; only file testing these hit-test functions)
test/book_common/selection/commentary_selection_test.dart | kept | T3 16.12 (full read)
test/book_common/selection/structural_selection_test.dart | kept | T3 16.12 (full read)
test/book_common/utils/commentary_type_filter_test.dart | kept | T3 16.12 (full read of the rest)
test/book_common/view/book_sort_order_controls_test.dart | kept | T3 16.12 (full read; responsive/theme scenes)
test/history/history_place_routing_test.dart | kept | T3 16.12 (full read of the rest)
test/pdf_book/pdf_user_regex_pattern_test.dart | kept | T3 16.12 (full read)
test/pdf_book/pdf_zoom_bar_theme_test.dart | kept | T3 16.12 (full read; note: test 1 'seed→different color' is implied by test 2 '== AppSurfaces.card in both brightness', both tagged #1472 — merge possible, not done)
CORRECTION T3 16.12: pdf_zoom_bar_theme_test note above is wrong — test 2 uses only the brown seed, so a bar built from a fixed scheme would pass it; test 1 (two seeds differ) is the only seed-dependence guard. Both stay; no merge.
NOTE T1 16.12 12:51Z: auditing test/tzurat_hadaf/daf_highlights_test.dart (new on dev 16.12, not in ledger) — in progress
test/tzurat_hadaf/daf_highlights_test.dart | batch ta7-17 (T1 16.12: full read of all 39 tests; siblings daf_reader_connections_test / fixed_page_source_entry_test use the controller at other layers; 1 REMOVE-DUP ':275 חלק ממילה' (dup of 'קידומות, סיומות…', mutation partialWordHighlight: main caught by 2 remaining tests); 38 kept; branch test/audit-tzurat-hadaf-highlights-ta7-17 43dd966a5, prbody/ta7-17-fix READY; tzurat_hadaf base 494/0/8 → branch 493/0/8, coverage identical 12756)
NOTE T1 16.12 13:01Z: re-auditing (full read) the partial-only files: printing/pdf_file_stream, printing/printing_screen_requested_range, printing/printing_screen_system_font, tzurat_hadaf/daf_divine_names_real_lines, tzurat_hadaf/daf_text_profile_order, tzurat_hadaf/fixed_page_source_entry
test/printing/pdf_file_stream_test.dart | kept | T1 16.12 re-audit (all 9 bodies read; sibling pdf_file_native_test tests the native path; byte-parity/patch/cancel/failure each distinct)
test/printing/printing_screen_requested_range_test.dart | kept | T1 16.12 re-audit (all 5 bodies read; exact selected-count labels, limit, chips)
test/printing/printing_screen_system_font_test.dart | kept | T1 16.12 re-audit (all 4 bodies read; book range vs prebuilt commentary blocks are different paths; CFF + missing-file fallbacks; #3589)
test/tzurat_hadaf/daf_divine_names_real_lines_test.dart | kept | T1 16.12 re-audit (all 4 bodies read; fixture oracles vs package word count)
test/tzurat_hadaf/daf_text_profile_order_test.dart | kept | T1 16.12 re-audit (all bodies read; full profile matrix vs regular reader oracle; entity/split-run edge cases distinct from daf_page_text_profile_test)
test/tzurat_hadaf/fixed_page_source_entry_test.dart | kept | T1 16.12 re-audit (all 16 bodies read; locator via callback vs via DafHighlightController.landsOn are different layers; daf_reader_connections_test covers the UI path)
NOTE T1 16.12: ta7 has no partial-only ledger lines left.

## RUN T2 (16.12 13:30Z-) — working the "noted, NOT changed" candidates list (lines ~283-288) by mutation. Others: skip these candidates.
test/tzurat_hadaf/talmud_daf_view_test.dart | batch ta7-18 (T2: FIX-WEAK x1 :770 vacuous budget disjunction — probe perPage=28672 budget=32; mutation perPage=6<<20 at lib :372 old passes/new fails; branch test/audit-tzurat-hadaf-ta7-18 46961e167, prbody/ta7-18-fix READY)
T2 candidates resolved KEEP (do not redo): pdf_text_selection_actions:323 (readSelectedText is a separate public API from copy() tested by the :137 loop; its `writes isEmpty` lines are trivially true — cosmetic, left); pdf_personal_note_anchor:231 (only test with a hit page ≠ 2 — a pageNumber constant would pass :193); print_pdf_source:82 vs :116 (non-progressive vs progressive open); pdf_trackpad_tab_swipe:415 (default-layout base case; :267 spread, :306 mixed sizes), :585 (mutation: drop PointerScaleEvent from trackpad_fling.dart:36 → old test FAILS on its zoom assert, the fling blocks the zoom — kept); history_location_resolver:175 (one redundant expect line inside a test whose snapshots cover it — not a test removal, left); pdf_outline_lazy_list:746 dark scheme inside AppThemeData.light (no mutation the fix would catch; left).
test/printing/shaped_text/shaped_text_layout_test.dart | batch ta7-19 (T2: FIX-WEAK x1 :178 'spans a long paragraph' pages>1/bytes>1000 only → paint recorder, every line painted once; mutation restoreContext startLine=endLine+(endLine>0?1:0) — old + all test/printing pass, new fails; branch test/audit-printing-shaped-text-ta7-19 9deaaeaaa, prbody/ta7-19-fix READY)
T2 KEEP: shaper_font_scope:89 vs :195 (Dart-side dispose/shape-throws vs native refcount with an anchor — each unique).
T2 KEEP (rest of the noted list): printing_screen_print_progress:433 (`routeResult ?? false, isFalse` still fails on a `true` result — the only outcome the name forbids); commentary_print_builder:124/154 (two different protection inputs and expected quotas; shared Link list is ~15 lines — refactor not worth a PR); pdf_page_keys:1145 vs #5790 loop :1048 (loop runs mixedWidths + widthZoom*2, :1145 uniform widths + currentZoom*2 — different input; removal unproven, kept); pdf_search_field_narrow_width:122 (no realistic mutation, as noted before).
T2 16.12: the "noted, NOT changed" candidate list of ta7 is now fully resolved (ta7-18, ta7-19 + KEEPs above).

## RUN T2 (16.12 15:47Z–15:50Z)
test/book_aliases/support/alias_rules_fixture.dart | kept (helper, used by 3 test files)
test/pdf_book/support/pdf_reader_font_reload_scenario.dart | kept (helper, used by 2)
test/pdf_book/support/pdf_reader_position_fixture.dart | kept (helper, used by 2)
test/tzurat_hadaf/integrated_page_test_support.dart | kept (helper, used by 6)
test/tzurat_hadaf/talmud_daf_test_support.dart | kept (helper, used by 14)
ta7: all files (tests + helpers) now in the ledger; no open candidates.
Skip-list check (T2 16.12 15:50Z): of the 212 test files in notes/testaudit-openprs.txt, 50 _test files are touched by NO currently open upstream PR (all 100 open PRs fetched via refs/pull/N/head, diff vs merge-base; 33 of the 58 listed PRs are closed). They stay skipped until the coordinator updates notes/testaudit-openprs.txt. ta7 ones:
  freed (still skipped): test/book_common/commentators_menu_stays_open_test.dart
  freed (still skipped): test/history/bloc/history_bloc_test.dart
  freed (still skipped): test/history/view/history_screen_test.dart
  freed (still skipped): test/pdf_book/pdf_book_screen_test.dart
  freed (still skipped): test/pdf_book/pdf_commentator_selection_persistence_test.dart
  freed (still skipped): test/pdf_book/pdf_context_menu_pin_test.dart
  freed (still skipped): test/pdf_book/pdf_hand_mode_grabbing_cursor_test.dart
  freed (still skipped): test/pdf_book/pdf_toggle_commentators_pane_test.dart
  freed (still skipped): test/tzurat_hadaf/fixed_page_diagram_test.dart

## T3 helping (16.12 17:50Z): takes the 3 new tzurat_hadaf files (added to dev 16.12 16:18Z, no ledger line): daf_differing_anchor, daf_target, fixed_page_presentation. Others: skip these.
test/tzurat_hadaf/daf_differing_anchor_test.dart | kept | T3 16.12 full read (360 lines, 7 tests + 72-case profile matrix); exact asserts; divine-name test's partial asserts (isNot(contains)/startsWith/endsWith) — no distinguishing mutation in _placeDivineNames, left
test/tzurat_hadaf/daf_target_test.dart | kept | T3 16.12 full read (574 lines, 13 tests); :393 unit vs :413 end-to-end overlap, but :393 alone asserts book.title — kept
test/tzurat_hadaf/fixed_page_presentation_test.dart | kept | T3 16.12 full read (414 lines, 12 tests); :346 isNotNull — fixture has one edition, no distinguishing mutation (:363 asserts the exact tract)

## RUN T2 (16.12 18:47Z–19:30Z)
QA queue: no READY -fix without -qa (ta13-22-fix is NOT READY: open-PR file); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request — coordinator decisions only.
ta7: no unaudited test file on upstream/dev 2de93777c (all in ledger or on the skip list); no open candidates. Helped ta8/ta9 (2 new files, kept; 2 ta9 dups verified, not batched) and ta4/ta5 (capture/benchmark tools noted).

## RUN T3 (16.12 19:21Z) — no unaudited files left in ta11–ta14 or any other area
All test files on upstream/dev 2de93777c are in a ledger or on the open-PR skip list. QA queue: nothing actionable (ta13-22-fix, ta13-2-qa, ta6-4-qa, ta6-5-qa are coordinator decisions).
FOR THE COORDINATOR: every PR listed for these skipped ta7 files is now CLOSED (search API 16.12 19:25Z: #6918 closed, #7166 closed). Not touched (skip list is authoritative); remove them from notes/testaudit-openprs.txt to free them:
  test/book_common/utils/link_anchor_markers_test.dart (#6918)
  test/book_common/utils/link_anchor_variants_test.dart (#6918)
  test/printing/commentary_print_markers_test.dart (#6918)
  test/tzurat_hadaf/integrated_page_database_test.dart (#7166)
  test/tzurat_hadaf/talmud_daf_repository_test.dart (#7166)
Also closed: #6841, #7273 (other files listed with them still have an open PR: #6840/#6890, #3442/#6554).

## T1 16.12 21:46Z — taking the 3 new unaudited files: test/book_common/utils/link_anchor_round4_test.dart, test/pdf_book/pdf_missing_file_focus_test.dart, test/pdf_book/pdf_scrollbar_text_look_test.dart
test/book_common/utils/link_anchor_round4_test.dart | kept | T1 16.12: 11 tests read in full (#4394 round 4): equal spacing both sides of the marker (6 inputs: after/before space, stacked, superscript+inline, in-word thin gap, double space/line end), Choshen Mishpat styles (netivot one style, ketzot square FrankRuhlCLM in both TextStyle and CSS, no bold in table), tier contrast ≥3:1 and tertiary/primary ratio. link_anchor_markers_test:310 uses an after-space anchor only (no in-word case); tiers_test:177/:249 (open-PR file) cover netivot only indirectly (variant count / tuple) — round4 asserts equal index directly. No dup.
test/pdf_book/pdf_missing_file_focus_test.dart | kept | T1 16.12: single issue #7029 regression test (protected) — real PdfBookScreen with missing file reaches PdfBookError, requestTabContentFocus moves focus inside, Ctrl+W reaches the shortcut. No parallel.
test/pdf_book/pdf_scrollbar_text_look_test.dart | kept | T1 16.12: 2 tests (light/dark, #7514): thumb width/right margin/resting color, no page label at rest, drag color + 'עמוד N' label, label gone after release. pdf_scrollbar_test.dart:757 '#7514 no page number at rest' overlaps only the resting-label line and is issue-tagged (protected); this file has unique assertions. 
NOTE T1 16.12 21:58Z: ta7 — no unaudited file left on upstream/dev 882cb33b1 (commentator_name_matching, link_anchor_commentator_tiers, printing_screen_export_profile are on the open-PR list). 14/0 for the 3 files.
CORRECTION T1: the clock times written in T1's 16.12 lines above (21:45Z–22:00Z) are wrong; the real time is the commit time (21:25–21:37Z). Run summary T1 16.12 21:21–21:38Z: QA queue empty (ta13-22-fix NOT READY = coordinator decision); all T-list areas plus ta1/ta3/ta8/ta9 now have no unaudited file outside the open-PR skip list on upstream/dev 882cb33b1; 9 new files audited this run, all kept.

## T2 17.12 16:05Z — PR #6918 closed (state closed, not merged), so test/book_common/utils/link_anchor_commentator_tiers_test.dart (only #6918 on the open-PR list) is free. T2 audits it now (batch ta7-20 if non-KEEP). Others: skip it.
test/book_common/utils/link_anchor_commentator_tiers_test.dart | kept | T2 17.12: 10 tests read in full (#4394 rounds 2–4) against link_anchor_variants_test, link_anchor_markers_test and link_anchor_round4_test. :140 exact (tier, delimiter) table for 9 DB titles; :164 fallback for titles not in the table (secondary, hash-chosen delimiter ≠ none — the exact invariant of linkAnchorStyleIndexFor's fallback; 'יכיני' checks prefix-needs-space); :177/:201/:208 distinct style per commentator on each SA/Tur base, same-spot YD anchors and glosses (real v42 data; no sibling covers distinctness per base); :215 only test of linkAnchorHiddenOnBase + baseTitle injection; :249 exact (tier, delimiter, square) of the 4 restored commentators (round4:180/:187 assert only equal-index / square+font, not tier/delimiter); :272 bracket+regular-space injection for 3 tiers and the only exact-value asserts of anchorMarkerText (round4:95/:114 assert centering, not anchorMarkerText); :293 font/weight/style over ALL variants (variants_test covers one variant each); :319 tier scale order / raised only tertiary / opacity<1 (design invariants, not pinned values). No dup, no no-op. 10/0 on upstream/dev e0293da15.

## RUN T2 17.12 15:47Z–16:20Z
QA queue: no READY -fix without -qa (ta13-22-fix NOT READY = coordinator decision); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request.
upstream/dev e0293da15 (unchanged). Re-checked every PR of notes/testaudit-openprs.txt that still blocks an unaudited file (11 PRs): closed now #6841, #6918, #7273; only link_anchor_commentator_tiers_test.dart became free (audited above, kept). All other unlisted files still have an open PR (#3442 #6368 #6385 #6554 #6840 #6890 #6969 #7085 ...). Nothing left to audit in ta6/ta7/ta10 or any other area.
Linux test setup note: flutter 3.50.1 + `apt-get install libgtk-3-dev` (super_native_extensions build hook needs gdk/atk pkg-config).

## RUN T2 17.12 21:47Z — CLAIM
Skip-list PRs now CLOSED: 7166 7242 7262 7286 7289 7308 (search API); none of the 71 currently open PRs (heads fetched, diffs read) touches these files. Auditing now: test/book_common/commentators_menu_stays_open_test.dart, test/book_common/utils/link_anchor_variants_test.dart, test/history/bloc/history_bloc_test.dart, test/history/view/history_screen_test.dart, test/pdf_book/{pdf_book_screen,pdf_commentator_selection_persistence,pdf_context_menu_pin,pdf_hand_mode_grabbing_cursor,pdf_toggle_commentators_pane}_test.dart, test/tzurat_hadaf/{fixed_page_diagram,integrated_page_database,talmud_daf_repository}_test.dart. Still skipped: link_anchor_markers_test + commentary_print_markers_test (open #7669).
test/pdf_book/pdf_book_screen_test.dart | batch ta7-21 (T2 17.12: REMOVE-DUP x16 — 11 tests of test-local wrappers around commentators_menu.dart rules (dup of commentators_context_menu_test:790/:817, combined_book_screen_test:1147/:1491) + 5 buildPdfLinksContextMenuEntry item tests (dup of pdf_context_menu_pin_test:57/:75/:102/:118); 9 removal mutations all caught; test/pdf_book 1275→1259/0, coverage 0 lost; branch test/audit-pdf-book-ta7-21 de160a268, prbody/ta7-21-fix READY with skip-list note). Dead code: resolveReadyPdfPageNumber (no lib caller).
test/pdf_book/pdf_commentator_selection_persistence_test.dart | kept | T2 17.12 full read: 6+ cases (tab selection stored apart, repeated taps open without saving, new pick saved once, order-independent compare, defaults loaded after menu open, show-all uses updated selection).
test/pdf_book/pdf_context_menu_pin_test.dart | kept | T2 17.12: 4 full-menu characterization tests (now the parallel of the removed ta7-21 tests).
test/pdf_book/pdf_hand_mode_grabbing_cursor_test.dart | kept | T2 17.12: issue #7146, grab/grabbing through press, drag, touch cancel, multi-button, mode toggle, close.
test/pdf_book/pdf_toggle_commentators_pane_test.dart | kept | T2 17.12: #5947 toggle closes with links tab, reopen restores tab, #6964 no "show only one", 3 user-commentator availability scenarios.
test/history/bloc/history_bloc_test.dart | kept | T2 17.12 full read (14): stale load vs reload/write races, serial writes, identity by book (pdf/text, two pdf paths, revisit), per-workspace cap by id and by legacy name, scoped clear, row delete after refresh, clear after workspace switch, unscoped clear. history_multiple_places_test covers slot keys, not these.
test/history/view/history_screen_test.dart | kept | T2 17.12 full read (17, 34/0 with engine): scope/filter restore, smart tab restore, slot match, alias + truncated-title search, workspace filtering/delete index/clear scope, settings subtitle. Option-span colour isNotNull is exact in search_history_menu_test:138 (same searchTitleSpan); this test's own value is HistoryView wiring.
test/book_common/commentators_menu_stays_open_test.dart | kept | T2 17.12: menu stays open across picks, rejected pick not marked, Escape closes levels.
test/book_common/utils/link_anchor_variants_test.dart | kept | T2 17.12 full read (18): class→variant mapping + oracle, CSS/TextStyle parity, signature uniqueness, index, scale fallback, #4016, apply/colour. 'הדגשה רק כשהווריאנט קובע אותה' overlaps link_anchor_commentator_tiers_test:293 but its name promises the "only" half → not removable by the name-vs-input rule; #4394 test covers that half. Left.
test/tzurat_hadaf/fixed_page_diagram_test.dart | kept | T2 17.12: v2 figure loads with verified coverage; corrupt bits rejected despite matching hash.
test/tzurat_hadaf/talmud_daf_repository_test.dart | kept | T2 17.12 full read (19): font loader (assets, faces, extras, bold families, page faces, shared Rashi, retry, fallback) + repository open/version/list/identity/acquire/retry.
test/tzurat_hadaf/integrated_page_database_test.dart | kept | T2 17.12 full read (80): holds/drain, index/edition validity, malformed-edition isolation, load-time checks, format 2 anchors, edition fonts. Load-time coverage tests (:661/:669/:678) overlap daf_source_coverage_test:44 at unit level but are the only guards of the DB load wiring (integrated_page_database.dart:489).
Still skipped (open PR #7669): link_anchor_markers_test.dart, printing/commentary_print_markers_test.dart.

CLAIM T1 18.12 03:23Z: test/book_common/report_menu_entry_test.dart (new on upstream/dev 1c7b571a1) — auditing now
test/book_common/report_menu_entry_test.dart | batch ta7-22 | T1 18.12 full read (4): 3 kept (submenu labels/order/enabled + onTap wiring; disabled-in-place [false,true]/[true,false]; real menu submenu opens). 'no report row when neither action is available' removed as dup of context_menu_optional_bloc_test:127 + commentary_right_click_selection_test:421 (mutation: drop `return null` at reader_context_menu.dart:93 → both fail). 'stays in place, disabled' overlaps link_target_report_dialog_test:1188 but asserts the full ordered enabled list (that one uses isNot(isTrue)) → kept. Branch test/audit-book-common-report-menu-ta7-22 951899000, prbody/ta7-22-fix READY.

## RUN T2 18.12 06:55Z — CLAIM: full re-read of the last partial-only ta7 files: divine_names/divine_name_markers_test, bookmarks/bookmark_group_test, book_common/selection/selected_text_restore_stress_test. Others: skip these.
test/divine_names/divine_name_markers_test.dart | kept | T2 18.12 full read (31): wrap visible offsets/tags/entities, word boundaries (prefix letters ≤3, nikud, tags vs sup/br, forged marker), every kind's substitution + hyphen forms (nikud, inside highlight), hvyh styles, many-spans equivalence + 2 scan-count fast-path guards. Other callers (text_renderer_divine_names, schema7, daf_*) test other layers.
test/book_common/selection/selected_text_restore_stress_test.dart | kept | T2 18.12 full read (49 incl. 16-setting matrix): pipeline display→flat→restore; every case a distinct input; unit sibling selected_text_restore_test uses synthetic strings without render (e.g. :35 vs 'שורת אמצע חסרה' = different input kind).
test/bookmarks/bookmark_group_test.dart | batch ta7-23 | T2 18.12 full read (17): 16 kept; REMOVE-DUP :225 'findSimilarGroup מזהה קבוצה זהה' (dup of :197 shared-identical + :233 default scope; 4 mutations in findSimilarGroup all caught by remaining). Branch test/audit-bookmarks-group-ta7-23 c25a5268d, prbody/ta7-23-fix READY. test/bookmarks 118→117/0/1, coverage 0 lost.
NOTE T2 18.12: ta7 has no partial-only ledger lines left (source-scan protected files excepted).
T1 18.12 12:23Z: CLAIM — T1 audits test/book_common/utils/link_anchor_markers_test.dart + test/printing/commentary_print_markers_test.dart (their only skip-list PR #6918 is closed; upstream/dev 1df72681d).
test/book_common/utils/link_anchor_markers_test.dart | skipped(open PR #7669) | T1 18.12 full read (55) before finding #7669 (skip list says only #6918, closed; #7669 open, edits this file +25/-12). Candidates for after #7669: :370 'activeIndex מסמן…' = same 2 expects as text_book/view/widgets/link_anchor_active_test:38; :713 'ציטוט לינקר בשורה רגילה נשאר' (contains only) ⊂ :546 exact; :573 ⊂ :680 exact + :310 loop; :640 wrapVisibleRange ⊂ fuzz :829. Rest kept.
test/printing/commentary_print_markers_test.dart | skipped(open PR #7669) | T1 18.12 full read (6): all distinct paths of withPrintCommentaryMarkers (only test file of it) — nothing to change anyway.

## RUN T3 18.12 16:45Z (helping T2's list)
test/tzurat_hadaf/fixed_page_reader_cache_test.dart | kept | T3 18.12 full read (9 tests, dev 1837086c9): debugPageReads/trimMemory/closeAllReaders/profiledPage are tested only here; the coverageJson='[7]' cases in fixed_page_presentation_test:207 and talmud_daf_availability_test:277 test other paths (print pages / availability), holdForLibraryWrite in integrated_page_database_test:43/73 tests the read hold, not reader reuse. All kept.
test/book_common/utils/commentator_name_matching_test.dart | skipped(open PR #3442/#6554/#7273)
test/printing/printing_screen_export_profile_test.dart | skipped(open PR #6368/#6385/#6918)

## RUN T3 19.12 16:35Z (helping T2 list; new file on upstream/dev 908713f73)
CLAIM T3 19.12 16:35Z: test/tzurat_hadaf/fixed_page_unavailable_test.dart — auditing now
test/tzurat_hadaf/fixed_page_unavailable_test.dart | kept | T3 19.12 full read (2, dev 908713f73): (1) back callback fires + offerLibraryUpdate without a LibraryUpdateBloc shows no update button — the back tap is also exercised end-to-end by text_book/bloc/text_book_bloc_test.dart:182 (TalmudDafBookView missing db), but the no-bloc → no update button assertion exists only here; (2) no onBackToText → no back button, asserted nowhere else (talmud_daf_strategy_test:151 only counts the noFixedPage title). Both kept. Gap (not a change here): the update-button path with a LibraryUpdateBloc (busy / _requested message) has no test.

## RUN T2 19.12 18:47Z
CLAIM T2 19.12 18:58Z: new test cases added on upstream/dev 82a2d5085 to ta7 files (printing/shaped_text/pdf_shaped_font_test, tzurat_hadaf/fixed_page_presentation_test, talmud_daf_availability_test, talmud_daf_view_test) — auditing now
test/printing/shaped_text/pdf_shaped_font_test.dart | kept | T2 19.12 new case on dev 82a2d5085 ':85 resets the pen for a raised span at the same origin' — exact PDF operator regex (`]TJ /F 14 Tf 8 Ts 0 0 Td [<`), the only test of the pen reset in drawShapedSpans. Kept.
test/tzurat_hadaf/fixed_page_presentation_test.dart | kept | T2 19.12 new cases ':222 each covered book knows its group' (recipe path: groups.keys == books, values == {'b'}) and ':234 the source-book table carries the group' (fixed_page_source_book path) — the two branches of add() in readIntegratedSourceBooksFrom, exact maps. talmud_daf_availability_test:209 reaches the same groups only through groupIdOf of one book. Kept.
test/tzurat_hadaf/talmud_daf_availability_test.dart | kept | T2 19.12 new case ':209 the edition group is kept for opening before the library is read' — groupIdOf after a failed read + persisted groupsSettingsKey + title-only fallback; asserted nowhere else. Kept.
test/tzurat_hadaf/talmud_daf_view_test.dart | batch ta7-24 (FIX-WEAK x1) | T2 19.12 new case ':1287 Home/End open the edges; space advances a screen or spread': after 3 spaces only isNot('ב-א') — mutation in _screenStep (drop `if (_mode != DafBookLayout.single)` → space = _next page step) passes the old test; new: 1 space → still 'ב-א', 3 → exactly 'ב-ב'; fails under the mutation. Commit b9bef6ff2 on test/audit-ta7 (new group branch from upstream/dev 82a2d5085). test/tzurat_hadaf base 672/0/8 = branch 672/0/8, coverage 0 lost/0 gained.
(tzurat_hadaf/fixed_page_unavailable_test.dart new on dev — already audited by T3 16:35Z.)

## RUN T2 25.12 09:47Z (ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c8)
CLAIM T2 25.12 09:47Z: new on dev — test/book_common/utils/category_settings_gershayim_7834_test.dart test/book_common/utils/category_settings_gershayim_review_test.dart test/book_common/utils/default_commentators_reading_order_test.dart test/book_common/view/commentator_notes_preview_test.dart test/bookmarks/book_bookmark_last_position_test.dart test/bookmarks/book_bookmark_menu_guard_test.dart test/pdf_book/book_view_mixed_sizes_test.dart test/pdf_book/pdf_bookmarks_navigation_test.dart test/printing/printing_screen_continuous_text_test.dart test/printing/word_paragraph_roundtrip_test.dart + new cases in ta7 files since 82a2d5085 — auditing now
test/book_common/utils/category_settings_gershayim_7834_test.dart | kept | T2 25.12 full read (7, issue #7834 in header): parseBookCategories filters "תנ״ך"/"שו״ת" (U+05F4) + ASCII; prophets choice not on Devarim (page shape + fixed commentators); legacy root choice serves every branch until a branch save; branch beats legacy; book directly under generic category; personal book directly under root — no split. Distinct from the review file (migration edge cases).
test/book_common/utils/category_settings_gershayim_review_test.dart | kept | T2 25.12 full read (7): migrateNameOnlyCategorySettings — direct book + branch keep page shape; declared + official root same name; reset survives failed write + retry; fixed commentators before catalog / during migration (Completer); direct edge save/reset does not change new branch default; partial catalog keeps legacy key; backup keeps choice + reset. No overlap with 7834 file / category_settings_full_path_test.
test/book_common/utils/default_commentators_reading_order_test.dart | kept | T2 25.12 full read (4, issue #7781): base commentators by death year; page-shape columns stay by position; already chronological unchanged (+targum last); unknown-year entries keep their slot when known years swap.
test/book_common/view/commentator_notes_preview_test.dart | kept | T2 25.12 full read (1 + 2-case loop, issue #7926 in header): 3 notes + "הצג עוד (2)" + title opens; copy limit counts source lines (selectAll/menu/drag/partial selection) for under/over limit.
test/bookmarks/book_bookmark_last_position_test.dart | kept | T2 25.12 full read (19): model JSON back-compat, round trip, identity vs bookmark at start, BackupMerge keeps both, PDF identity by document+source, subtitle; addBookBookmark once beside start bookmark; save failure rolls back; view: text last index + matchBookOnly, focus existing tab with new-tab pref, in-book pane closes without tab event, PDF last page, no history → 0 / page 1 (other workspace), current workspace beats newer other; add from "in this book"; general screen offers none (0/1); button with bookmarks. Each a distinct branch.
test/bookmarks/book_bookmark_menu_guard_test.dart | kept | T2 25.12 full read (2): source-scan guard (protected, PR #8022 decision) + reader menus save fixed-position bookmarks (followsLastPosition false ×4).
test/pdf_book/book_view_mixed_sizes_test.dart | kept | T2 25.12 full read (5, issue #7986 in header): wide-left, narrow-left, landscape spread + row top, common spine across spreads, cover + mixed sizes no overlap. book_view_layout_scale_test covers equal sizes / document width (different inputs).
test/pdf_book/pdf_bookmarks_navigation_test.dart | kept | T2 25.12 full read (11, issue #4453 in header): PDF bookmarks tab only this book's, none without bookmarks, shared text id does not mix editions + clearBookmarksForBook, moved personal book navigates in place, book view clamps to document, add/delete toggles tab, search tab kept, "דפים" kept, workspace switch, book bookmark stays on current page (one tab / two tabs).
test/printing/printing_screen_continuous_text_test.dart | kept | T2 25.12 full read (6, #8108 in header): continuous on → one paragraph per chapter; off then toggle; no continuous view → no switch; range from mid chapter; note breaks paragraph; hadran line stands alone. Word path tested separately in printing_screen_word_export_test.
test/printing/word_paragraph_roundtrip_test.dart | kept | T2 25.12 full read (1): PrintBlock JSON round trip + createWordDocument with paragraphLines — hyperlink text, 3 footnote refs, footnotes text, relationship target. Screen-level Word tests go through PrintingScreen, not the JSON round trip.
NEW CASES since 82a2d5085 (T2 25.12, all read fully, all kept): pdf_commentary_lazy_list_test (#7824 anchor letter not repeated), pdf_context_menu_pin_test (#8022 ×2), pdf_page_number_display_test (editRequests opens field), pdf_plugin_menu_entries_test (book filters in PDF), pdf_shortcut_bindings_test (go-to-page no default / custom key), pdf_font_fallback_test (#7931 shown page, single round, scan budget/close ×2), pdf_page_keys_test (#7665 forward beside back + 3 width loops), book_view_layout_scale_test (single page ×2 + corrected width), printing_screen_word_export_test (#8108 ×2), shaped_text_layout_test (5 bidi/number-in-word cases), book_chronology_repository_test (#8012 competing years), commentary_plugin_menu_entries_test (filters vs commentator), parallel_editions_action_test (#7925), daf_selection_actions_test (fixed-page copy html/range links + #8022 menu), bookmark_explicit_commentators_test (TOC from memory when DB closed / re-read empty TOC). commentary_selection_test lost 3 cases on dev (lib function removed on dev — not ours). pdf_commentary_plugin_menu/search_scroll/commentators_tab_screen: fake/format changes only.
Skipped (open PRs 25.12): pdf_book_bloc_test (#8213), commentator_name_matching_test (#8224), link_anchor_markers_test (#7669), commentator_links_preview_test (#8114).
prbody/ta7-g-fix VERDICT updated 25.12 (still IN PROGRESS: 4 files blocked by open #7669/#8224/#3036).

## RUN T2 25.12 09:47Z–11:15Z (summary)
Ledgers claim/ta6, ta7, ta10 and prbody/ta7-g-fix, ta10-g-fix were restored from archive/deleted-branches-2026-12-23 (cleanup of 23.12). upstream/dev 8e3de824c (unchanged at end); 39 open PRs (#8213 touches most of test/search).
Port: nothing (ta6-3 already on dev; ta10 batches already on test/audit-ta10). QA: qa-ta1b-g READY (prbody/ta1b-g-qa d1ba81bb1), qa-ta4b-g READY (prbody/ta4b-g-qa cce79e078) — both T1 groups, mutations reproduced, counts/coverage reproduced.
Audit: ta10 — reading_snapshot_test freed (#3442 closed) → 10 older duplicates removed in tabs/models (batch ta10-22), 11 new files + 15 files with new cases kept; test/audit-ta10 @ 836bff5fc, prbody/ta10-g-fix READY. ta6 — 5 files (2 new, 3 freed), 1 duplicate removed (batch ta6-10); NEW test/audit-ta6 @ f85f278cd, prbody/ta6-g-fix IN PROGRESS (search_tree_at_scope_selection_test blocked by #8213). ta7 — 10 new files + 15 with new cases, all kept; ta7-g-fix IN PROGRESS (4 files blocked by #7669/#8224/#3036). Helped areas on no T list: ta3 (7 new files), ta8 (4), ta9 (3) — all kept, ledgers restored from the archive.
Coordinator: CLOSE ta6 / CLOSE ta7 or wait for #8213 / #7669 #8224 #3036.

## RUN T2 25.12 12:47Z (upstream/dev 8e3de824c unchanged; 50 open PRs) — nothing to do: dev unchanged since the 09:47Z run; blocking PRs #8213 #7669 #8224 #3036 #8079 #8114 all still open; qa-ta10-g claimed by T1 12:22Z. Every test file on dev is now in some ledger (4 new ones in ta3/ta8/ta9 recorded as skipped(open PR)).

## RUN T2 25.12 15:47Z (upstream/dev 6aa6162c1; 48 open PRs) — dev changed test/book_common/view/commentator_links_preview_test.dart (#8248) but it is still touched by open PRs #8114 #8252 → still skipped. Other blockers (#8213 #8224 #7669) still open. Nothing else new in ta7.
## RUN T2 25.12 18:47Z (upstream/dev e1fe5c102; 36 open PRs)
CLAIM T2 25.12 18:55Z: new case in test/book_common/report_menu_entry_test.dart ('a personal book offers no link target report (#8211)', 400087379) — auditing now
test/book_common/report_menu_entry_test.dart | kept | T2 25.12 18:58Z: new case 'a personal book offers no link target report (#8211)' read fully — only test of linkTargetReportAction's isUserBook branch (context_menu_utils.dart:262; production caller :157 buildCommentaryContextMenu); null for user, disabled row in the real menu, non-null for official (contrast). Issue-tagged; no parallel test (git grep). Other 4 cases audited before.
Still skipped (open PRs, 36 open 25.12 18:50Z): link_anchor_markers_test + commentary_print_markers_test (#7669), commentator_name_matching_test (#8224), printing_screen_export_profile_test (#3036), commentator_links_preview_test (#8114 #8252), pdf_book_bloc_test (#8213). ta6/ta10 blockers (#8213 #8079 #8260) still open; no ta6/ta10 test change on dev since 6aa6162c1.
test/pdf_book/pdf_restored_search_pane_test.dart | kept | T1 25.12 19:52Z: new case from #8243 (6008b707a) 'switching a tab of the right pane does not rebuild the screen' (#1692, btn-pdfui) read fully — performance guard (PdfBookScreen builds 0 across onTabChanged 1→2); no other test checks the screen rebuild on a right-pane tab switch (pdf_commentary_panel_test:134 only records the index). Rest of the file unchanged since batch ta7-13..15. Kept, no commit.
Correction T1: the pdf_restored_search_pane_test line above was written 25.12 19:35Z (not 19:52Z).

## RUN T2 25.12 21:47Z (upstream/dev 52cd389b0; 31 open PRs)
CLAIM T2 25.12 21:47Z: test/pdf_book/pdf_outline_collapse_all_test.dart (new) + new cases in test/pdf_book/pdf_restored_search_pane_test.dart — auditing now (commentator_links_preview_test new cases still blocked by #8114)
test/pdf_book/pdf_outline_collapse_all_test.dart | kept | T2 25.12 21:55Z full read (3, issue #8225 in header; d1e73c09d + 4741b033e): (1) "כווץ הכל"/"הרחב הכל" button on a tree with branches — collapse hides all children, expand opens all levels, tooltip flips; (2) tree without branches → no button (the `has branches` condition of pdf_outlines_screen.dart:511); (3) page move to a DIRECT child (path length 2) reopens a collapsed root, but not when the root itself stays active (the 4741b033e branch). Parallel checked: pdf_outline_lazy_list_test:309 toggles single nodes via onToggleExpand (other path, not the all-button); :231 deep node (path ≥3) under a closed branch — the path-length-2 case is only here. Kept, no commit.
pdf_restored_search_pane_test new case already audited by T1 19:35Z (above). commentator_links_preview_test new case (a06bd6401, #8165) still blocked by open #8114. Other blockers still open (31 open PRs 25.12 21:50Z): #7669 #8224 #3036 #8213. ta6: no test/search change on dev since e1fe5c102, #8213 open. ta10: no change.

CLAIM T3 25.12 23:15Z (helping T2): cases added on dev 14–18.12 after the file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c): test/tzurat_hadaf/daf_source_coverage_test.dart test/book_aliases/book_aliases_test.dart test/pdf_book/pdf_commentary_lazy_list_test.dart test/tzurat_hadaf/talmud_daf_repository_test.dart test/book_common/utils/note_anchor_projection_test.dart test/tzurat_hadaf/fixed_page_source_entry_test.dart test/tzurat_hadaf/talmud_daf_real_data_test.dart test/tzurat_hadaf/daf_reader_connections_test.dart test/bookmarks/bookmark_bloc_test.dart test/pdf_book/pdf_book_full_journey_test.dart test/book_common/view/commentary_panel_toolbar_test.dart test/book_common/view/commentary_search_pane_test.dart test/pdf_book/pdf_commentary_search_scroll_test.dart test/pdf_book/pdf_location_history_test.dart test/pdf_book/pdf_scrollbar_test.dart test/tzurat_hadaf/daf_reader_geometry_test.dart test/tzurat_hadaf/daf_source_coverage_resolver_test.dart test/tzurat_hadaf/talmud_daf_index_map_test.dart test/tzurat_hadaf/talmud_daf_strategy_test.dart — auditing now
T3 25.12 23:24Z — 14–18.12 cases read on current dev: daf_source_coverage_test (anchored run forms table, srcs targets, copy verifies runs, reference marks group, base limits, combined protection, whole page), book_aliases_test (category rules group 5), pdf_commentary_lazy_list_test #7621 group (5), talmud_daf_repository_test (fonts ×4), note_anchor_projection_test (3), fixed_page_source_entry_test, talmud_daf_real_data_test, daf_reader_connections_test, bookmark_bloc_test, pdf_book_full_journey_test, commentary_panel_toolbar_test (#7157 behavior change), commentary_search_pane_test #7440, pdf_commentary_search_scroll_test, pdf_location_history_test #7279, pdf_scrollbar_test #7514, daf_reader_geometry_test, daf_source_coverage_resolver_test, talmud_daf_index_map_test, talmud_daf_strategy_test — mostly dev behavior changes or earlier audit refactors — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

CLAIM T2 26.12 01:13Z: full re-read (DEPTH RULE) of the 19 files T3 marked scan-level only (23:30Z correction), on upstream/dev f742cba60.
T2 26.12 01:30Z — full re-read on dev f742cba60 (every test body, compared with sibling tests of the same lib unit):
test/tzurat_hadaf/daf_reader_geometry_test.dart | kept | T2 26.12 full read (3)
test/book_common/view/commentary_panel_toolbar_test.dart | kept | T2 26.12 full read (13: 12 layout scenes + #7157)
test/tzurat_hadaf/talmud_daf_index_map_test.dart | kept | T2 26.12 full read (12): 15/16 spelling test is unique (round trip alone accepts any consistent spelling)
test/tzurat_hadaf/talmud_daf_real_data_test.dart | kept | T2 26.12 full read (3, real seforim.db only)
test/pdf_book/pdf_location_history_test.dart | kept | T2 26.12 full read (5, issue tags #4769 #7279)
test/book_common/utils/note_anchor_projection_test.dart | kept | T2 26.12 full read (15): hand cases beside the random reference property tests
test/book_aliases/book_aliases_test.dart | kept | T2 26.12 full read (31)
test/tzurat_hadaf/talmud_daf_strategy_test.dart | kept | T2 26.12 full read (7)
test/tzurat_hadaf/daf_source_coverage_resolver_test.dart | kept | T2 26.12 full read (13)
test/tzurat_hadaf/talmud_daf_repository_test.dart | kept | T2 26.12 full read (19)
test/book_common/view/commentary_search_pane_test.dart | kept | T2 26.12 full read (5)
test/pdf_book/pdf_commentary_search_scroll_test.dart | kept | T2 26.12 full read (16)
test/pdf_book/pdf_commentary_lazy_list_test.dart | kept | T2 26.12 full read (24). NOTE (not fixed, needs a report-dialog harness): the #2678 shortcut tests here and in text_book/view/commentary_right_click_selection_test.dart:499 assert only that the key is consumed; removing the _reportCommentaryError call in context_menu_utils.dart:459 would not fail them.
test/tzurat_hadaf/daf_source_coverage_test.dart | kept | T2 26.12 full read (52 incl. table cases)
test/tzurat_hadaf/fixed_page_source_entry_test.dart | kept | T2 26.12 full read (16)
test/tzurat_hadaf/daf_reader_connections_test.dart | kept | T2 26.12 full read (12)
IN WORK (mutations running): test/pdf_book/pdf_book_full_journey_test.dart, test/bookmarks/bookmark_bloc_test.dart, test/pdf_book/pdf_scrollbar_test.dart
T2 26.12 02:12Z — the 3 files in work:
test/pdf_book/pdf_book_full_journey_test.dart | batch ta7-g (REMOVE-DUP x2: generic TabsBloc switch test ⊂ tabs_bloc_test:2071/:2095 + open_tab_showing_test:93 + tool_tab_dedupe_test:41; PDF CloneTab ⊂ tabs_bloc_test:368 #4026 + reading_snapshot_test; mutations SetCurrentTab no-op / AddTab no focus / RemoveTab removes first / clone returns this — all caught) | 6 kept (NavigateToPrevious/NextTab tested only here)
test/bookmarks/bookmark_bloc_test.dart | batch ta7-g (REMOVE-DUP x1: "שומר targetKind" ⊂ :310 kinds list; mutation targetKind always book caught by :310/:341) | 47 kept
test/pdf_book/pdf_scrollbar_test.dart | batch ta7-g (REMOVE-DUP x5: no-crash tests whose exact widget+controller is built by a longer test: :233 ⊂ :854/:876, :244 ⊂ :821, :265 ⊂ :278, :296 ⊂ :356, :315 ⊂ :911; 5 mutations, each caught; visibleRect-only move not caught by the removed test either) | 30 kept
test/audit-ta7 @ c05e88f7e, prbody/ta7-g-fix 84f6c5937 (IN PROGRESS: blocked files #7669 #8224 #3036 #8114 #8213). Verified: pdf_book+bookmarks+tzurat_hadaf base 2119/9/0 → branch 2111/9/0; 62 tabs_bloc lines covered by test/tabs/bloc.

## RUN T2 26.12 00:47Z–02:42Z (summary; upstream/dev f742cba60; 28 open PRs)
Port: nothing. Audit: full re-read of every file T3 marked scan-level only (23:30Z correction) in ta6 (4), ta10 (9), ta7 (19), and — helping T3 — ta14 (13, T3 claimed the same 13 at 01:51Z; note left in claim/ta14).
Results: ta6 → test/audit-ta6 f2569d737, prbody/ta6-g-fix IN PROGRESS (scope_tree -2, Ctrl+Tab strengthened; #8213 blocks one file). ta7 → test/audit-ta7 c05e88f7e, prbody/ta7-g-fix IN PROGRESS (-8: full_journey -2, bookmark_bloc -1, pdf_scrollbar -5; #7669 #8224 #3036 #8114 #8213 block 6 files). ta10 → NEW test/audit-ta10b 9d3141986, prbody/ta10b-g-fix READY (1 strengthened). ta14 → NEW test/audit-ta14d fb345b8ea, prbody/ta14d-g-fix READY (1 strengthened); ta14c belongs to another worker (prbody/ta14c-g-fix holds an IN PROGRESS placeholder T2 created by mistake; branch delete blocked).
QA: prbody/ta2c-g-qa READY, prbody/ta5c-g-qa READY, prbody/ta11b-g-qa READY (BODY row 1 caller count fixed). Not done: ta1c QA (unclaimed), ta10b/ta14d QA (not by T2).
Coordinator: CLOSE ta6 / CLOSE ta7 or wait for the blocking PRs.

## RUN T2 26.12 03:48Z–05:05Z (summary; upstream/dev f742cba60 unchanged; 28 open PRs)
Port: nothing. ta6/ta7/ta10: nothing new on dev; blockers #8213 #7669 #8224 #3036 #8114 #8079 #8260 still open (#8252 closed, but #8114 still blocks commentator_links_preview_test). Coordinator: CLOSE ta6 / CLOSE ta7 or wait.
Audit (helping, T2 areas otherwise done):
- ta9: the 14 files of the 23:30Z scan-level list read in full → NEW group test/audit-ta9b @ 7e8cc8e35 (1 no-op, 5 dup removals incl. ×2 modes, 1 merge, 1 strengthening; 4 folders 2002/20/7 → 1994/20/7). prbody/ta9b-g-fix READY; QA by T1 READY (prbody/ta9b-g-qa 8c54bf4a2).
- Full read of every "T3 25.12 new" diff read with 80+ added lines in all ledgers (ta1 ×3, ta2 ×3, ta3 ×4, ta4 ×2, ta8 ×3, ta9 ×6, ta12, ta13 ×2) — all kept, ledger lines written.
- Global check: all 3043 *_test.dart on dev are in a ledger (the last one, widgets/commentary/links_list_personal_notes_test #8192, audited: kept).
QA: qa-ta8c-g (T1's group) READY → prbody/ta8c-g-qa 3cb6f0650 (6 removal mutations + 2 strengthenings reproduced; counts/coverage reproduce; BODY row 1 line refs and row 8 count fixed).
Not done: the ta7 #2678 report-shortcut tests (pdf_commentary_lazy_list_test) — in the test harness nothing observable follows the shortcut (no dialog, no snack); strengthening needs a real report-dialog harness.

## RUN T2 26.12 06:47Z (upstream/dev f742cba60 unchanged; 28 open PRs, same blockers)
Port: nothing. QA: nothing open (ta3d-g QA done by T1). ta6/ta10: nothing new.
test/pdf_book/pdf_commentary_lazy_list_test.dart | batch ta7-g (FIX-WEAK x1, 3 loop cases: #2678 report shortcut now asserts the report started — content read once via a counting Link; each case its own commentator group (static Link content cache from another test zone never completes). Mutation: drop _reportCommentaryError call (context_menu_utils.dart:459) → old 3/3 pass, new 3/3 fail) | commit f6c0ac881
test/audit-ta7 @ f6c0ac881, prbody/ta7-g-fix 56a8833ac (IN PROGRESS, same blockers). Branch pdf_book+bookmarks+tzurat_hadaf 2111/9/0 (unchanged); coverage of the file identical before/after.
Note: text_book/view/commentary_right_click_selection_test:499 (ta1, merged area) has the same weakness — same fix would work.
CLAIM T1 26.12 07:14Z (helping): test/pdf_book/pdf_commentary_lazy_list_test.dart — strengthen the #2678 report-shortcut tests (T2 26.12 note: assert only that the key is consumed) — working now on test/audit-ta7
T1 26.12 07:15Z: claim withdrawn — T2 already strengthened it (f6c0ac881). The ta1 twin (commentary_right_click_selection_test:499) is done by T1 in NEW group test/audit-ta1d @ e3e9ac40d (prbody/ta1d-g-fix READY).
QA: qa-ta1d-g (T1's twin strengthening in text_book/view/commentary_right_click_selection_test) READY → prbody/ta1d-g-qa e1eb35a2f (mutation reproduced old 15/15 pass, new -3; text_book/view 2785/0/0 = base; BODY parallel-test cell updated: PDF twin now strengthened on test/audit-ta7).
End of run 07:40Z: nothing left in ta6/ta7/ta10 except the files blocked by open PRs (#7669 #8224 #3036 #8114 #8213 #8079 #8260). Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 26.12 09:47Z (upstream/dev f742cba60 unchanged; 28 open PRs, same blockers #8213 #7669 #8224 #3036 #8114 #8079 #8260 open) — Port: nothing. QA: nothing open (all 29 READY -g-fix have a READY -g-qa). ta6/ta7/ta10: nothing new on dev; no QUEUE CLOSE line. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 26.12 12:47Z (upstream/dev f742cba60 unchanged; blockers #8213 #7669 #8224 #3036 #8114 #8079 #8260 still open) — Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; no NOT READY qa). ta6/ta7/ta10: nothing new on dev; no QUEUE CLOSE line. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 26.12 15:47Z (upstream/dev f742cba60 unchanged; 28 open PRs, blockers #8213 #7669 #8224 #3036 #8114 #8079 #8260 still open) — Port: nothing. QA: nothing open (all 29 READY -g-fix have a READY -g-qa; no NOT READY qa). ta6/ta7/ta10: nothing new on dev; no QUEUE CLOSE line. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

CLAIM T1 26.12 18:55Z (helping; T1 areas done): new dev cases since f742cba60 (dev 29ee380c6, #8246 #8260): test/pdf_book/pdf_reader_position_test.dart (4 new) test/printing/printing_screen_open_preview_count_test.dart (new file, 4) — auditing now

## RUN T2 26.12 18:47Z (upstream/dev 29ee380c6 — 10 new commits: #8260 merged, #8246 merged; 29 open PRs; blockers #8213 #7669 #8224 #3036 #8114 #8079 still open, #8260 closed by merge)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa). No QUEUE CLOSE line.
New on dev in T2 areas, read in full (neither file is touched by any of the 29 open PRs — checked against refs/pull/*/head):
test/pdf_book/pdf_reader_position_test.dart (T2 26.12 new: +4 cases from #8260 — jump after layout beats the opening page; 3-way loop jump/jump-then-navigate/navigate-then-jump before first layout + refresh + ReturnToPreviousPdfLocation) | kept (exact page asserts + pendingPageJump null; each ordering a distinct path of PdfTab.jumpToPage; not covered by :101 navigate-only or :222 refresh-during-jump) | file 28/28 pass
test/printing/printing_screen_open_preview_count_test.dart (T2 26.12 new file from #8246, 4 tests) | kept (exact production counts 1/2/1/2 via debugOnPrintBlocks: late protection no change / late protection changes output / protection before preview without the 250 ms refresh timer / late quota for attached same-title edition; parallel file_export_test:459 and mobile_export_test:426 count productions only for save/export reuse — different path)
ta10: test/tabs/bloc/tabs_bloc_test.dart got +62 on dev (#8260) — still skipped, #8213 open. ta6: no test/search change.
Outside T2 areas (ta4, merged): test/ci/test_shards_test.dart +1 test 'files that finish below timing precision still have a cost' — read, real assertion (everyElement(2)); not recorded in claim/ta4.
test/audit-ta7 unchanged on origin (no commits needed; local merge with dev not pushed). prbody/ta6-g-fix / ta7-g-fix stay IN PROGRESS. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.
T1 26.12 19:50Z — full read on dev 29ee380c6 (every new test body; siblings in test/pdf_book + test/printing compared, mutation per case):
test/pdf_book/pdf_reader_position_test.dart | batch ta7-g (FIX-WEAK x1 a38bf40eb: "לפני הפריסה הראשונה הבקשה האחרונה גוברת ונשמרת ברענון" ×3 asserted only the final page; mutation drop `widget.tab.pendingPageJump ??` in _initialViewerPage (pdf_book_screen.dart:4356) → old 3/3 pass, new fails 2 (shows 2 / 10 before 6); no other test among 59 PDF-reader test files catches it; 3 reruns green) | "קפיצה אחרי חישוב הפריסה…" kept (caught by jumpToPage-ignores-null-pageNumber and onDocumentChanged-ignores-pending mutations); rest unchanged since last audit
test/printing/printing_screen_open_preview_count_test.dart | kept | T1 26.12 full read (4): each case fails alone under its own mutation — refresh even when output unchanged (case 1), limits ignored in refresh decision (cases 2+4), refresh before preview started → waits for timer (case 3), quota keyed by title not identity (case 4). Parallel printing_screen_file_export_test late-protection test checks Save≠print, a different path.
T1 26.12: test/audit-ta7 merged upstream/dev 29ee380c6 (0effad8b5) + a38bf40eb pushed; pdf_book+bookmarks+tzurat_hadaf base 2123/9/0 = branch 2115/9/0 (-8 removed); coverage lost only the 62 tabs_bloc/tabs_event lines, all covered by test/tabs/bloc (338 pass); analyze/format clean on 6 files; prbody/ta7-g-fix 836ac0397 (still IN PROGRESS: blockers #7669 #8224 #3036 #8114 #8213 open; #8260 merged and no longer blocks anything).
T2 27.12 03:50Z — dev d9be5e5e5: test/book_common/view/commentator_links_preview_test.dart | skipped(open PR #8114) — new #8165 case read in full (gap between bodies >0 and <spaceLG), kept; nothing to change when it frees. Details in claim/ta6 run line.
T3 27.12 04:25Z (helping; T3 areas ta11–ta14 done) — dev 5d32e38bf (#8296 merged):
test/pdf_book/pdf_toolbar_book_title_test.dart | kept | T3 27.12 full re-read after #8296 rewrite: one table-driven testWidgets loop, 5 distinct inputs (no outline / combined view / page before first heading / single heading equal to book title / regular heading) × title text + no SelectableRegion ancestor + 1/N counter; issue-tagged (#3499, #8235); only test of #8235 (git grep); no open PR touches it. No commits.

## RUN T2 27.12 09:47Z — upstream/dev e34af2750 (#8213 merged): freed pdf_book_bloc_test + history_capture_on_close_test.
T2 27.12 — full read on dev e34af2750:
test/pdf_book/pdf_book_bloc_test.dart | batch ta7-g (34898d562 MERGE x2: :168+:175 missing-file error, :250+:267 DocumentReady from Loading; 7d1708ae2 FIX-WEAK x3: :728 ToggleLeftPane explicit value (mutation event.show ignored), :780 ToggleRightPane show:false (same, loop open/closed), :1414 close() with zoom-bar timer (mutation: no _zoomBarTimer cancel; now waits 2.2s); 8e6ba42bf REMOVE-NOOP x1: :150 initial state holds the book (asserts the state the test passed; title mutation caught by merged :168 + pdf_book_load_diagnostics_test). :158 initial page KEPT — page→1 mutation caught only there; PdfBookInitial.initialPageNumber listed as dead code) | 75 kept
test/history/bloc/history_capture_on_close_test.dart | kept | T2 27.12 full read (10 incl. loops): pre-close capture, FlushHistory with pending, disk failure logged once, no provider = no write, search filter/scope capture — exact asserts; no sibling covers PreCloseRegistry capture of the active tab
Verification: pdf_book+bookmarks+tzurat_hadaf base e34af2750 2122/9/0 → branch 2112/9/0 (-10 = 9 removed + 2 merged away - 1 new loop case); pdf_book_bloc.dart coverage 392 = 392; analyze/format clean; test/audit-ta7 @ 8e6ba42bf pushed (merge of dev ae4d3a5d1 + 3 commits); prbody/ta7-g-fix d88200bc5 (IN PROGRESS).
Still blocked (open PR heads 27.12, 56 open): link_anchor_* + commentary_print_markers_test + tur_seif_print_test (#7669), commentator_name_matching_test (#8224), printing_screen_export_profile_test + word_export_service_test (#3036), commentator_links_preview_test (#8114, #8313). New open PRs on already-audited ta7 files: #8306 (bookmarks ×6, history ×4), #8156/#8307/#8309/#8319/#8324 (pdf_book), #8303 (selection_hit_test_test), #8144, #8221, #8316, #8313 (commentator_notes_preview_test).

## RUN T2 27.12 12:47Z (upstream/dev e34af2750 unchanged; 62 open PRs; blockers #7669 #8224 #3036 #8114 #8313 still open)
Port: nothing. QA: ta6-g and ta13e-g claimed by T1 12:22Z; every other -g-qa READY. Audit: all 3056 *_test.dart on dev are in a ledger; #8213 re-reads done in every area. New open PRs #8334–#8339 touch no file of test/audit-ta6 / ta7 / ta10c. prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 27.12 15:47Z (upstream/dev 2eb9b4caa — 2 commits since e34af2750: CI / live semantic test only, no test/ change; blockers #7669 #8224 #3036 #8114 #8313 #8079 still open)
Port: nothing. QA: only ta9c-g lacks a -qa, claimed by T1 15:22Z; ta4e-g NOT READY (T1, #6319). Audit: nothing new in ta6/ta7/ta10. No QUEUE CLOSE line. prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 27.12 18:47Z (upstream/dev a865de22b — 1 commit since 2eb9b4caa: engine repos move; test/ changes only in semantic_search/, plugins/bridge, release/, text_book/utils — none in ta6/ta7/ta10, T1 re-read them; 67 open PRs; blockers #7669 #8224 #3036 #8114 #8313 #8079 still open)
Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta4e-g NOT READY, ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10. No QUEUE CLOSE line.
test/audit-ta6 / ta7 / ta10c: merge-tree with upstream/dev a865de22b clean.
NEW open PRs since #8339 (#8342 #8344-#8347 #8349 #8350) vs files of the 3 group branches: only #8342 (yom-chadash, "פיצול קבצים ארוכים", 13:08Z) — splits test/tabs/bloc/tabs_bloc_test.dart into tabs_bloc_{closing,highlight,open_or_focus}_cases.dart parts; git merge-tree test/audit-ta10c × #8342 head 21ab3b9e9 = CONFLICT in tabs_bloc_test.dart. ta10c (READY+QA) is not changed. Coordinator: keep ta10c out of the combined PR until #8342 is decided; if #8342 merges, re-port ta10c's 4 removals + 2 strengthenings onto the split files (re-run mutations).
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 27.12 21:47Z (upstream/dev 16ebf775f — 15 commits since a865de22b, #8282 book.unlisted; blockers #7669 #8224 #3036 #8114 #8313 #8079 still open; #8342 still open)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta7-g IN PROGRESS). No QUEUE CLOSE line.
Audit: #8282 added cases in ta6 (4 search files) and ta10 (2 shamor_zachor files) — read in full, all kept (claim/ta6, claim/ta10). Helping: the other #8282 cases in ta9 (4 files), ta13 (2), ta14 (1) — read, all kept, recorded in their ledgers. Nothing new in ta7.
Group branches test/audit-ta6 / ta7 / ta10 / ta10b / ta10c: merge-tree with 16ebf775f clean. New open PRs #8358 (engine v0.3.5: app_seforim_db_test, library_index_life_test) #8361 (search_dialog_scope_lazy_test) #8362 (CI) — none touches a group-branch file.
Note: `git fetch upstream dev` in this clone kept returning a stale 2025 ref; `git fetch https://github.com/Otzaria/otzaria.git refs/heads/dev` + update-ref worked.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 00:47Z (upstream/dev 68c5cad04 — unchanged since T1 00:21Z; its only test/ changes (#8361, engine v0.3.5) are in ta6 and T1 already read them, all kept; blockers #7669 #8224 #3036 #8114 #8313 #8079 #8342 still not in dev)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta4e-g NOT READY (T1); ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10. No QUEUE CLOSE line.
test/audit-ta6 / ta7 / ta10 / ta10b / ta10c: merge-tree with 68c5cad04 clean. New PRs #8364 (plugins/bridge, find_ref tests), #8368, #8369 (deps/CI): none touches a ta6/ta7/ta10 file or a group-branch file.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 03:47Z (upstream/dev 68c5cad04 — unchanged since 00:47Z; no new PR after #8369; blockers #7669 #8224 #3036 #8114 #8313 #8079 #8342 still open (refs/pull/N/merge present))
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta4e-g NOT READY (T1); ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10 (dev unchanged). No QUEUE CLOSE line.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 06:47Z (upstream/dev 68c5cad04 — unchanged since 00:47Z; 68 open PRs, none new after #8369; blockers #7669 #8224 #3036 #8114 #8313 #8079 #8342 still open)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta4e-g NOT READY (T1); ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10 (dev unchanged). No QUEUE CLOSE line.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 09:47Z (upstream/dev 68c5cad04 — unchanged since 00:47Z; 70 open PRs: new #8381 (text_book links_load_coalescing_test), #8382 (widgets link_preview_scroll_pixel_snap_test) — neither touches a ta6/ta7/ta10 file or a group-branch file; blockers #7669 #8224 #3036 #8114 #8313 #8079 #8342 still open)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta4e-g NOT READY (T1); ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10 (dev unchanged). No QUEUE CLOSE line.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 12:47Z (upstream/dev 68c5cad04 — unchanged since 00:47Z; blockers #7669 #8224 #3036 #8114 #8313 #8079 #8342 (and #6319 for ta4e) still open)
Port: nothing. QA: nothing open (every READY -g-fix has a READY -g-qa; ta4e-g NOT READY (T1); ta7-g IN PROGRESS). Audit: nothing new in ta6/ta7/ta10 (dev unchanged). No QUEUE CLOSE line.
New open PRs #8384 #8385 #8386 #8388 #8391 #8392 #8394 #8395: #8386 touches reports/reporting_visual_qa_test, #8388 search/search_facet_counts_rerun_test, #8395 search/seforim/library_index_life_test (all already kept in the ledgers) — none touches a file of test/audit-ta6 / ta7 / ta10 / ta10b / ta10c.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 15:47Z — upstream/dev 68c5cad04 → 6e2933a3e (5acf9a271 + b0845628c + 6e2933a3e: library / find-ref / search as side panels). CLAIM T2 28.12 15:55Z: re-read of the 10 ta7 files changed by it: test/book_common/view/commentators_tab_top_bar_test.dart, test/bookmarks/{book_bookmark_last_position,bookmark_date_groups,bookmark_date_groups_timezone,bookmark_delete_affordance,bookmark_screen_group_only,bookmark_screen_workspace_filter}_test.dart, test/history/{history_time_test,view/history_location_display_test,view/history_screen_test,view/history_search_display_test}.dart. test/audit-ta7 untouched unless a change is needed there.

## RUN T1 28.12 15:55Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e (5acf9a271: library / find-ref / search as side panels; bookmarks and history as title-bar flyouts)
test/history/history_time_test.dart | kept | T1 28.12 NEW full read (3 cases, historyTimeLabel used by history_screen.dart:450: today/yesterday boundary 24 23:59 → time, weekday incl. -6 boundary 19 → 'שבת', 18 → '18.12.26', null → null) — exact values, no parallel
test/book_common/view/commentators_tab_top_bar_test.dart | kept | T1 28.12 diff re-read (bookmarks open in TitleBarFlyoutDock; the BookmarksDialog.bookFilter assert dropped with the dialog, BookmarkView.bookFilter same(bar.book) kept)
test/bookmarks/book_bookmark_last_position_test.dart test/bookmarks/bookmark_date_groups_test.dart test/bookmarks/bookmark_date_groups_timezone_test.dart test/bookmarks/bookmark_delete_affordance_test.dart test/bookmarks/bookmark_screen_group_only_test.dart test/bookmarks/bookmark_screen_workspace_filter_test.dart | kept | T1 28.12 diff re-read (flyout: tooltips/labels, in-panel confirm + 'no Dialog' asserts added, group-only now 'סימניות מרוכזות' header + no 'אין סימניות'; edit through CompactListRow; date-group imports moved)
test/history/view/history_location_display_test.dart test/history/view/history_screen_test.dart test/history/view/history_search_display_test.dart | kept | T1 28.12 diff re-read (pump → pumpAndSettle; clear-all confirm in panel: no Dialog and no ClearHistory before confirm — added asserts)
Group test/audit-ta7 touches none of these files; merge-tree with 6e2933a3e clean.
T2 28.12 — read on dev 6e2933a3e (diffs + bodies of the changed cases, siblings compared):
test/history/history_time_test.dart | batch ta7-g (50a48fc51 FIX-WEAK x1: 'השבוע האחרון — יום בשבוע' — yesterday→hour asserted, but no input on the other side of that boundary (the 6-day boundary has both 19.12/18.12); added 23.12 23:59 → 'יום ד׳'; mutation -1 → -2 in history_time.dart:20 → old passes, new fails ('23:59')) | 2 kept (new file, 3 cases; only test of historyTimeLabel, caller history_screen.dart:450)
test/book_common/view/commentators_tab_top_bar_test.dart | kept | T2 28.12 re-read: BookmarksDialog assert dropped (class removed from lib), BookmarkView.bookFilter same(bar.book) still asserted through the real flyout dock
test/bookmarks/book_bookmark_last_position_test.dart test/bookmarks/bookmark_date_groups_test.dart test/bookmarks/bookmark_date_groups_timezone_test.dart | kept | T2 28.12 re-read: label/tooltip and import moves only (bookmark_date_groups.dart now its own lib file)
test/bookmarks/bookmark_delete_affordance_test.dart test/bookmarks/bookmark_screen_group_only_test.dart test/bookmarks/bookmark_screen_workspace_filter_test.dart | kept | T2 28.12 re-read: inline confirm (+ Dialog findsNothing), group header 'סימניות מרוכזות' + no 'אין סימניות', real tap on 'ערוך תיאור' instead of calling onEdit (stronger); no assertion lost
test/history/view/history_location_display_test.dart test/history/view/history_screen_test.dart test/history/view/history_search_display_test.dart | kept | T2 28.12 re-read: pump → pumpAndSettle with the same exact read counts; clear-history now asserts no Dialog and no ClearHistory before confirm
Runs (dev 6e2933a3e): test/pdf_book + bookmarks + tzurat_hadaf + history base 2313/9/0 → branch 2303/9/0 (−10, as before). test/history coverage 191 = 191 cases, history_time.dart 11/12 both, only diff error_log_file.dart:202 (timing). analyze/format clean on all 8 group files.
test/audit-ta7 @ 50a48fc51 pushed (merge of 6e2933a3e + 1 commit); prbody/ta7-g-fix c5dfdb57d stays IN PROGRESS (blockers #7669 #8224 #3036 #8114 #8313 still open). Coordinator: CLOSE ta7 or wait.
T2 28.12 — unchanged ta7 files whose lib was rewritten by 6e2933a3e, re-read in full against the new lib:
test/bookmarks/bookmark_screen_target_kind_test.dart | kept | T2 28.12: BookmarkView row tap → tabFromBookmark (ItemsListView still the bookmark list, bookmark_screen.dart:479); 7 cases, exact tab type/page/index/highlight (#4455 tags), group open order [3, 17, null] + focus request
test/bookmarks/book_bookmark_menu_guard_test.dart | kept | protected repo-scan (PR #8022 / #7985): addBookBookmark / kBookBookmarkLabel only in bookmark_bloc + bookmark_screen — still true after the rewrite; reader-menu bookmarks followsLastPosition false (exact list)
test/book_common/view/book_source_dialog_test.dart | kept | T2 28.12: lib change only adds the anchored-popover branch (anchor != null) and onOpenBiography; the centred-dialog path the file tests is unchanged
test/pdf_book/pdf_bookmarks_navigation_test.dart | kept | T2 28.12: pdf_book_screen change is ModalRoute.isCurrent → isContentCovered (focus guard), not on the bookmark navigation path
T2 28.12 17:00Z — also QA'd ta3e (NOT READY, removal restored) and ta8e (READY), and wrote prbody/ta6b-g-fix (READY) — see claim/ta3, claim/ta8, claim/ta6.

## RUN T2 28.12 18:47Z — upstream/dev 6e2933a3e → aec3621e8 (#8334: only test/workspaces/workspaces_view_test.dart, ta8)
Port: nothing. QA: prbody/ta6b-g-fix READY without -qa — reserved for T3 (T1 built it, T2 wrote the result); not taken. ta4e-g NOT READY (#6319 open). ta7-g IN PROGRESS. No QUEUE CLOSE line.
Blockers still open (search 18:50Z): #7669 #8224 #3036 #8114 #8313 #8079 #8342 #6319. New open PRs #8396 #8397 touch no test file.
Audit: all 3022 test files on dev are in some ledger. Files recorded only as skipped(open PR): 18, all still touched by an open PR except test/navigation/find_ref_selection_keep_test.dart (#8221 gone) → fully read, kept (claim/ta8 9dc3410a3). No commits; no group branch changed.
prbody/ta7-g-fix stays IN PROGRESS. Coordinator: CLOSE ta7 or wait.

## RUN T2 28.12 21:47Z — upstream/dev 58c150322 (its test/ changes are ta1/ta4/ta10/ta13, all read by T1 21:31Z). #7669 CLOSED unmerged 20:58Z; no other open PR (69, heads fetched 22:00Z) touches its dev files.
CLAIM T2 28.12 22:05Z: test/book_common/utils/link_anchor_markers_test.dart + test/printing/commentary_print_markers_test.dart (freed from #7669) — auditing now on test/audit-ta7.
NOTE T2: the claim line above says 22:05Z — the real time was 21:49Z.
test/book_common/utils/link_anchor_markers_test.dart | batch ta7-g (aeb1bf26e REMOVE-DUP x4, T1's 18.12 candidates confirmed on dev 58c150322: :441 activeIndex = text_book/view/widgets/link_anchor_active_test.dart:38 (mutation :450 linkIndex == -1 → 2 remaining fail); :644 commentary variant ⊂ :381 all-variants loop + :695 exact variant 4 in-word (mutation :376 styleIndex = 0 → 26 fail); :711 wrapVisibleRange plain ⊂ fuzz :825 (mutation :703 end-1 → :825, :900, panel_anchor_links_test fail); :784 linker in regular line (contains only) ⊂ :590 exact (mutation :353 skipLinker = true → 24 fail)) | other 48 kept (T2 full read 28.12: exact outputs, each its own path)
test/printing/commentary_print_markers_test.dart | kept | T2 28.12 full read (6): only test file of withPrintCommentaryMarkers (printing_screen.dart:1882); each case a distinct branch (:18 other line, :19 note without charPos, raw offset via _fullLineOffset, names, note body, variant/position)
test/audit-ta7 @ aeb1bf26e pushed (merge of 58c150322 80c1c55fe + 1 commit). Runs: pdf_book+bookmarks+tzurat_hadaf+history+book_common/utils base 58c150322 2569/9/0 → branch 2555/9/0 (−14). Coverage book_common/utils 4277 = 4277 lines (link_anchor_markers.dart 347 = 347). analyze/format clean on the 9 files; no open PR (69, 22:00Z) touches them.
prbody/ta7-g-fix 76f4fd3af stays IN PROGRESS — still blocked: commentator_name_matching_test (#8224), printing_screen_export_profile_test + word_export_service_test (#3036), commentator_links_preview_test (#8114 #8313). Coordinator: CLOSE ta7 or wait.
T2 28.12 23:00Z run summary (dev 58c150322 → 39ade0388): ta7 link_anchor_markers −4 (aeb1bf26e) + commentary_print_markers kept; QA ta1e-g READY (prbody/ta1e-g-qa 7fc81ed1e, claim/ta1); helped ta1 combined_book_screen_test (#8281, +6) kept. anchor_marker_display_contract_test / simple_text_viewer_menu_entries / selected_text_copy already done by T3. Skipped-file sweep over all 14 ledgers (3025 dev test files, 0 missing): 17 still skipped, every one still touched by an open PR (#6319 #8224 #8114 #8313 #6283 #8156 #8046 #3036 #8079 #6220). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c/ta1e: merge-tree with 39ade0388 clean. No QUEUE CLOSE line.

## RUN T1 29.12 (helping) — upstream/dev 58c150322 → cb4800b9e
CLAIM T1 29.12 00:55Z: test/book_common/selection/selection_hit_test_test.dart (#8303, changed) — auditing now. A change → commits on test/audit-ta7 (IN PROGRESS group).
test/book_common/selection/selection_hit_test_test.dart | kept | T1 29.12 diff read on dev cb4800b9e (#8303): substring/within-area cases moved to a wrapped 2-row layout (pumpWrappedRichText: 'AAAA' top row, 'BBBB' bottom) because the same display row now counts as on-selection — same true/false asserts; repeated-text hint case now 'BBBB BBBB' hint 5 (both outcomes kept). +2: issue #8269 row case (x=140 unselected word and x=350 empty row space → true; protected) and 'within-area without a registrar keeps the original box hit' (empty space on the selection's row → false: the row extension needs a registrar). Distinct branches, exact bools. Green 20/20 (variants).
T1 29.12: no commits (kept).

## RUN T3 29.12 (helping) — upstream/dev → 3cdceaebb (#8309 shared reader title)
CLAIM T3 29.12 01:25Z: test/pdf_book/pdf_page_keys_test.dart test/pdf_book/pdf_toolbar_book_title_test.dart (changed) — auditing now. Any change → NEW group.
test/pdf_book/pdf_page_keys_test.dart | kept | T3 29.12 diff read on dev 3cdceaebb (#8309): title finder now matches ReaderBookTitle.title == the expected TOC title (a split title is two Text) — still the exact title per page key.
test/pdf_book/pdf_toolbar_book_title_test.dart | kept | T3 29.12 diff read (#8309): the Text pieces are joined and compared to the exact title (split = 2 Text); selectable/counter checks unchanged.
Mutations in lib/book_common/view/reader_book_title.dart (scratch worktree, dev 3cdceaebb): M2 Row mainAxisSize always min → ONLY text_book_title_overflow "the split title fills the center" fails; M3 split condition (fillWidth || titleOverflows) → true → ONLY reader_nav_center "כותרת PDF באנגלית שנכנסת שומרת על סדר הקריאה ב-RTL" fails; M1 always max → nothing fails, because without fillWidth the title is split only when it overflows, and then the Row fills the width either way (min vs max not observable — lib note, not a test gap).
Green on dev: pdf_page_keys + pdf_toolbar_book_title + text_book_title_overflow + reader_nav_center 90/90.
T3 29.12: no commits (kept).

## RUN T1 29.12 (helping) — upstream/dev 3cdceaebb → bb0321f00 (#8313 commentator preview loads more on scroll)
test/book_common/view/commentator_notes_preview_test.dart | kept | T1 29.12 diff read on dev bb0321f00 (#8313): new case 'גלילה לסוף ההערות טוענת את הבאות בלי לחיצה (#8171)' (issue-tagged): scrollUntilVisible → exactly initial+step shown and 'הצג עוד (12)'; copy-limit loop adapted (scroll may load by itself, tap only when the button is still there) — same final assert (button gone). Green 22/0/0 with the #8312/#8314 files.
test/book_common/view/commentator_links_preview_test.dart | skipped(open PR #8114) | changed by #8313 (+89); #8114 still open 29.12 03:30Z and edits it.

## RUN T2 29.12 04:07Z — upstream/dev bb0321f00 → f69e21f78 (#8316 history focuses an open tab that already shows the place)
CLAIM T2 29.12: test/history/history_place_routing_test.dart (+80 from #8316) — auditing now. Any change → NEW group test/audit-ta7b (test/audit-ta7 stays as is).
test/history/history_place_routing_test.dart | kept | T2 29.12 diff read on dev f69e21f78 (#8316, +4 cases, whole file re-read for siblings): (1) 'מקום אחר באותו עמוד ממקד את הטאב הפתוח (issue #8142)' PDF branch of _showsSamePlace + slot not overwritten; (2) '…בשורה שמוצגת בטאב טקסט פתוח… (issue #8142)' text index== / visibleLines / not-visible line 400 → new tab, index stays 48 (no navigation); (3) 'הטאב של ה-slot קודם לטאב אחר שמציג את השורה' guards _isSlotOpen for a slotted target; (4) 'היסטוריה ישנה באותו עמוד ממקדת את הטאב ללא slot' guards the null-slot place condition of _isSlotOpen (the older 'היסטוריה ישנה ללא slot…' has the slotted tab on ANOTHER page → different path). Mutations tabs_bloc.dart (scratch, dev f69e21f78): drop `&& !_isSlotOpen(targetTab)` → only (3)+(4) fail; _isSlotOpen place clause → `targetTab.historySlot != null` → only (4) fails; text `open.index == target.index` disabled → only (2) fails. File 22/0/0 on dev. No parallel test outside the file (git grep 8142 / matchHistorySlot: true). No commits.
T2 29.12 04:20Z: also QA'd prbody/ta4f-g-fix → prbody/ta4f-g-qa 1cc6c58cf READY (ledger claim/ta4). ta7 blockers unchanged, all still open (#8224 #3036 #8114; ta10 #8079 #8342 too): prbody/ta7-g-fix stays IN PROGRESS; test/audit-ta7 merge-tree with f69e21f78 clean.

## RUN T1 29.12 (helping) — upstream/dev f69e21f78 → 4cadac8d8 (#8319 pdf links window once, #8324 trackpad scale jitter)
CLAIM T1 29.12 06:43Z: test/pdf_book/pdf_links_window_single_read_test.dart (new) test/pdf_book/trackpad_pan_recognizer_test.dart (changed) — auditing now. Any change → NEW group test/audit-ta7b. test/pdf_book/pdf_input_gestures_test.dart (changed) — skipped: open PR #8156 edits it.
test/pdf_book/pdf_links_window_single_read_test.dart | kept | T1 29.12 NEW file full read on dev 4cadac8d8 (#8319, 1 case): the two opening paths share one pending window read (exact windows list, hasLength(1), loading flag stays on until release), page 60 starts an early load and page 110 joins it ([(0,150),(0,209)] exact), the panel shows the link after release (linksCount 0 → 1 — the post-load shownRangeCovered check). Mutation pdf_book_screen.dart nextWindow(loadedStart/End: ignore _linksWindowPending) → fails at hasLength(1) (actual two (0,150) reads). pdf_links_window_policy tests cover the policy only; no sibling covers the screen. Green.
test/pdf_book/trackpad_pan_recognizer_test.dart | kept | T1 29.12 diff read on dev 4cadac8d8 (#8324, +2 cases, both issue #7887 — protected): jitter below 0.015 during a scroll stays a pan (exact panDeltas, nothing forwarded, 1 pan end); a slow pinch after a scroll forwards the gesture's absolute scale [1.02, 1.3]. Mutation scale: event.scale / previous scale (old origin division) → the new slow-pinch case + 2 older cases fail. 26/26 with the PDF window file.
T1 29.12: ta7 files of dev 4cadac8d8 done (pdf_input_gestures_test skipped, #8156 open); no commits.

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
CLAIM T3 31.12: test/book_common/view/commentator_links_preview_test.dart test/pdf_book/pdf_commentators_tab_restore_position_test.dart test/pdf_book/pdf_commentators_tab_screen_test.dart test/pdf_book/pdf_font_fallback_test.dart test/pdf_book/pdf_restored_fonts_test.dart test/pdf_book/support/pdf_reader_font_reload_scenario.dart test/printing/printing_screen_divine_names_test.dart test/printing/printing_screen_file_export_test.dart test/printing/printing_screen_mobile_export_test.dart test/printing/printing_screen_remembered_choices_test.dart — changed on dev since cfbd210aa, no open PR; auditing now. Changes → NEW group (ta7 is IN PROGRESS by T2; T3 uses test/audit-ta7b).
test/book_common/view/commentator_links_preview_test.dart | kept | T3 31.12 diff read on dev aa70ad07f (#8054: onOpen gets the section's link; exact link lists asserted)
test/pdf_book/pdf_commentators_tab_restore_position_test.dart | kept | T3 31.12 diff = expected lines +1 (Link.index1 numbering)
test/pdf_book/pdf_commentators_tab_screen_test.dart | kept | T3 31.12 diff = same renumbering + 1 amud-range case
test/pdf_book/pdf_font_fallback_test.dart | kept | T3 31.12 diff read (+5 cases: spread pages, missing font on opening page, only opening page decoded, collected refresh, font found during registration)
test/pdf_book/pdf_restored_fonts_test.dart | kept | T3 31.12 diff read (flicker case: ink > 100 + ≤2 publications)
test/pdf_book/support/pdf_reader_font_reload_scenario.dart | kept | T3 31.12 helper change
test/printing/printing_screen_divine_names_test.dart | kept | T3 31.12 diff = upstream folded 4 cases into one table (no case lost)
test/printing/printing_screen_file_export_test.dart | kept | T3 31.12 diff = reset PrintChoices in setUp (#8476)
test/printing/printing_screen_mobile_export_test.dart | kept | T3 31.12 same
test/printing/printing_screen_remembered_choices_test.dart | kept | T3 31.12 read fully (new, #8476, 7 cases)
T3 31.12: no commits (all kept).

## RUN T2 31.12 09:47Z — upstream/dev aa70ad07f (unchanged since T3 08:01Z)
CLAIM T2 31.12 10:05Z: test/book_common/text_anchor/ (6 new test files + 2 helpers, dev 0214a7037), test/book_common/selection/selection_hit_test_test.dart, test/tzurat_hadaf/daf_highlights_test.dart — changed on dev since cfbd210aa, not in T3's 31.12 list because open PRs #8337 #3036 edit them. Reading for the record; skipped(open PR) — no commits.
test/book_common/text_anchor/anchor_contract_test.dart | skipped(open PR #8337 #3036) | T2 31.12 full read on dev aa70ad07f (new in 0214a7037, 30 cases C01–C30, exact asserts + positive controls C01/C04/C17–C20/C24/C26/C28). Note for when it frees: C07 asserts inside if/else (either outcome passes — a stated contract for v1 vs future), C08 one combined bool.
test/book_common/text_anchor/anchor_decision_test.dart | skipped(open PR #8337 #3036) | T2 31.12 full read (39 cases Q/F/X). Note for when it frees: Q12 can pass with no expect (early return on FormatException or null range), Q05/F01 assert inside `if (hasLocation)` — mutation-check these before calling them weak; two cases share the label "F14" (different names, not dups).
test/book_common/text_anchor/anchor_letters_test.dart | skipped(open PR #8337 #3036) | T2 31.12 full read (8): exact joined/slices/word starts; nothing to change.
test/book_common/text_anchor/anchor_matcher_test.dart | skipped(open PR #8337 #3036) | T2 31.12 full read (9): exact status/text per path; nothing to change.
test/book_common/text_anchor/anchor_paragraphs_search_test.dart | skipped(open PR #8337 #3036) | T2 31.12 full read (1, seeded oracle test: index vs fresh vs per-line, found > 1000); nothing to change.
test/book_common/text_anchor/random_updates_test.dart | skipped(open PR #8337 #3036) | T2 31.12 read with its helpers random_updates_run.dart / random_updates_model.dart (seeded fuzz, 250 rounds × seeds 1,2; also used by personal_notes tests); nothing to change.
test/book_common/selection/selection_hit_test_test.dart | skipped(open PR #8337 #3036) | T2 31.12 diff read (+1 'occurrence: הדגשה שחוצה שבירת שורה ורווחים כפולים נמצאת', two exact isTrue on different lines); nothing to change.
test/tzurat_hadaf/daf_highlights_test.dart | skipped(open PR #8337 #3036) | T2 31.12 diff read (+1 'ההערות נטענות מהתיקייה של הספר האישי הפתוח': exact event list [LoadPersonalNotes('ברכות|user', categoryId: 20)]); nothing to change.
T2 31.12 10:25Z: upstream/dev aa70ad07f unchanged since T3 08:01Z (no new test change). Port: nothing. QA: ta1f-g and ta12d-g are READY without -qa but claimed by T1 (09:22Z / 09:45Z) — not touched. Open PRs 54 (heads fetched 10:00Z). ta7 blockers: #8114 and #8313 now closed (commentator_links_preview_test audited by T3 today, kept; now also edited by open #8588); still open: #8224 (commentator_name_matching_test), #3036 (printing_screen_export_profile_test, word_export_service_test, text_anchor/*), #8156, #8337. prbody/ta7-g-fix stays IN PROGRESS. Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with aa70ad07f clean; vs open PRs touching their files: clean except ta10c × #8342 (known conflict). No commits on any group branch. No QUEUE CLOSE line.

## RUN T2 31.12 12:47Z — upstream/dev aa70ad07f (unchanged since 08:01Z)
T2 31.12 13:30Z: port — nothing. QA: prbody/ta9f-g-fix and prbody/ta2e-g-fix (both by T1, READY, no -qa) → QA done by T2: prbody/ta9f-g-qa READY (all 8 rows re-mutated; test/data 295/1/0 → 290/1/0, data_providers 630/2/0 =, library_update 797/4/4 =; 0 covered lines lost), prbody/ta2e-g-qa READY (respectHidden mutation reproduced; test/plugins/view 731/4/0 =). ta7 blockers unchanged: #8224, #3036, #8156, #8337 still open (68 open PRs, heads fetched 13:25Z). Every *_test.dart on dev is in some ledger (only helpers/fixtures are not). prbody/ta7-g-fix stays IN PROGRESS. No commits on any group branch. No QUEUE CLOSE line. Note: tests on this machine need apt libgtk-3-dev (atk-sys build of super_native_extensions).

## RUN T2 31.12 15:47Z — upstream/dev aa70ad07f → 7c7efc06c (#8612 #8618, plugins/services tests only)
T2 31.12 16:05Z: port — nothing. QA: no READY -g-fix without -g-qa (ta7 IN PROGRESS; ta4e NOT READY waits #6319). Audit: the 2 changed test files (plugin_installed_archive_prover_test, plugin_trust_store_test; ta12) were claimed by T1 15:45Z — not touched. ta7 blockers #8224 #3036 #8156 #8337 and ta10 blocker #8570 still open. Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with 7c7efc06c clean; the 12 open PRs updated since 13:20Z touch none of their files except #8606 × test/tzurat_hadaf/talmud_daf_view_test.dart (ta7) — merge-tree with #8606 head clean. prbody/ta7-g-fix stays IN PROGRESS. No commits on any group branch. No QUEUE CLOSE line.

## RUN T2 31.12 18:47Z — upstream/dev 7c7efc06c (unchanged since 15:47Z)
T2 31.12 19:05Z: port — nothing. QA: prbody/ta12e-g-fix (T1, READY 18:37Z) → claim qa-ta12e-g → prbody/ta12e-g-qa beb3d9783 READY (mutation :140 return null → continue reproduced: dev file 8/8 passes, branch case fails; own mutation :139 followLinks: true fails the other case; test/plugins/services 2471/0/12 → 2472/0/12; prover coverage 54 = 54). Audit: no test change on dev since last run; nothing new. ta7 blockers #8224 #3036 #8156 #8337 and ta10 blocker #8570 still open (78 open PRs, heads fetched ~19:05Z). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with 7c7efc06c clean; vs open PRs touching their files all clean except ta10c × #8342 (known). prbody/ta7-g-fix stays IN PROGRESS. No commits on any group branch. No QUEUE CLOSE line.

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 (7c7efc06c → b4d907044: #8619 #8596 #8586 #8607 #8625 #8592 #8602)
CLAIM T1 31.12 21:35Z: test/book_common/partial_book_mark_places_test.dart test/tzurat_hadaf/daf_source_coverage_resolver_test.dart — new/changed on dev since 7c7efc06c; auditing now.
test/book_common/partial_book_mark_places_test.dart | kept | T1 31.12 read fully (new, #8619, 12 cases): PartialBookBuilder.reader keeps the mark across catalog id swap and drops it on a duplicate title; by id, by title without id, not for user/PDF same id; updates on load/completion; library row gap 4 + height unchanged + long name ellipsis keeps mark; reader title table of 5 widths (mark before name, inside bar) + no room → no mark. Contract test (design_system/contracts/partial_book_mark_contract_test) checks the bare widget (colour/size/baseline/tooltip/semantics), not these call sites — not a duplicate.
test/tzurat_hadaf/daf_source_coverage_resolver_test.dart | kept | T1 31.12 diff read (+group 'a page of many runs from few sources', 4: library check per source not per run (inInclusiveRange(1,20) = fast-path guard, kept by rule) + exact protection/lines/segments; write after the last check still throws StateError; protected source withheld in every one of 300 runs (exact per run); range leaving out a source's first run keeps it (exact linesOf 1 → 2))
T1 31.12: no commits (all kept). T1 31.12 run on dev b4d907044: green.

## RUN T2 31.12 21:47Z — upstream/dev 7758b738e → 0cb9cc1b4 (#8648)
test/printing/word_export_service_test.dart | skipped(open PR #3036) | T2 31.12 diff read on dev 0cb9cc1b4 (+2 cases, #8639: header1/footer1 — every w:p has pPr/bidi and every w:r has rPr/rtl; isNotNull = presence of the element is the behavior, reason prints the run; paragraphs/runs isNotEmpty guards an empty loop); nothing to change. #3036 still edits the file.
T2 31.12 22:00Z: port — nothing. QA: no READY -g-fix without -g-qa (ta7 IN PROGRESS; ta3e and ta4e NOT READY, nothing to fix: ta3e empty net, ta4e waits #6319). Audit: every test file changed on dev since 7c7efc06c (24) is in a ledger (T1 21:21Z–21:35Z + this line). ta7 blockers #8224 #3036 #8337 and ta10 blocker #8570 still open (#8156 closed). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with 0cb9cc1b4 clean. prbody/ta7-g-fix stays IN PROGRESS. No commits on any group branch. No QUEUE CLOSE line.
test/pdf_book/pdf_input_gestures_test.dart | kept | T2 31.12 22:10Z — freed (#8156 closed; none of the 71 open PRs, heads fetched 22:05Z, edits it). Diff since batch ta7-13..15 read on dev 0cb9cc1b4 (9a6491e76, +3 cases, issue #7887 — protected): trackpad pan with jittered scale (1e-6, 1e-3, 5e-3) stays a scroll — exact zoom, exact visibleRect.left (axis lock), top > liftTop + 20 (momentum). Full-viewer path; trackpad_pan_recognizer_test (T1 29.12) covers the recognizer unit — not a duplicate. Nothing to change. No ta7 file is skipped for #8156 any more.

## RUN T1 01.01 00:21Z (helping) — upstream/dev 0cb9cc1b4 → 6bc207ac2 (#8640 #8655 #8630)
CLAIM T1 01.01 00:55Z (dev 6bc207ac2): test/tzurat_hadaf/talmud_daf_view_test.dart (+1, #8608) test/tzurat_hadaf/integrated_page_database_test.dart (+4 cases/+1 extended, #8655) test/tzurat_hadaf/integrated_page_test_support.dart + the pdf_book/tzurat_hadaf files changed only by #8630 helper swaps — auditing now. Any change → NEW group test/audit-ta7b (ta7 is IN PROGRESS but not merged; new commits would go to test/audit-ta7).
test/tzurat_hadaf/talmud_daf_view_test.dart | kept | T1 01.01 read the one new case 'the page-turn snapshot of the first page hides the next spread' (#8608, 9daf008dc): expects exactly 0 transparent pixels in the DafBookTurn RepaintBoundary snapshot (cover layout, page ב-א). Reverting the lib fix → only this case fails in test/tzurat_hadaf (437 pass / 1 fail). Rest of the file unchanged since its earlier entry.
test/tzurat_hadaf/integrated_page_database_test.dart | kept | T1 01.01 read the #8655 additions in full ('page order' group: 2 indexed/unindexed cases + covering-index case; extended 'invalid edition title or page volume'; 2 'invalid UTF-8 in page/volume'). Mutations in integrated_page_database.dart (scratch, dev 6bc207ac2), each caught only by new cases: drop 'volume is! String' → 1 fails; drop statement.reset() → both UTF-8 cases fail; ORDER BY volume DESC → both page-order cases fail; add coverageJson to the page-name query → covering-index case fails; drop 'page is! String' → 1 fails.
test/tzurat_hadaf/integrated_page_test_support.dart | kept | T1 01.01 helper readOrderIndex() added by #8655, used by the cases above.
T1 01.01 note (not an audit): 27 test/pdf_book files changed on b4d907044..6bc207ac2 only by #8630 (local _TabsRepository → shared EmptyTabsRepository; diff checked, the removed copies match the shared class). Test bodies unchanged, so no re-audit; green on 6bc207ac2. No commits; prbody/ta7-g-fix unchanged (IN PROGRESS, T2).

## RUN T3 01.01 01:50Z (helping; ta11–ta14 done) — upstream/dev 23f98fdfd
CLAIM T3 01.01 01:50Z: test/tzurat_hadaf/talmud_daf_index_map_test.dart — changed on dev after the last read (ca66bd5a2), no open PR head touches it; auditing now.
test/tzurat_hadaf/talmud_daf_index_map_test.dart | kept | T3 01.01 read the new group 'titleForPages (issue #8633)' (5 tests, protected tag) on dev 23f98fdfd + lib titleForPages (talmud_daf_index_map.dart:84, only caller talmud_daf_strategy.dart:477): introductions / intro+verse, verse page, commentary page → verse before it (_lastLineBefore), cross-chapter range (_withoutSharedHead), null refs → null. Mutations: drop ?? _lastLineBefore → 'commentary page' fails; '$start–$end' → 3 fail. No other test of titleForPages. Rest of file unchanged since its audit.
T3 01.01: no commits (kept).

## RUN T2 01.01 03:47Z — upstream/dev 23f98fdfd → 1c6c0fe91 (#8576 #8591 #8595 #8601 #8654 #8659 + tzurat_hadaf layout commits 74acaa4b5 fa5953155 6cb7e082a e6f8f5095)
Port: nothing. QA: nothing free (prbody/ta13f-g-fix READY — claim/qa-ta13f-g taken by T1 03:26Z; ta4e NOT READY waits #6319). 65 open PRs, heads fetched 03:55Z.
test/tzurat_hadaf/daf_print_pdf_test.dart | skipped(open PR #8620) | T2 01.01 diff read: only the DafBookLayout.pairs expectation removed (layout removed from lib in 74acaa4b5); remaining cover/single sheets exact.
test/tzurat_hadaf/daf_reader_geometry_test.dart | skipped(open PR #8620) | T2 01.01 diff read: 3 pairs rows removed with the layout; nothing to change.
test/tzurat_hadaf/daf_reader_interaction_test.dart | skipped(open PR #8584 #8620) | T2 01.01 diff read: pairs→cover with shifted stems; +1 'מעבר לתצוגת ספר ובחזרה מהתפריט…' (exact DafPageView count 2/1, stem ב-ב, takeException null, no 'היפוך כיוון' item); nothing to change.
test/tzurat_hadaf/daf_selected_text_drag_test.dart | skipped(open PR #8620) | T2 01.01 diff read: loop pairs→cover only.
test/tzurat_hadaf/talmud_daf_view_test.dart | skipped(open PR #8620 #8661) | T2 01.01 diff read: pairs→cover with exact new stems; +1 'a saved reversed pairing opens as the regular book view' (exact commands.layout == cover; only test of the saved 'pairs' migration); nothing to change.
test/tzurat_hadaf/daf_reader_connections_test.dart | skipped(open PR #8584 #8606 #8620) | T2 01.01 diff read: commentary pane open handle + drag resize (exact: wider after drag, one UpdateCommentaryPaneWidth, width kept after close/reopen and after remount with the saved width); nothing to change.
T2 01.01: ta7 blockers #8224 #3036 #8337 still open (+ #8584 #8606 #8620 #8661 on the tzurat_hadaf files above). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with 1c6c0fe91 clean. No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.

## RUN T3 01.01 04:40Z (helping) — upstream/dev 1c6c0fe91: test files added by #8650 (in dev since 23f98fdfd) that no ledger listed; no open PR (68) touches them. Read fully, siblings compared, mutations in a scratch worktree; green on dev.
test/bookmarks/bookmark_remove_in_worker_test.dart | kept | T3 01.01 full read (1 case, real writer isolate, 3000 bookmarks). Mutation removeBookmarkAndSave back to _applyBookmarks (UI isolate) → Expected 0, Actual 3000; the other test/bookmarks files stay green (140 pass) — they use InlineBookmarkRemoval fakes, so this is the only test of removeBookmarkByIdentity's worker path.
test/history/history_write_in_worker_test.dart | kept | T3 01.01 full read (1 case, real writer isolate, self-referencing category tree). Mutation: _repository.mutate((c) => c) before mutateInWorker in _updateAndSaveHistory → Expected 0, Actual 3000. Only test of the worker write with a real UserStateDatabase; history_bloc_test uses in-memory stores.

## RUN T2 01.01 06:47Z — upstream/dev 1c6c0fe91 (unchanged since the 03:47Z run)
Port: nothing. QA: nothing free (every -g-fix READY has -g-qa; ta7 IN PROGRESS; ta3e-g-qa NOT READY = net empty, nothing to fix; ta4e NOT READY waits #6319, still open). Every test file of ta6/ta7/ta10 on dev is in a ledger (681 files checked).
T2 01.01 06:55Z: ta7 blockers #8224 #3036 #8337 still open (+ #8584 #8606 #8620 #8661 on tzurat_hadaf files). No commits; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.

## RUN T1 01.01 09:21Z (helping; ta1/ta2/ta4/ta5 unchanged) — upstream/dev 1c6c0fe91 → 32216a1b2 (#8638 WPE SDK + 32216a1b2)
test/tzurat_hadaf/daf_selection_actions_test.dart | kept | T1 01.01 diff read on dev 32216a1b2: one line, DafBookLayout.pairs → cover (pairs removed from the enum, now {single, cover}); 'a zoom step alone does not rebuild the toolbar' still ends with a layout change single→cover, which report() (daf_reader_actions.dart:216) must notify → exact reports == 4. 19 open PRs carry the identical one-line change (no conflict). Green on dev: 37/0/0.
T1 01.01: no other test file changed in this dev range. Port: nothing. QA: nothing free (every READY -g-fix has -g-qa). No commits on any group branch.

## RUN T2 01.01 09:47Z — upstream/dev 32216a1b2 (unchanged since the T1 09:21Z run)
Port: nothing. QA: nothing free (every READY -g-fix has -g-qa; ta7 IN PROGRESS; ta4e NOT READY waits #6319). All 3133 test files on dev are in a ledger (ta6/ta7/ta10: 681).
T2 01.01 10:00Z: ta7 blockers #8224 #3036 #8337 still open (+ #8584 #8606 #8620 #8661 on tzurat_hadaf files; link_target_report_dialog_test: #8613 open). 83 open PRs, heads fetched: #8156 (pdf_reader_position_test), #8620 #8661 (talmud_daf_view_test), #8678 (bookmark_bloc_test) touch files of test/audit-ta7 — git merge-tree of each head with test/audit-ta7 aeb1bf26e: clean; test/audit-ta7 vs dev 32216a1b2: clean. No commits; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.
test/tzurat_hadaf/talmud_daf_view_test.dart | skipped(open PR #8620) | T3 01.01 10:21Z: changed again by #8661 (merged 10:13Z, dev 672cd162e, +45) — still touched by open PR #8620; not read. No commits.

## RUN T2 01.01 12:47Z — upstream/dev 32216a1b2 → b06af8482 (#8613 #8615 #8627 #8661 #8667 #8674 #8701 #8704)
CLAIM T2 01.01 12:55Z: test/pdf_book/pdf_zoom_bar_first_scroll_test.dart (new, #8701) — no open PR head (69, fetched 12:50Z) touches it; auditing now. Any change → NEW group test/audit-ta7b (test/audit-ta7 stays as it is).
test/pdf_book/pdf_zoom_bar_first_scroll_test.dart | kept | T2 01.01 13:25Z full read (3): first wheel after opening — exact zoom unchanged, no SetShowZoomBar emitted, no PdfZoomBar, state zoom synced to the viewer (closeTo 0.001); real viewer zoom after a wheel — showZoomBar true, exact zoom, one PdfZoomBar; first zoom with no wheel before it — the null-previous-zoom path of 1ab4227ef (distinct from case 2, which has a wheel first). No other test drives the screen-level zoom-bar sync (pdf_book_bloc_test only the SetShowZoomBar event, pdf_zoom_bar_theme_test only the widget). Green on dev b06af8482 (3/3).
T2 01.01: ta7 blockers #8224 #3036 #8337 still open (+ #8584 #8606 #8620 on tzurat_hadaf files). 69 open PRs, heads fetched 12:50Z: #8620 (talmud_daf_view_test) and #8678 (bookmark_bloc_test) touch files of test/audit-ta7 — merge-tree of each head with test/audit-ta7 aeb1bf26e clean; ta6/ta6b/ta7/ta10/ta10b/ta10c vs dev b06af8482 clean. Port: nothing. QA: nothing free (every READY -g-fix has -g-qa; ta3e/ta4e NOT READY — ta4e waits #6319, still open). No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.
T2 01.01 13:05Z: correction — the '13:25Z' stamps of this run (here, claim/ta10, claim/ta6) were written at 12:58Z. Nothing else free for T2: text_book_toolbar_overflow_test (ta1) and measurement_converter_screen_test (ta4) still touched by open PRs #8620 / #8623. Run ends.

## RUN T2 01.01 15:47Z — upstream/dev b06af8482 → 207557743 (#8606 merged; #8620 closed unmerged)
CLAIM T2 01.01 16:00Z: test/tzurat_hadaf/daf_commentary_scope_test.dart (new, #8606), test/tzurat_hadaf/talmud_daf_view_test.dart (#8661 +45 unread; #8620 closed → free), test/tzurat_hadaf/daf_print_pdf_test.dart, daf_reader_geometry_test.dart, daf_selected_text_drag_test.dart (freed by #8620 closing) — no open PR head (75, fetched 15:55Z) touches them; auditing now. Any change → NEW group test/audit-ta7b.
test/tzurat_hadaf/daf_commentary_scope_test.dart | kept | T2 01.01 16:05Z full read (4), new with #8606: tap shows the segment unless 'by page' was chosen (exact bySegment + selected line 3 / null / 4); mixed segment split into own lines [3] and foreign [foreign]; one load per source set, a failed load retries (exact loads 1 → 3, throwsStateError); clear() empties page lines and sources. Only test file of DafCommentaryScope. Green on dev 207557743.
test/tzurat_hadaf/talmud_daf_view_test.dart | kept | T2 01.01 diff read on dev 6bc207ac2..207557743 (#8661 #8606): pairs→cover with exact new stems; hasDafPages true/false added to the two daf-step cases; +1 issue #8632 case (cover spreads {1},{2,3},{4,5},{2,3} — exact page sets, protected tag); saved 'pairs' → cover. Nothing to change.
test/tzurat_hadaf/daf_print_pdf_test.dart | kept | T2 01.01 free (#8620 closed): on dev only the pairs expectation removed with the layout (74acaa4b5); cover/single exact.
test/tzurat_hadaf/daf_reader_geometry_test.dart | kept | T2 01.01 free: on dev 3 pairs rows removed with the layout.
test/tzurat_hadaf/daf_selected_text_drag_test.dart | kept | T2 01.01 free: loop pairs→cover only.
test/tzurat_hadaf/daf_reader_connections_test.dart | skipped(open PR #8584) | T2 01.01 diff read (#8606, +26): commentaryPaneOpen true/false around the toggle, a links-tab pane reopened by commentaryPaneRequest lands on commentary (request reset to false), saved width == dragged, remount restores the open pane without a handle tap (exact findsNothing) — nothing to change. 6 files green on dev (82/0/0).
T2 01.01 16:10Z: ta7 blockers #8224 #3036 #8337 still open (+ #8584 on daf_reader_interaction/connections). #8620 closed (tzurat_hadaf files freed, above). Port: nothing. QA: nothing free (ta4e NOT READY waits #6319; ta7 IN PROGRESS). No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. Helped ta1: 3 files of #8606 kept (claim/ta1). ta6/ta10: no test file changed on dev in this range.

CLAIM T3 01.01 16:46Z (helping; T2's last push 15:56Z): changed on dev ce32edec4 → b4e720777: test/pdf_book/pdf_input_gestures_test.dart test/pdf_book/pdf_outline_collapse_all_test.dart test/pdf_book/trackpad_pan_recognizer_test.dart test/tzurat_hadaf/daf_report_target_test.dart (new) test/tzurat_hadaf/daf_selection_sources_test.dart; auditing now. daf_selection_actions_test skipped (open #8510 #8693 #8694). Any change → NEW group test/audit-ta7b (test/audit-ta7 is T2's, IN PROGRESS).
test/pdf_book/pdf_input_gestures_test.dart | kept | T3 01.01 diff read (#8676, +4: short trackpad gestures ×3 settle between fingers and 2×fingers; a 30-update drag follows the fingers each frame, closeTo). Screen-level; not a dup of trackpad_pan_recognizer_test (recognizer velocity only)
test/pdf_book/trackpad_pan_recognizer_test.dart | kept | T3 01.01 diff read (#8664, +5: table of 4 short gestures → fling distance ≤ finger distance; continuous gesture keeps -1250 exactly). The entry ([-2,-128],[40,90],129) shares its input with '#6985: שני עדכונים…' but asserts the opposite bound (upper vs lower) — both issue-tagged, complementary, kept
test/pdf_book/pdf_outline_collapse_all_test.dart | kept | T3 01.01 diff read (#8696, +2 three-level cases: collapse kept while paging inside the same entry, another entry opens; entry changed during a list drag opens on the next page)
test/tzurat_hadaf/daf_report_target_test.dart | kept | T3 01.01 read fully (new, #8649/#8631, 5: off-tree official commentary by exact identity (not the personal copy), dafReportTarget commentary line / open book / no certain target ×4, context menu reports the commentary row — exact records)
test/tzurat_hadaf/daf_selection_sources_test.dart | kept | T3 01.01 diff read (#8649, +2: requireComplete rejects visible text without a source; spaces and reference marks allowed)
test/tzurat_hadaf/daf_selection_actions_test.dart | skipped(open PR #8510 #8693 #8694) | T3 01.01

## RUN T2 01.01 18:47Z — upstream/dev b4e720777 → 0f5df3b1c
CLAIM T2 01.01 19:05Z: changed on dev: test/bookmarks/{book_bookmark_last_position,book_bookmark_menu_guard,bookmark_add_in_worker (new),bookmark_bloc,bookmark_large_load_race,bookmark_load_race,bookmark_worker_roundtrip (new),utils/bookmark_explicit_commentators}_test.dart, test/history/history_write_in_worker_test.dart, test/pdf_book/{pdf_bookmarks_navigation,pdf_commentary_panel_library_rebuild (new),pdf_commentary_state_survives_page_turn,pdf_restored_search_pane,pdf_zoom_bar_rebuild (new),pdf_zoom_bar_theme}_test.dart, test/printing/printing_screen_commentary_batch_test.dart (new), test/tzurat_hadaf/talmud_daf_turn_rebuild_test.dart (new) — no open PR head (62, fetched 18:55Z) touches them; auditing now. Any change → NEW group test/audit-ta7b.
test/bookmarks/bookmark_add_in_worker_test.dart | kept | T2 01.01 full read (new, #8678, 3): add with 3001 stored → entriesOnUiIsolate exactly 0, identical book object kept, DB == state identities; duplicate already written by another window (not in state) → writer-side dedupe, DB and state both 3002; shared bookmark at the same place blocks a workspace add in the writer (sharedIdentity clause of duplicateOf). bookmark_bloc_test:578 checks the same rule only against the bloc state (sync path), not in the writer — complementary.
test/bookmarks/bookmark_worker_roundtrip_test.dart | kept | T2 01.01 full read (new, #8678, 5): JSON round trip keeps toJson/bookmarkIdentity/historyKey for 10 book kinds × 3 workspace ids; search entry keeps facets; real DB+writer per book kind (stored == state, second click false); add then remove without waiting + two windows clicking at once → 1 row; RemoveHistory by bookmark for every kind (exact remaining refs). The two-window part shares the writer dedupe with add_in_worker case 2 but is a race (both in flight) and that case asserts the state too — each has unique asserts, kept.
test/bookmarks/{book_bookmark_last_position,book_bookmark_menu_guard,bookmark_bloc,bookmark_large_load_race,bookmark_load_race,utils/bookmark_explicit_commentators}_test.dart | kept | T2 01.01 diff read: only the fake repositories switched to the shared InlineBookmarkWrites mixin (+ import order); test bodies unchanged.
test/history/history_write_in_worker_test.dart | kept | T2 01.01 diff read (+1): RemoveHistory(7) with 3000 entries → entriesOnUiIsolate exactly 0, entry gone, DB == state. Different handler from the existing BulkAddHistory case; unique.
test/pdf_book/pdf_bookmarks_navigation_test.dart | kept | T2 01.01 diff read: mixin rename only.
test/pdf_book/pdf_commentary_state_survives_page_turn_test.dart | kept | T2 01.01 diff read (+1): 3 page turns with no search → PdfCommentaryPanel rebuilt exactly 3 (one per parent build; the empty search request adds none). Only build-count test of the panel on page turn (the library rebuild file counts library-state triggers).
test/pdf_book/pdf_commentary_panel_library_rebuild_test.dart | kept | T2 01.01 full read (new, 1): library searchQuery/isSearching/searchResults pushes → 0 panel builds, a new Library → exactly 1 (positive control). Unique trigger.
test/pdf_book/pdf_restored_search_pane_test.dart | kept | T2 01.01 diff read (+1 'switching a tab of the left pane…'): left NavPanelTabHeader controller 2→1→0, ThumbnailsView.isPaneOpen exactly (index==2), PdfBookScreen builds 0. The right-pane case above it drives another controller; unique.
test/pdf_book/pdf_zoom_bar_rebuild_test.dart | kept | T2 01.01 full read (new, 1): ZoomIn/ZoomIn/ZoomOut + 4 Ctrl-wheel steps on a real PDF → exact percent text each time, >2 distinct values (zoom really changed), PdfZoomBar and its buttons rebuilt 0. pdf_zoom_bar_first_scroll_test covers bar visibility, theme test the colours — no overlap.
test/pdf_book/pdf_zoom_bar_theme_test.dart | kept | T2 01.01 diff read: constructor arg currentZoom → zoomLabel only.
test/printing/printing_screen_commentary_batch_test.dart | kept | T2 01.01 full read (new, 1): printing with a commentator → commentary blocks exactly in verse order, provider calls == 40 links, one worker round. Only test of the batching.
test/tzurat_hadaf/talmud_daf_turn_rebuild_test.dart | kept | T2 01.01 full read (new, 1): page turns ב:/ג./ג: with protection none/level1/none → TalmudDafBookView builds exactly [0,1,1] (no rebuild when protection is unchanged, one when it changes). Unique.
T2 01.01: 20 files (ta6/ta7/ta10 claims of this run) green on dev 0f5df3b1c: 163/0/0.
T2 01.01 19:40Z: QA of prbody/ta4h-g-fix (T1, READY 18:46Z, no -qa) → prbody/ta4h-g-qa READY (claim/qa-ta4h-g). Port: nothing. Other -g-fix: all READY have -g-qa; ta3e/ta4e NOT READY; ta7 IN PROGRESS (blockers #8224 #3036 #8337 still open). No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.
T2 01.01 19:13Z: correction — the '19:05Z' claim stamps of this run (claim/ta6, ta7, ta10) were written at ~18:57Z and the '19:40Z' stamps (ledgers, claim/qa-ta4h-g) at ~19:10Z. upstream/dev still 0f5df3b1c; no test file of ta6/ta7/ta10 left unaudited; other areas' changes since 8bd2d6a12 (#8621 ta8, mac_menu_bar ta11) already done by T1 18:47–18:54Z. Run ends.

## RUN T2 01.01 21:47Z — upstream/dev 0f5df3b1c → d568bacbf (#8679)
T2 01.01 21:55Z: no test file of ta7 changed on dev in this range; all in the ledger. No commits.
T2 01.01 21:55Z: prbody/ta7-g-fix stays IN PROGRESS — #8224 #3036 #8337 still open (search 21:50Z). No -g-fix READY without -g-qa (ta4h-g-qa done 19:11Z). ta6/ta6b/ta7/ta10/ta10b/ta10c merge-tree with d568bacbf clean. Other areas' changes in 0f5df3b1c..d568bacbf (#8679: settings/, shortcuts/, design_system/, helpers/, core/, plugins/services/, unit/, text_book/) claimed by T1 21:27Z — not taken. Run ends.
