start: 2026-12-14T11:50Z (S6 ta6)

LEDGER
test/find_ref/find_ref_line_level_test.dart | batch ta6-1 (FIX-WEAK x2, branch test/audit-find-ref-ta6-1)
test/find_ref/find_ref_book_by_id_test.dart | kept | batch ta6-1
test/search_feedback/search_feedback_privacy_test.dart | kept | batch ta6-1
test/search_feedback/search_feedback_identity_test.dart | kept | batch ta6-1
test/search/search_results_preferences_uninitialized_test.dart | kept | batch ta6-1
test/search/in_book_search_preferences_test.dart | kept | batch ta6-1
test/search/search_result_book_resolution_test.dart | kept | batch ta6-1
test/find_ref/find_ref_library_not_ready_test.dart | kept | batch ta6-1
test/search/external_results_position_test.dart | batch ta6-2 (FIX-WEAK x1, branch test/audit-search-ta6-2)
test/search/snippet_builder_highlight_terms_fast_path_test.dart | kept | batch ta6-2
test/search/word_option_chips_layout_test.dart | kept | batch ta6-2
test/semantic_search/semantic_dwell_tracker_test.dart | kept | batch ta6-2
note: remaining files in ta6 not yet audited in full; heuristic scan (no-assert / isNotNull / findsWidgets / vacuous every) done for all areas
test/search/script_boundaries_integration_test.dart | batch ta6-3 (FIX-WEAK x1, branch test/audit-search-ta6-3)
test/search/search_completion_test.dart | batch ta6-4 (FIX-WEAK x1, branch test/audit-search-completion-ta6-4)
test/search/tantivy_search_results_test.dart | batch ta6-5 (FIX-WEAK x1, branch test/audit-search-tantivy-results-ta6-5)
note: S6 run 3 (14.12 evening): ta6 = test/search/ only; remaining files unaudited (heuristic scan of isNotNull/findsWidgets done; next candidates: tantivy_search_results_parasha:333/349, search_dialog:763, search_results_narrow_preview:269/346, search_dialog_scope_lazy:507/662/675, tantivy_search_results:237/266/444). Setup needs libgtk-3-dev (apt).
note (S6 run 4, 15.12 07:31Z): earlier batch branches ta6-1..5 are NOT on origin (container lost); new work continues as ta6-6. Full-read audit (every test body) from here on.
batch ta6-6 (branch test/audit-search-ta6-6): hebrew_layout_suggestion (REMOVE-DUP x1), facet_filter_banner (FIX-WEAK x1), search_facet_filter_query_sync (REMOVE-DUP x1), fuzzy_distance_range (FIX-WEAK x1), typing_layout_fix_suggestion (FIX-WEAK x1), nikud_search (REMOVE-DUP x1)
test/search/search_result_pages_test.dart | kept | batch ta6-6 (full read)
test/search/search_dimension_filter_escape_test.dart | kept | batch ta6-6 (full read)
test/search/search_result_book_display_test.dart | kept | batch ta6-6 (full read)
test/search/title_break_opportunities_test.dart | kept | batch ta6-6 (full read)
test/search/external_search_summary_test.dart | kept | batch ta6-6 (full read)
test/search/layout_fix_suggestion_banner_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_export_engine_test.dart | kept | batch ta6-6 (full read)
test/search/saved_alternatives_store_test.dart | kept | batch ta6-6 (full read)
test/search/search_terms_display_colors_test.dart | kept | batch ta6-6 (full read)
test/search/search_defaults_distance_per_mode_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_escape_test.dart | kept | batch ta6-6 (full read)
test/search/selected_result_anchor_test.dart | kept | batch ta6-6 (full read)
test/search/reader_selection_footnote_engine_test.dart | kept | batch ta6-6 (full read)
test/search/advanced_search_controls_category_test.dart | kept | batch ta6-6 (full read)
test/search/external_search_match_policy_test.dart | kept | batch ta6-6 (full read)
test/search/in_book_alternatives_editable_test.dart | kept | batch ta6-6 (full read)
test/search/highlight_warmup_test.dart | kept | batch ta6-6 (full read)
test/search/search_memory_activity_test.dart | kept | batch ta6-6 (full read)
test/search/search_navigation_tree_scroll_jump_test.dart | kept | batch ta6-6 (full read)
test/search/snippet_note_annotations_engine_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_scroll_jump_test.dart | kept | batch ta6-6 (full read)
test/search/any_word_order_engine_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_font_size_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_layout_narrow_bar_test.dart | kept | batch ta6-6 (full read)
test/search/search_dialog_tooltip_semantics_test.dart | kept | batch ta6-6 (full read)
test/search/book_opening_preference_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_export_formatter_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_preferences_test.dart | kept | batch ta6-6 (full read)
test/search/search_bloc_word_order_test.dart | kept | batch ta6-6 (full read)
test/search/active_lexical_searches_test.dart | kept | batch ta6-6 (full read)
test/search/html_search_context_test.dart | kept | batch ta6-6 (full read)
test/search/plugin_search_spinbox_value_test.dart | kept | batch ta6-6 (full read)
test/search/search_history_menu_test.dart | kept | batch ta6-6 (full read)
test/search/lexical_search_cancellation_test.dart | kept | batch ta6-6 (full read)
test/search/enhanced_search_field_test.dart | kept | batch ta6-6 (full read)
test/search/in_book_advanced_search_dialog_test.dart | kept | batch ta6-6 (full read)
test/search/search_match_policy_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_page_keys_test.dart | kept | batch ta6-6 (full read)
test/search/find_match_utils_test.dart | kept | batch ta6-6 (full read)
test/search/external_result_title_row_test.dart | kept | batch ta6-6 (full read)
test/search/in_book_search_settings_test.dart | kept | batch ta6-6 (full read)
test/search/search_bloc_advanced_options_test.dart | kept | batch ta6-6 (full read)
test/search/semantic_search_gateway_test.dart | kept | batch ta6-6 (full read)
test/search/highlight_engine_distance_parity_test.dart | kept | batch ta6-6 (full read)
test/search/search_dimension_filters_test.dart | kept | batch ta6-6 (full read)
