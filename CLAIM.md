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
