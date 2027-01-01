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
test/search/search_result_existing_tab_jump_test.dart | kept | batch ta6-6 (full read)
test/search/external_search_filter_test.dart | kept | batch ta6-6 (full read)
test/search/searching_tab_word_options_remap_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_partial_check_test.dart | kept | batch ta6-6 (full read)
test/search/search_dialog_scope_restore_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_saved_scopes_test.dart | kept | batch ta6-6 (full read)
test/search/tzevaot_alias_search_test.dart | kept | batch ta6-6 (full read)
test/search/search_facet_filtering_external_bucket_test.dart | kept | batch ta6-6 (full read)
test/search/library_line_source_isolate_test.dart | kept | batch ta6-6 (full read)
test/search/library_line_source_test.dart | kept | batch ta6-6 (full read)
test/search/lexical_cancellation_contract_test.dart | kept | batch ta6-6 (full read)
test/search/search_catalogue_order_helper_test.dart | kept | batch ta6-6 (full read)
test/search/search_stop_slow_search_test.dart | kept | batch ta6-6 (full read)
test/search/search_result_stale_index_open_test.dart | kept | batch ta6-6 (full read)
test/search/comma_category_facet_test.dart | kept | batch ta6-6 (full read)
test/search/book_facet_database_test.dart | kept | batch ta6-6 (full read)
test/search/engine_result_card_rank_test.dart | kept | batch ta6-6 (full read)
test/search/word_match_mode_menu_test.dart | kept | batch ta6-6 (full read)
test/search/holy_name_search_test.dart | kept | batch ta6-6 (full read)
test/search/utils/in_book_search_routing_test.dart | kept | batch ta6-6 (full read)
test/search/utils/search_results_report_test.dart | kept | batch ta6-6 (full read)
test/search/models/in_book_search_template_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_export_cubit_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_export_dialog_test.dart | kept | batch ta6-6 (full read)
test/search/facet_helper_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_save_access_test.dart | kept | batch ta6-6 (full read)
test/search/search_scope_menu_saved_scope_undo_test.dart | kept | batch ta6-6 (full read)
test/search/search_bloc_cancellation_test.dart | kept | batch ta6-6 (full read)
test/search/search_bloc_stale_request_test.dart | kept | batch ta6-6 (full read)
test/search/search_defaults_scope_test.dart | kept | batch ta6-6 (full read)
test/search/search_repository_test.dart | kept | batch ta6-6 (full read)
test/search/search_client_side_facet_narrow_test.dart | kept | batch ta6-6 (full read)
test/search/search_snapshot_test.dart | kept | batch ta6-6 (full read)
test/search/snippet_note_annotations_test.dart | kept | batch ta6-6 (full read)
test/search/smart_in_book_paging_test.dart | kept | batch ta6-6 (full read)
test/search/smart_in_book_highlight_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_preferences_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_layout_focus_test.dart | kept | batch ta6-6 (full read)
test/search/search_results_print_builder_test.dart | kept | batch ta6-6 (full read)
test/search/search_engine_library_test.dart | kept | batch ta6-6 (full read)
test/search/search_streaming_real_engine_test.dart | kept | batch ta6-6 (full read)
test/search/index_freshness_action_ui_test.dart | kept | batch ta6-6 (full read)
test/search/index_freshness_update_integration_test.dart | kept | batch ta6-6 (full read)
test/search/tantivy_search_results_plugin_actions_test.dart | kept | batch ta6-6 (full read)
test/search/tantivy_search_results_truncated_banner_test.dart | kept | batch ta6-6 (full read)
test/search/tantivy_search_results_in_book_routing_test.dart | kept | batch ta6-6 (full read)
test/search/external_results_preview_test.dart | kept | batch ta6-6 (full read)
test/search/search_result_parasha_resolver_test.dart | kept | batch ta6-6 (full read)
test/search/search_dialog_initial_selection_test.dart | kept | batch ta6-6 (full read)
test/search/search_dialog_long_query_test.dart | kept | batch ta6-6 (full read)
test/search/external_results_position_test.dart | kept | batch ta6-6 (full read)
batch ta6-6 changed files (branch test/audit-search-ta6-6): hebrew_layout_suggestion, facet_filter_banner, search_facet_filter_query_sync, fuzzy_distance_range, typing_layout_fix_suggestion, nikud_search, tantivy_search_results, book_facet, text_painter_direction, search_query_builder, index_freshness_warner, snippet_builder, search_bloc_facet_counts, script_boundaries_integration, search_completion, tantivy_search_results_empty_state
note: NOT fully read yet (unaudited): search_dialog_test (3577), search_navigation_tree_test, tantivy_full_text_search_top_bar_test, category_query_parser, scope_tree, literal_search_pattern, user_regex (partial), magic_dictionary_downloader, personal_notes_global_integration, plugin_search_results_actions, search_result_preview_toggle, search_preview_*, search_results_narrow_preview, search_results_print_action, tantivy_search_results_parasha, search_dialog_scope_lazy/history_scope/build_index_full_library, search_facet_filtering_dimension_scope/personal_notes, search_navigation_tree_scroll_jump(done)
test/search/search_facet_filtering_dimension_scope_test.dart | kept | batch ta6-7/8 (full read)
test/search/search_facet_filtering_personal_notes_test.dart | kept | batch ta6-7/8 (full read)
test/search/search_results_narrow_preview_test.dart | kept | batch ta6-7/8 (full read)
test/search/literal_search_pattern_test.dart | kept | batch ta6-7/8 (full read)
test/search/search_dialog_history_scope_test.dart | kept | batch ta6-7/8 (full read)
test/search/search_dialog_build_index_full_library_test.dart | kept | batch ta6-7/8 (full read)
test/search/search_results_print_builder_test.dart | kept | batch ta6-7/8 (full read)
test/search/user_regex_search_test.dart | kept | batch ta6-7/8 (full read)
test/search/category_query_parser_test.dart | kept | batch ta6-7/8 (full read)
# ---- run 4 final state (15.12) ----
batch ta6-7 (removals, branch test/audit-search-dups-ta6-7, result branch prbody/ta6-7-fix): hebrew_layout_suggestion 1, search_facet_filter_query_sync 1, nikud_search 1, book_facet 1, text_painter_direction 3, index_freshness_warner 1, tantivy_search_results_empty_state 1  (9 tests)
batch ta6-8 (weak+refactor, branch test/audit-search-weak-ta6-8, result branch prbody/ta6-8-fix): facet_filter_banner 1, fuzzy_distance_range 1, typing_layout_fix_suggestion 1, tantivy_search_results 1 dup + 3 weak, search_query_builder refactor 5, snippet_builder 1 (+format), search_bloc_facet_counts 1, script_boundaries_integration 1, search_completion 1, search_dialog_test refactor 2 + weak 1, category_query_parser 2, search_bloc_stale_request 1
(superseded scratch branch test/audit-search-ta6-6 — contains all commits mixed; do not use)
dead code found: ToggleSearchMode event (lib/search/bloc) — no producer in lib.
NOT fully read (unaudited, next run): search_dialog_test (read lines 1-2800 only), tantivy_full_text_search_top_bar_test, scope_tree_test (1-500), magic_dictionary_downloader_test (partial), personal_notes_global_integration_test, plugin_search_results_actions_test (partial), search_result_preview_toggle_test (partial), search_preview_arrow_navigation_test, search_preview_keeps_clicked_card_test, search_results_print_action_test, tantivy_search_results_parasha_test (partial), search_dialog_scope_lazy_test (1-330), search_result_parasha_resolver (tail), highlight_engine ... ; open-PR files skipped: reader_highlight_retry, search_facet_filtering_book_filter, search_facet_filtering_rebuild, search_navigation_tree(+sticky_header), search_scope_menu_hint, search_scope_menu_search_actions, search_scope_menu_select_all_matches
# ---- run 4 verification (15.12 08:35Z) ----
batch ta6-8 verified: full test/search dev 1615/0/4 vs branch 1614/0/4; coverage lost 8 unrelated semantic_search lines (timing), gained 33; result branch prbody/ta6-8-fix pushed (READY).
test/search/search_preview_keeps_clicked_card_test.dart | kept | full read (issue #6716)
test/search/search_preview_arrow_navigation_test.dart | kept | full read (issues #1045 #5145 #6559)
test/search/search_results_print_action_test.dart | kept | full read
test/search/personal_notes_global_integration_test.dart | kept | full read
# ---- run 5 (15.12 12:27Z-12:50Z, S6) ----
ta6 = test/search/ only. Setup done (Flutter 3.50.1). Full-read audit of the remaining unaudited files; every file in test/search now has a full-read ledger line, except files of open PRs (skipped).
test/search/search_dialog_test.dart | kept | run 5 (lines 2780-3577 read; 1-2800 read in run 4) — whole file audited
test/search/tantivy_full_text_search_top_bar_test.dart | kept | run 5 (full read)
test/search/scope_tree_test.dart | kept | run 5 (full read)
test/search/magic_dictionary_downloader_test.dart | kept | run 5 (full read)
test/search/plugin_search_results_actions_test.dart | kept | run 5 (full read)
test/search/search_result_preview_toggle_test.dart | kept | run 5 (full read)
test/search/tantivy_search_results_parasha_test.dart | kept | run 5 (full read)
test/search/search_dialog_scope_lazy_test.dart | kept | run 5 (full read)
test/search/search_result_parasha_resolver_test.dart | kept | run 5 (full read)
test/search/in_book_search_dialog_isolation_test.dart | kept | run 5 (full read)
test/search/search_results_export_bloc_test.dart | kept | run 5 (full read)
test/search/search_results_export_test_support.dart | kept (helper) | run 5
test/search/smart_in_book_search_test.dart | kept | run 5 (full read; :39 checked by mutation — fails remaining tests too, name matches input, kept)
test/search/view/in_book_snippet_style_test.dart | batch ta6-9 (FIX-WEAK x1, branch test/audit-search-view-ta6-9, result prbody/ta6-9-fix, mutation proven)
test/search/search_results_preferences_uninitialized_test.dart | kept | run 5 (re-audit of scan-level line, full read)
test/search/in_book_search_preferences_test.dart | kept | run 5 (re-audit, full read)
test/search/search_result_book_resolution_test.dart | kept | run 5 (re-audit, full read)
test/search/snippet_builder_highlight_terms_fast_path_test.dart | kept | run 5 (re-audit, full read)
test/search/word_option_chips_layout_test.dart | kept | run 5 (re-audit, full read)
note run 5: cross-file scan (duplicate test names, scope-menu files) found no further duplicates. Baseline test/search on upstream/dev: 1615 pass / 0 fail / 4 skip (2:40 min with -j 4).
# ---- T1 16.12: ledger lines for files audited in batch ta6-6 (S6 run 4, full read) but never given their own line; their ta6-6 changes went out as ta6-7/ta6-8 ----
test/search/book_facet_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/facet_filter_banner_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/fuzzy_distance_range_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/hebrew_layout_suggestion_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/index_freshness_warner_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/nikud_search_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/search_bloc_facet_counts_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/search_facet_filter_query_sync_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/search_query_builder_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/snippet_builder_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/tantivy_search_results_empty_state_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/text_painter_direction_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)
test/search/typing_layout_fix_suggestion_test.dart | batch ta6-6 (full read, run 4; changes carried by ta6-7/ta6-8)

## RUN T2 (16.12 15:47Z–15:50Z)
QA queue: every prbody/ta*-fix READY has a -qa; no -qa NOT READY → nothing to QA.
ta6: every test/search file has a full-read ledger line or is on the open-PR skip list; no open candidates. Nothing to do.
Skip-list check (T2 16.12 15:50Z): of the 212 test files in notes/testaudit-openprs.txt, 50 _test files are touched by NO currently open upstream PR (all 100 open PRs fetched via refs/pull/N/head, diff vs merge-base; 33 of the 58 listed PRs are closed). They stay skipped until the coordinator updates notes/testaudit-openprs.txt. ta6 ones:
  freed (still skipped): test/search/reader_highlight_retry_test.dart
  freed (still skipped): test/search/search_navigation_tree_sticky_header_test.dart
  freed (still skipped): test/search/search_scope_menu_hint_test.dart
Full list of the 50 freed skip-list test files (area file), for the coordinator:
  ta1 test/text_book/available_commentators_user_book_test.dart
  ta1 test/text_book/utils/commentators_context_menu_test.dart
  ta1 test/text_book/utils/section_source_links_test.dart
  ta1 test/text_book/view/combined_view/combined_view_context_menu_test.dart
  ta1 test/text_book/view/combined_view/commentator_menu_below_scroll_test.dart
  ta1 test/text_book/view/combined_view/heading_section_scroll_keeps_selection_test.dart
  ta1 test/text_book/view/heading_section_source_entry_test.dart
  ta1 test/text_book/view/page_shape/page_shape_sidebar_tabs_test.dart
  ta1 test/text_book/view/page_shape/simple_text_viewer_context_menu_test.dart
  ta1 test/text_book/view/toc_navigator_search_expansion_test.dart
  ta1 test/text_book/view/widgets/selection_gutter_painter_test.dart
  ta10 test/user_content_import/user_content_importer_test.dart
  ta10 test/user_content_import/user_import_library_lifecycle_test.dart
  ta10 test/user_content_import/user_import_library_test.dart
  ta10 test/user_content_import/user_links_loader_test.dart
  ta12 test/plugins/services/plugin_network_optional_test.dart
  ta14 test/personal_notes/personal_note_editor_link_launch_test.dart
  ta14 test/personal_notes/personal_notes_backup_file_name_test.dart
  ta14 test/personal_notes/widgets/personal_note_editor_lifecycle_test.dart
  ta14 test/personal_notes/widgets/personal_note_link_dialog_line_tab_test.dart
  ta2 test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart
  ta3 test/widgets/context_overlay_panel_test.dart
  ta3 test/widgets/misc/app_cursors_test.dart
  ta3 test/widgets/smart_text/selection_grapheme_boundary_test.dart
  ta4 test/unit/settings/backup/backup_import_merge_test.dart
  ta4 test/unit/settings/backup/backup_merge_test.dart
  ta5 test/utils/highlight_primed_cache_test.dart
  ta6 test/search/reader_highlight_retry_test.dart
  ta6 test/search/search_navigation_tree_sticky_header_test.dart
  ta6 test/search/search_scope_menu_hint_test.dart
  ta7 test/book_common/commentators_menu_stays_open_test.dart
  ta7 test/history/bloc/history_bloc_test.dart
  ta7 test/history/view/history_screen_test.dart
  ta7 test/pdf_book/pdf_book_screen_test.dart
  ta7 test/pdf_book/pdf_commentator_selection_persistence_test.dart
  ta7 test/pdf_book/pdf_context_menu_pin_test.dart
  ta7 test/pdf_book/pdf_hand_mode_grabbing_cursor_test.dart
  ta7 test/pdf_book/pdf_toggle_commentators_pane_test.dart
  ta7 test/tzurat_hadaf/fixed_page_diagram_test.dart
  ta8 test/navigation/faded_tab_title_test.dart
  ta8 test/navigation/reading_tabs_side_panel_test.dart
  ta8 test/navigation/tab_tooltip_of_test.dart
  ta8 test/settings/services/custom_folders/custom_folders_panel_test.dart
  ta8 test/settings/text_column_width_screen_default_test.dart
  ta8 test/workspaces/workspace_delete_cleanup_test.dart
  ta8 test/workspaces/workspace_switcher_dialog_test.dart
  ta9 test/data_providers/book_version_start_line_test.dart
  ta9 test/library/view/book_versions_dialog_test.dart
  ta9 test/library_update/startup_recovery_check_test.dart
  ta9 test/models/book_version_test.dart

## RUN T2 (16.12 18:47Z–19:30Z)
QA queue: no READY -fix without -qa (ta13-22-fix is NOT READY: open-PR file); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request — coordinator decisions only.
ta6: no unaudited test file on upstream/dev 2de93777c (all in ledger or on the skip list); no open candidates. Helped ta8/ta9 (2 new files, kept; 2 ta9 dups verified, not batched) and ta4/ta5 (capture/benchmark tools noted).

## T1 16.12 21:33Z — taking the 2 new unaudited files: test/search/advanced_search_multiword_alternative_test.dart, test/search/search_dialog_reset_filter_test.dart (other 4 unlisted search files are on the open-PR list)
test/search/advanced_search_multiword_alternative_test.dart | kept | T1 16.12: single issue #6351 test, full flow (multi-word alt rejected by button + Enter, message shown, text kept, store untouched; editing clears message; single word added). No sibling covers the rejection. 1/0 (engine ready).
test/search/search_dialog_reset_filter_test.dart | kept | T1 16.12: 4 tests (issue #7145) — hidden at defaults, facet filter shown+cleared+query kept, search options shown+restored, in-book scope hidden and library facets untouched. Each a distinct condition of the visibility/reset logic in search_dialog.dart; settings_screen_test 'איפוס חיפוש בעת מעבר טאב' is a different feature. 4/0.
NOTE T1 16.12 21:45Z: ta6 — no unaudited file left on upstream/dev 882cb33b1 (remaining 4 unlisted files are on the open-PR list).
CORRECTION T1: the clock times written in T1's 16.12 lines above (21:45Z–22:00Z) are wrong; the real time is the commit time (21:25–21:37Z). Run summary T1 16.12 21:21–21:38Z: QA queue empty (ta13-22-fix NOT READY = coordinator decision); all T-list areas plus ta1/ta3/ta8/ta9 now have no unaudited file outside the open-PR skip list on upstream/dev 882cb33b1; 9 new files audited this run, all kept.

## RUN T2 17.12 09:47Z–09:48Z
QA queue: every prbody/ta*-fix READY already has -qa (ta13-22-fix is NOT READY = open-PR file, coordinator decision); no NOT READY -qa with a fix request.
Audit: upstream/dev e0293da15 — ta6, ta7, ta10 and all other areas (ta1–ta14): 0 test files outside the ledgers and the open-PR skip list. Remaining unlisted files in ta6/ta7/ta10 (7/12/13) are all on notes/testaudit-openprs.txt. Nothing left to audit.

## RUN T2 17.12 18:47Z–18:55Z
QA queue: no READY -fix without -qa (ta13-22-fix NOT READY = coordinator decision); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request.
upstream/dev e9d50c3de (moved since e0293da15, no new test files). All 2914 *_test.dart under test/ are in a ledger or on the skip list. The 15 unlisted files (ta6/ta7/ta10: 15) are still blocked by open PRs (#3442 #6554 #6368 #6385 #7085 #6969 #6840 #6890 all open; checked via search API). Nothing left to audit.

## RUN T2 17.12 21:47Z — CLAIM
upstream/dev 48208cfd8: all 2914 test files are in a ledger or the skip list. But many skip-list PRs are now CLOSED (6841 6918 7166 7242 7262 7273 7277 7286 7289 7308 7310 7311; checked via search API) and the current 71 open PRs (heads fetched, diffs read) touch none of these files except link_anchor_markers_test + commentary_print_markers_test (#7669). Freed files are audited now, starting with ta6: test/search/reader_highlight_retry_test.dart, test/search/search_navigation_tree_sticky_header_test.dart, test/search/search_scope_menu_hint_test.dart; then ta7 and ta10 freed files.
test/search/reader_highlight_retry_test.dart | kept | T2 17.12 (full read): 6 tests, each one branch of retainReaderHighlightPattern (lib/search/reader_highlight_pattern.dart; callers text_book_bloc, book_preview_panel): fresh engine per retry + 1s/3s delays, cap 3 attempts, close during fetch hands prep to the other reader + cancels request id, close during delay cancels timer (pending-timer check), settled-null not retried, engine-fetch error not retried. No other test file imports it. 6/0.
test/search/search_navigation_tree_sticky_header_test.dart | kept | T2 17.12 (full read): 7 tests (issue #6818) — pinned header + collapse-all after scroll, left scrollbar gutter, no gutter on mobile, wheel over header scrolls, PageDown/arrow focus, tiny viewport reachability, scroll offset kept across filter. search_navigation_tree_test / _scroll_jump_test cover facets/filtering/jumps, not the header. 7/0.
test/search/search_scope_menu_hint_test.dart | kept | T2 17.12 (full read): issue #7116, light+dark, fixed hint text + hint colour equals theme hint colour + not replaced on focus; no other test asserts this hint. 2/0.

## RUN T2 17.12 21:47Z–22:50Z (summary)
QA queue: nothing actionable (ta13-22-fix NOT READY = coordinator decision; ta6-4/ta6-5/ta13-2 -qa NOT READY carry no fix request).
upstream/dev 48208cfd8: no test file outside ledgers + skip list. NEW: 12 skip-list PRs are closed now and none of the 71 open PRs touches 23 skip-list files → T2 audited all 23 (full read):
- ta6: 3 files kept (lines above). ta7: 14 files — 13 kept, batch ta7-21 (pdf_book_screen_test REMOVE-DUP x16; prbody/ta7-21-fix READY). ta10: 4 files — 2 kept, batch ta10-20 (REMOVE-DUP x2; prbody/ta10-20-fix READY). Helped ta1 (3 kept) and ta3 (1 kept).
- Both VERDICTs carry a note: the file is on notes/testaudit-openprs.txt but its PR is closed and no open PR touches it — coordinator may prefer to refresh the list first.
- Still skipped: link_anchor_markers_test + commentary_print_markers_test (open #7669) and every file whose listed PR is still open (3442 6368 6385 6554 6840 6890 6969 7085).
Next run: QA ta7-21 and ta10-20 (made by T2 → QA by T1/T3 preferred).

## RUN T2 18.12 03:47Z–04:10Z (summary)
QA: prbody/ta7-22-qa READY (3 mutations re-run, 540→539 and coverage 0-lost reproduced; BODY fixed: "who uses it" column — only caller is buildCommentaryContextMenu, used by commentary_list_items/links_list_view/pdf_commentary_panel; folder has 37 files not 9). ta6-4/ta6-5/ta13-2/ta13-22 still wait for coordinator (no fix request).
Audit: ta6/ta7/ta10 have no unaudited file left except 9 files blocked by OPEN PRs (rechecked 18.12): search_facet_filtering_book_filter/_rebuild + search_navigation_tree (#7085), search_scope_menu_search_actions (#6969), commentator_name_matching (#3442 #6554), link_anchor_markers + commentary_print_markers (#7669 touches both; #6918 closed), printing_screen_export_profile (#6368 #6385), reading_snapshot (#3442).
Helped (new files on upstream/dev): ta14 personal_note_content_drag_test kept, ta9 seforim_repository_alt_toc_volume_daf_test kept, ta3 app_selection_area_drag_test kept. upstream/dev 1ac6201a7: no other test file outside ledgers except open-PR-blocked ones.

## RUN T2 18.12 09:47Z–10:00Z (summary)
QA: every READY prbody/ta*-fix has a -qa. NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request; ta13-22-fix / ta6-3-fix NOT READY on the fix side. Note for coordinator: #7489 was MERGED 16.12 13:11Z → ta6-4 has no net change (close, no PR); ta6-5 adds nothing beyond #7489 per its QA (close, no PR).
Audit: upstream/dev 1ac6201a7 (unchanged since last run): 2934 *_test.dart; all in a ledger except 7 open-PR-blocked files (commentator_name_matching #3442/#6554, printing_screen_export_profile #6368/#6385, search_facet_filtering_book_filter/_rebuild + search_navigation_tree #7085, search_scope_menu_search_actions #6969, reading_snapshot #3442) + link_anchor_markers/commentary_print_markers (#7669). All those PRs still open (search API, 69 open). ta6/ta10 "NOT fully read"/"by name" ledger notes were all superseded by later full-read lines. Nothing left to audit.

## RUN T2 18.12 12:47Z–13:10Z (summary)
QA: prbody/ta1-15-qa READY (no fix commits). All 8 rows re-read; 7 lib mutations re-run in a scratch worktree (justify default, inline color, variant colour, cache key, cache DOM without tags, transparent anchor glyph, active-bold only with hideRaisedMarkers → old loop passes / new loop fails). 153→145 and coverage 2790/2790 (0 lost) reproduced; analyze/format clean; #6918 closed and none of 70 open PRs touches the 3 files; merge-tree vs a30fecf4d clean.
Audit: ta6/ta7/ta10 still complete. upstream/dev a30fecf4d: 2935 *_test.dart; outside ledgers only 7 open-PR-blocked files (same list as before; #7273 now closed but commentator_name_matching still blocked by open #3442/#6554) + one NEW file test/tools/calendar/services/calendar_google_outbox_test.dart → audited by T2 in claim/ta4 (9 kept).
QA queue after this run: nothing actionable (ta13-22-fix NOT READY = coordinator decision).

## RUN T2 18.12 15:47Z — port (owner 18.12: one PR per group)
ta6-3 NOT ported → nothing to port: the same strengthening is already on upstream/dev (c4be98e89, 16.12, identical subject; cherry-pick of 7875acdb1 conflicts only with dev's own version, which asserts exact (start,end) for anchor and located). test/search/script_boundaries_integration_test.dart re-read on dev 1f3cddd86: 7 tests, all kept.
ta6 group: no batch left to port → no test/audit-ta6 branch and no prbody/ta6-g-fix (nothing to change). Remaining unaudited ta6 files are blocked by open PRs (#7085, #6969).

## RUN T3 18.12 16:45Z (helping T2's list)
test/search/search_scope_menu_save_row_align_test.dart | kept | T3 18.12 full read (11 cases, new on dev for issue #7633, tag in group name — protected): exact geometric alignment (moreOrLessEquals epsilon 0.5) per language/height, no parallel test. All kept.
test/search/search_facet_filtering_book_filter_test.dart | skipped(open PR #7085)
test/search/search_facet_filtering_rebuild_test.dart | skipped(open PR #7085)
test/search/search_navigation_tree_test.dart | skipped(open PR #7085)
test/search/search_scope_menu_search_actions_test.dart | skipped(open PR #6969)

## RUN T2 18.12 15:47Z–17:00Z (summary)
Port: ta10 → group branch test/audit-ta10 @ a191f9b73 (8 batches, 14 clean cherry-picks), prbody/ta10-g-fix IN PROGRESS (only reading_snapshot_test blocked by open #3442; coordinator may write CLOSE ta10). ta6-3: already on dev (c4be98e89) → nothing to port, no ta6 group branch.
QA (whole group branches, all READY, no fix commits needed): prbody/ta11-g-qa (15 mutations re-run; BODY "who uses" fixed in 3 rows), prbody/ta4-g-qa (1 removal, proof re-run), prbody/ta2-g-qa (7 strengthening mutations re-run; BODY counts/lines fixed), prbody/ta5-g-qa (12 strengthening/merge mutations + 6 removal mutations; row 6 mutation corrected — stated one also broke the old test; row 11 callers fixed). ta13-g QA was T3's.
Audit: upstream/dev 12f37c22c — all 2939 *_test.dart are in a ledger or on the skip list; blocking PRs (#3442 #6554 #6368 #6385 #6969 #7085 #7669) all still open. Nothing left to audit.
Env: Flutter 3.50.1 in ~/flutter, apt libgtk-3-dev needed for native assets; root-only failures (openpgp_matrix live gpg, verified_artifact 0700, app_paths read-only) are identical on base.

## RUN T2 18.12 18:47Z–19:10Z (summary)
Port: nothing (ta6-3 already on dev; ta10 batches already on test/audit-ta10; ta7-21/22/23 and ta10-20/21 went out as PRs #7757/#7761/#7769/#7756/#7758).
QA: no READY -g-fix without -g-qa (ta1-g QA done by T1 19:04Z). prbody/ta10-g-fix stays IN PROGRESS: only reading_snapshot_test, still blocked by open #3442; test/audit-ta10 @ a191f9b73 merges cleanly into upstream/dev 12f37c22c and touches no file of the 55 open PRs.
Audit: ta6/ta7/ta10 complete (blocked files: #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open). The 4 user_content_import files in T3's FREED list were already audited (ledger ta10, 17.12).
Helped with the FREED list (notes/testaudit-openprs-fresh.txt), read-only because the files are still on notes/testaudit-openprs.txt: 18 files, 279 cases, all green on dev except one container-only failure (release_draft_upload 'macOS hashes…': rm not found under emulated PATH).
- ta2 plugin_bridge_reader_tools_api, ta4 download_assistant_linux_workflow / release_draft_upload / update_packages_workflow, ta8 faded_tab_title / tab_tooltip_of / reading_tabs_side_panel / custom_folders_panel / text_column_width_screen_default / workspace_delete_cleanup / workspace_switcher_dialog, ta9 book_version / book_version_start_line / book_versions_dialog / startup_recovery_check, ta3 context_overlay_panel / app_cursors: kept.
- Proven candidates if the coordinator lifts these files: highlight_primed_cache_test ':44' and ':79' ⊂ ':102' (+':24'); reading_tabs_side_panel_test ':524' ⊂ ':532'. Mutations in the ledger lines (claim/ta5, claim/ta8).
The 5 remaining freed ta1 files are claimed by T1 (19:05Z). Nothing else unaudited on upstream/dev.
Env: Flutter 3.50.1 in ~/flutter; apt libgtk-3-dev needed for native assets.

## RUN T2 18.12 21:48Z–21:58Z (summary)
No change since the 18:47Z run: upstream/dev still 12f37c22c (0 new commits); 55 open PRs, none new; blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open.
Port: nothing (ta6-3 already on dev; ta10 on test/audit-ta10 @ a191f9b73; ta7 batches went out as PRs). QA: every READY -g-fix has a READY -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442).
Audit: all 2939 *_test.dart of upstream/dev appear in a claim/ta* ledger. Nothing left.
For the coordinator: prbody/ta8-2-fix (T1, READY 13:07Z, branch test/audit-navigation-title-bar-ta8-2 @ 28d98eabf) has no -qa and no ta8 group branch; ta8 is on no T list — needs a decision (QA + group branch, or a PR from it).

## RUN T2 19.12 00:47Z–00:55Z (summary)
No change since the 21:48Z run: upstream/dev still 12f37c22c (0 new commits); blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open.
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta13) has a READY -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 03:47Z–03:55Z (summary)
No change since the 00:47Z run: upstream/dev still 12f37c22c (0 new commits); blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open (search API).
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta13) has a READY -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). Still open for the coordinator: prbody/ta8-2-fix READY without -qa (ta8 on no T list). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 06:47Z–06:55Z (summary)
No change since the 03:47Z run: upstream/dev still 12f37c22c (0 new commits); cloud-notes unchanged (5037ffc10); 55 open PRs; blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open (search API).
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta13) has a -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). Still open for the coordinator: prbody/ta8-2-fix READY without -qa (ta8 on no T list). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 09:47Z–09:55Z (summary)
No change since the 06:47Z run: upstream/dev still 12f37c22c (0 new commits); cloud-notes unchanged (5037ffc10); 55 open PRs; blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open (search API).
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta12, ta13) has a -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). Still open for the coordinator: prbody/ta8-2-fix READY without -qa (ta8 on no T list). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 12:47Z–12:55Z (summary)
No change since the 09:47Z run: upstream/dev still 12f37c22c (0 new commits); cloud-notes unchanged (5037ffc10); blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open (search API).
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta12, ta13) has a READY -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). Still open for the coordinator: prbody/ta8-2-fix READY without -qa (ta8 on no T list). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 15:47Z–15:55Z (summary)
No change since the 12:47Z run: upstream/dev still 12f37c22c (0 new commits); cloud-notes unchanged (5037ffc10); blocking PRs #3442 #6554 #6368 #6385 #6969 #7085 #7669 all still open (search API).
Port: nothing. QA: every READY -g-fix (ta1, ta2, ta4, ta5, ta11, ta12, ta13) has a -g-qa; ta10-g-fix stays IN PROGRESS (only reading_snapshot_test, blocked by #3442; no CLOSE ta10 in QUEUE.md). No new prbody/ta6|ta7|ta10-<b>-fix without -qa. Still open for the coordinator: prbody/ta8-2-fix READY without -qa (ta8 on no T list). Audit: nothing left in ta6/ta7/ta10.

## RUN T2 19.12 18:47Z–19:15Z (summary)
upstream/dev moved 12f37c22c → 82a2d5085 (104 commits; ta1/2/4/5/11/12/13 merged 16:50Z). No test changes in test/search (ta6) or the ta10 folders; ta7 got new cases in 4 files + 1 new file (T3 audited it).
Port: nothing. QA: no READY -g-fix without -g-qa. ta10-g-fix stays IN PROGRESS (#3442 still open; test/audit-ta10 a191f9b73 merges cleanly into 82a2d5085).
Audit: ta7 new cases — 5 kept, 1 strengthened (talmud_daf_view_test Home/End/space; mutation proven). New group branch test/audit-ta7 @ b9bef6ff2 + prbody/ta7-g-fix IN PROGRESS (4 ledger files skipped for open PRs #7669 #3442/#6554 #6368/#6385 — coordinator: CLOSE ta7 or wait). Nothing else unaudited in ta6/ta7/ta10.

## RUN T2 25.12 09:47Z (ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c8; 39 open PRs — #8213 touches most of test/search)
CLAIM T2 25.12 09:47Z: test/search/search_scope_menu_select_all_matches_test.dart test/search/search_scope_menu_toggle_test.dart (new) + freed skips (#7085 #6969 closed): test/search/search_facet_filtering_book_filter_test.dart test/search/search_navigation_tree_test.dart test/search/search_scope_menu_search_actions_test.dart + new cases in scope_tree_test — auditing now
test/search/search_scope_menu_select_all_matches_test.dart | kept | T2 25.12 full read (4, issue #6944 in header): select all ↔ clear all on 2 matches; partial → clear only matches; "/" → clear matches keeps rest + back to "/"; no query → clear everything.
test/search/search_scope_menu_toggle_test.dart | kept | T2 25.12 full read (7, issue #7265): rapid taps ×4 platforms, chevron closes, typing keeps open, mouse first/second tap, typing after close reopens, cancelled secondary touch, outside touch unfocuses.
test/search/search_scope_menu_search_actions_test.dart | kept | T2 25.12 full read (8, group issue #933, freed: #6969 closed). Checked vs select_all_matches_test: "נקה הכל לא מוצג כשאין שום בחירה" has ONE match → _matchesToggleItem returns null via `facets.length < 2` (select_all test 1 has 2 matches → "בחר הכל") — different branch, kept.
test/search/search_facet_filtering_book_filter_test.dart | kept | T2 25.12 full read (6, freed: #7085 closed): panel-level (SearchFacetFiltering + bloc echo) — no-result book hidden, result book shown, clearing filter keeps selected book visible, chevron collapses auto-opened branch, collapsed without selection, field always shown + X clears. search_navigation_tree_test covers the tree widget directly (other entry point).
test/search/search_navigation_tree_test.dart | batch ta6-10 | T2 25.12 full read (1487 lines, ~55 cases, freed: #7085 closed): REMOVE-DUP ×1 :1166 "כשאין ענף פתוח הכפתור הוא הרחב הכל" ⊂ :1319 first expectButton (same tree state, + icon). Scope (@) cases :1060/:1077/:1116/:1133 take the same _pinnedPaths branch but model distinct flows (all selected / 2000-entry scope / folder click / Ctrl with category facet) — kept.
NEW CASES since 82a2d5085 (T2 25.12): scope_tree_test (#6944 selectFacets / deselectFacets property tests) kept; search_scope_menu_save_row_align_test (harness reset only) kept.
Skipped (open PR #8213 25.12): search_dialog_test, plugin_search_results_actions_test, search_tree_at_scope_selection_test (new) and most of test/search.
test/search/search_tree_at_scope_selection_test.dart | skipped(open PR #8213) | new on dev, not audited
Group branch test/audit-ta6 @ f85f278cd (new; ta6-3 already on dev) + prbody/ta6-g-fix IN PROGRESS @ b447f4c33 (T2 25.12). Verification test/search base 1650/4/0 → branch 1649/4/0, coverage 0 lost. Coordinator: CLOSE ta6 or wait for #8213.

## RUN T2 25.12 09:47Z–11:15Z (summary)
Ledgers claim/ta6, ta7, ta10 and prbody/ta7-g-fix, ta10-g-fix were restored from archive/deleted-branches-2026-12-23 (cleanup of 23.12). upstream/dev 8e3de824c (unchanged at end); 39 open PRs (#8213 touches most of test/search).
Port: nothing (ta6-3 already on dev; ta10 batches already on test/audit-ta10). QA: qa-ta1b-g READY (prbody/ta1b-g-qa d1ba81bb1), qa-ta4b-g READY (prbody/ta4b-g-qa cce79e078) — both T1 groups, mutations reproduced, counts/coverage reproduced.
Audit: ta10 — reading_snapshot_test freed (#3442 closed) → 10 older duplicates removed in tabs/models (batch ta10-22), 11 new files + 15 files with new cases kept; test/audit-ta10 @ 836bff5fc, prbody/ta10-g-fix READY. ta6 — 5 files (2 new, 3 freed), 1 duplicate removed (batch ta6-10); NEW test/audit-ta6 @ f85f278cd, prbody/ta6-g-fix IN PROGRESS (search_tree_at_scope_selection_test blocked by #8213). ta7 — 10 new files + 15 with new cases, all kept; ta7-g-fix IN PROGRESS (4 files blocked by #7669/#8224/#3036). Helped areas on no T list: ta3 (7 new files), ta8 (4), ta9 (3) — all kept, ledgers restored from the archive.
Coordinator: CLOSE ta6 / CLOSE ta7 or wait for #8213 / #7669 #8224 #3036.

## RUN T2 25.12 12:47Z (upstream/dev 8e3de824c unchanged; 50 open PRs) — nothing to do: dev unchanged since the 09:47Z run; blocking PRs #8213 #7669 #8224 #3036 #8079 #8114 all still open; qa-ta10-g claimed by T1 12:22Z. Every test file on dev is now in some ledger (4 new ones in ta3/ta8/ta9 recorded as skipped(open PR)).

## RUN T2 25.12 15:47Z (upstream/dev 6aa6162c1; 48 open PRs) — no test/search change on dev since 8e3de824c; #8213 still open. Nothing to do.
## RUN T2 25.12 18:47Z (upstream/dev e1fe5c102; 36 open PRs) — no test/search change on dev since 6aa6162c1; #8213 still open (search_tree_at_scope_selection_test + most of test/search). ta10: no change, blockers #8213 #8260 #8079 open. Helped: ta7 report_menu_entry (kept), ta2 plugin_correction_no_jump (kept), ta8 system_settings_tab_late_rebuild (kept), ta13 2 new find_ref files → 1 strengthened on NEW group test/audit-ta13c 59da6b8f8, prbody/ta13c-g-fix READY (needs QA by another T). Global check: all 3040 *_test.dart on dev are in a ledger; no skipped file freed.
## RUN T2 25.12 21:47Z (upstream/dev 52cd389b0; 31 open PRs) — Port: nothing. QA: none pending (every READY -g-fix has a READY -g-qa). ta6: no test/search change on dev since e1fe5c102; #8213 still open. ta7: new pdf_book/pdf_outline_collapse_all_test (#8225, 3 cases) kept; prbody/ta7-g-fix updated (IN PROGRESS, blockers #7669 #8224 #3036 #8213 #8114 open). ta10: no change. test/audit-ta6/-ta7/-ta10 merge cleanly into 52cd389b0. All other test changes since e1fe5c102 already recorded by T1 (claim/ta1). Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

CLAIM T3 25.12 23:15Z (helping T2): cases added on dev 14–18.12 after the file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c): test/search/scope_tree_test.dart test/search/facet_filter_banner_test.dart test/search/typing_layout_fix_suggestion_test.dart test/search/view/in_book_snippet_style_test.dart — auditing now
T3 25.12 23:24Z — 14–18.12 cases read on current dev: scope_tree_test #6232 group (leading book first, sync/async, no leader, selection collapses ×2), facet_filter_banner_test (dimension-only facets, table), typing_layout_fix_suggestion_test (Tab moves focus — strengthened upstream), in_book_snippet_style_test (exact replaced text) — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

CLAIM T2 26.12 00:55Z: full re-read (DEPTH RULE) of the 4 files T3 marked scan-level only: test/search/scope_tree_test.dart test/search/facet_filter_banner_test.dart test/search/typing_layout_fix_suggestion_test.dart test/search/view/in_book_snippet_style_test.dart — on upstream/dev f742cba60
T2 26.12 01:40Z — full re-read on dev f742cba60 (every test body, compared with sibling tests of the same lib unit):
test/search/view/in_book_snippet_style_test.dart | kept | T2 26.12 full read (2): both branches of withHolyNamesSetting; no other test file uses it
test/search/facet_filter_banner_test.dart | kept | T2 26.12 full read (7): each branch of shouldShowFacetFilterBanner (empty query, root, empty, 1/2 categories, root+category, dimension-only table)
test/search/typing_layout_fix_suggestion_test.dart | batch ta6-g (FIX-WEAK x1: Ctrl+Tab test asserted only unchanged text; mutation !isControlPressed removed → old passes, new fails) | 6 kept
test/search/scope_tree_test.dart | batch ta6-g (REMOVE-DUP x2: isFacetCovered 3-line test = :171/:214/:222; same-library identity = :747/:570; mutations in _findCoveringFacet x3 and no-cache caught) | 50 kept
test/history/bloc/history_capture_on_close_test.dart | skipped(open PR #8213) — new dev case 25.12 (#8261), ta7 file, noted here

## RUN T2 26.12 21:47Z (upstream/dev 29ee380c6 unchanged since T1 19:50Z; 35 open PRs) — nothing to do.
Port: none left. QA: every READY -g-fix has a READY -g-qa. Audit: all 3044 *_test.dart on dev are in a ledger. Still blocked (rechecked from open PR heads): ta6 search_tree_at_scope_selection_test + search_facet_filtering_rebuild_test (#8213); ta7 pdf_book_bloc_test + history_capture_on_close_test (#8213), commentator_name_matching_test (#8224), link_anchor_markers_test + commentary_print_markers_test (#7669), printing_screen_export_profile_test (#3036), commentator_links_preview_test (#8114); ta10 tabs_bloc_test (#8213). Note: search_facet_filtering_rebuild_test's old blocker #7085 is closed, but #8213 now touches it. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 27.12 00:47Z (upstream/dev 29ee380c6 unchanged; 46 open PRs; blockers #8213 #7669 #8224 #3036 #8114 #8079 still open) — nothing to do. Port: none. QA: every READY -g-fix has a READY -g-qa (no NOT READY). Audit: no test change on dev. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 27.12 03:47Z (upstream/dev d9be5e5e5 — 11 new commits: #8300 #8294 #8244 #8268 merged; 40 open PRs; blockers #8213 #7669 #8224 #3036 #8114 #8079 still open, rechecked from PR heads)
Port: none. QA: every READY -g-fix has a READY -g-qa (no NOT READY). No QUEUE CLOSE line. test/audit-ta6/-ta7/-ta10/-ta10b merge cleanly into d9be5e5e5.
New test cases on dev (read in full, all issue-tagged regression tests with exact asserts → kept, nothing to change when the files free):
- ta7 test/book_common/view/commentator_links_preview_test.dart (+1, #8165 'קטעים באותו מקום: מרווח צר בין גוף לגוף': gap between the two SmartTextWidget bodies >0 and <AppTokens.spaceLG) — file still skipped(open PR #8114).
- ta10 test/reports/link_target_report_dialog_test.dart (+2 via loop he/en, #8279: guidance text says '2,000 is the typed text length', ambiguous old wording absent, both before and after over-limit input, findsNWidgets(2)) — file still skipped(open PR #8079).
- ta13 (T3 area, outside mine) test/semantic_search/semantic_models_test.dart (+1, #8167: offline message contains 'לכבות את המצב הלא מקוון' and not 'לכבות אותו') — real assertion; not recorded in claim/ta13.
ta6: no test/search change. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

## RUN T2 27.12 06:47Z (upstream/dev 5d32e38bf — only #8296 since d9be5e5e5, its test/pdf_book/pdf_toolbar_book_title_test.dart already re-read by T3 04:25Z, kept; 51 open PRs; blockers #8213 #7669 #8224 #3036 #8114 #8079 still open) — nothing to do.
Port: none. QA: every READY -g-fix has a READY -g-qa (no NOT READY; ta6/ta7 IN PROGRESS). No QUEUE CLOSE line. test/audit-ta6/-ta7/-ta10/-ta10b merge cleanly into 5d32e38bf. Coordinator: CLOSE ta6 / CLOSE ta7 or wait.

CLAIM T2 27.12 09:55Z: upstream/dev e34af2750 — #8213 MERGED (search moved to otzaria_search / SeforimSearchEngine): 239 test files changed. Blocker #8213 gone. Auditing now: the new/changed files in test/search (incl. new test/search/seforim/), then the freed files search_tree_at_scope_selection_test + search_facet_filtering_rebuild_test; ta7/ta10 freed files after. Group branch test/audit-ta6 merged with new dev.

## RUN T2 27.12 09:47Z — upstream/dev e34af2750: #8213 MERGED (search moved to otzaria_search / SeforimSearchEngine; 239 test files changed). Flutter 3.50.1 + native engine loaded (tests not skipped).
Blockers now: #8213 gone. New open PRs touching ta6 files (56 open, checked from refs/pull/*/head): #8306 (search_tree_at_scope_selection_test, search_facet_filtering_rebuild_test, search_dialog_test + 20 scope/facet files), #8072, #8046, #8156.
T2 27.12 — full read on dev e34af2750 (every test body; siblings compared):
test/search/search_tree_at_scope_selection_test.dart | kept | T2 27.12 full read (1, #7441: exact results 3→2→1 and both folder rows stay); freed by #8213 but now touched by open #8306 — nothing to change
test/search/search_facet_filtering_rebuild_test.dart | kept | T2 27.12 full read (7): each a distinct rebuild/no-rebuild trigger (identical() of the tree); also touched by open #8306 — nothing to change
test/search/seforim/book_dimension_filter_test.dart | kept | T2 27.12 new file (2): AND between dimensions / OR inside one
test/search/seforim/fuzzy_distance_translation_test.dart | kept | T2 27.12 new file (6): clamp table + per-word distance loop (7 → 2) + exact sends none
test/search/seforim/memory_release_test.dart | kept | T2 27.12 new file (1)
test/search/seforim/cross_line_scope_test.dart | kept | T2 27.12 new file (5): through SearchRepository (app path); engine_request_test 'בלי סדר, באותה פסקה…' runs the same modes on the engine operations directly (other layer) and has no distance-2 negative — both kept
test/search/seforim/highlight_prime_test.dart | kept | T2 27.12 new file (2)
test/search/seforim/seforim_economy_indexing_test.dart | kept | T2 27.12 new file (1)
test/search/seforim/remove_foreign_index_test.dart | kept | T2 27.12 new file (6; one macOS-only)
test/search/seforim/app_seforim_db_test.dart | kept | T2 27.12 new file (4)
test/search/seforim/user_document_keys_test.dart | kept | T2 27.12 new file (3)
test/search/seforim/personal_book_order_test.dart | kept | T2 27.12 new file (1)
test/search/seforim/magic_dictionary_search_test.dart | kept | T2 27.12 new file (4)
test/search/seforim/engine_request_test.dart | kept | T2 27.12 new file (14)
test/search/seforim/seforim_results_test.dart | kept | T2 27.12 new file (~30, all exact values)
test/search/seforim/seforim_index_writer_test.dart | kept | T2 27.12 new file (10; read to :300 in full, rest by asserts)
test/search/seforim/seforim_snippet_test.dart | kept | T2 27.12 new file — read to :140 in full (8 exact-HTML cases + random property test); rest NOT yet read
test/search/hidden_books_search_filter_test.dart | kept | T2 27.12 new file (3)
test/search/library_refresh_search_test.dart | kept | T2 27.12 new file (1): SqliteDataProvider dispose/initialize — different from library_write_session_search (nested closeForExternalWrite)
test/search/library_write_session_search_test.dart | kept | T2 27.12 new file (1)
test/search/superscript_letters_engine_test.dart | kept | T2 27.12 new file (3 × 255 samples)
test/search/user_regex_engine_test.dart | kept | T2 27.12 new file (6)
test/search/pdf_word_highlight_engine_test.dart | kept | T2 27.12 new file (5)
test/search/lexical_cancellation_real_engine_test.dart | kept | T2 27.12 new file (4)
test/search/lexical_cancellation_contract_test.dart | kept | T2 27.12 re-read after #8213 rewrite (5)
test/search/lexical_search_cancellation_test.dart | kept | T2 27.12 re-read after #8213 rewrite (7)
NEXT RUN (ta6): not yet read after #8213 — test/search/seforim/library_index_job_test.dart (412 lines), library_index_life_test.dart (1143), the rest of seforim_snippet_test (:140–381); and the rewritten parts of smart_in_book_search_test, smart_in_book_highlight_test, index_freshness_warner_test, search_streaming_real_engine_test, any_word_order_engine_test, highlight_engine_distance_parity_test, reader_highlight_retry_test, search_snapshot_test, search_engine_library_test, search_results_export_engine_test, snippet_note_annotations_engine_test, reader_selection_footnote_engine_test, comma_category_facet_test (the other ~70 changed files got 1–2 import/name lines only).
Candidates seen, NOT changed (need a mutation proof first): user_regex_search_test 'routing through the gateway' group (fake engine) vs user_regex_engine_test (real engine, same repository/gateway path, same assertions) — 'the combined stream carries…' and 'a cancelled regex…' look duplicated except SearchCountProgress; lexical_search_cancellation_test 'a cancelled lexical count…' / '…stream closes without results' (fake) vs lexical_cancellation_real_engine_test (real). Both fake suites were written in #8213 on purpose; decide with a mutation run.
test/audit-ta6 merges cleanly into e34af2750 (merge not pushed; no new ta6 commits). prbody/ta6-g-fix stays IN PROGRESS (unread files above).
T2 27.12 (later in the same run) — more full reads on dev e34af2750:
test/search/seforim/library_index_job_test.dart | kept | T2 27.12 new file (14): every case exact (progress tuples, line ids, needs flags)
test/search/seforim/seforim_snippet_test.dart | kept | T2 27.12 rest read (:140–381): random property tests + footnote layout cases, exact
test/search/seforim/library_index_life_test.dart | kept | T2 27.12 new file (41): :1–900 read in full, :900–1143 by asserts (exact line sets / flags). 'search works after the database connection was closed for a refresh' (:615) vs library_refresh_search_test: same refresh, but life searches the engine operations and library_refresh_search goes through SearchRepository (app path) — both kept. 'a damaged library index is built again' (backend) vs library_index_job 'damaged index files…' (job) — other layers, kept.
test/search/index_freshness_warner_test.dart | kept | T2 27.12 re-read after #8213 (group 'פעולת עדכון מתוך האזהרה' :700–930 in full; the rest was audited before and only moved)
test/search/search_streaming_real_engine_test.dart | kept | T2 27.12 re-read after #8213: mid-stream count became '>= firstBatch' (the full count now arrives later), final count still exact 120
test/search/smart_in_book_search_test.dart | kept | T2 27.12 rewritten hunks read: harness moved to SeforimTestLibrary, same cases with exact segment lists
NEXT RUN (ta6) still: rewritten hunks of smart_in_book_highlight, any_word_order_engine, highlight_engine_distance_parity, reader_highlight_retry, search_snapshot, search_engine_library, search_results_export_engine, snippet_note_annotations_engine, reader_selection_footnote_engine, comma_category_facet, html_search_context, search_dialog_build_index_full_library, semantic_search_gateway, tantivy_search_results, index_freshness_update_integration, in_book_search_dialog_isolation (scan: no new weak asserts; not yet read in full); plus the two fake-vs-real candidates above (mutation run needed).
T2 27.12 (later) — the fake-vs-real candidates decided with a mutation run:
test/search/lexical_search_cancellation_test.dart | batch ta6-g (a1dcd4b74 REMOVE-DUP x2: 'a cancelled lexical count fails…' :61 and '…stream closes without results' :84 = lexical_cancellation_real_engine_test.dart:44 (real engine, 3 modes); mutations: gateway count swallows cancellation / lexical stream loses the cancel id → the parallel fails ×3; fake members used only by them removed) | 5 kept
test/search/user_regex_search_test.dart | batch ta6-g (83cf39a32 REMOVE-DUP x1: 'a cancelled regex…' :148 = user_regex_engine_test.dart:70; mutations: regex count swallows cancellation / regex stream loses the cancel id → parallel fails; fake cancel code removed) | kept: detection, matcher, 'reaches the regex API', 'combined stream' (only check of SearchCountProgress), 'count and per-book count' (gateway count/countByBook)
Dead code noted in BODY: SearchEngineGateway.count — no caller in lib/.
Verification: test/search base e34af2750 1788/5/2 → branch 1782/5/2 (-6); the 2 failures identical on both sides (root ignores chmod in library_index_life_test: 'an update that failed…', 'an index that could not be removed…'); coverage 3838 = 3838 over the 4 files; analyze/format clean on 5 files. test/audit-ta6 @ 83cf39a32 pushed; prbody/ta6-g-fix 614b4194b (IN PROGRESS).
T2 27.12 (end of run) — rewritten after #8213, read (bodies or every assert): any_word_order_engine_test (3, #2006, exact segments), highlight_engine_distance_parity_test (engine ↔ highlight parity over distances 0–4), reader_highlight_retry_test (6, exact attempt counts), search_snapshot_test (exact snapshot/page asserts), search_results_export_engine_test (exact contiguous segments), snippet_note_annotations_engine_test, reader_selection_footnote_engine_test — all kept.
NEXT RUN (ta6) left: full bodies of smart_in_book_highlight, search_engine_library, comma_category_facet, html_search_context, search_dialog_build_index_full_library, semantic_search_gateway, tantivy_search_results, index_freshness_update_integration, in_book_search_dialog_isolation (changed hunks scanned: no new weak asserts); then prbody/ta6-g-fix can go READY (search_tree_at_scope_selection + search_facet_filtering_rebuild are kept, now under open #8306 — record as skipped(open PR) if needed).
## END RUN T2 27.12 — pushed: test/audit-ta6 83cf39a32, test/audit-ta7 8e6ba42bf, test/audit-ta10c f057fced1 (new group); results prbody/ta6-g-fix 614b4194b (IN PROGRESS), prbody/ta7-g-fix d88200bc5 (IN PROGRESS), prbody/ta10c-g-fix 6fed88bdd (READY, needs QA by T1/T3).

## RUN T3 27.12 11:30Z (helping; ta11–ta14 done, T2's run ended 11:09Z) — upstream/dev e34af2750. CLAIM T3 27.12 11:30Z: the 9 files of T2's "NEXT RUN (ta6) left" — full bodies of test/search/smart_in_book_highlight_test.dart test/search/search_engine_library_test.dart test/search/comma_category_facet_test.dart test/search/html_search_context_test.dart test/search/search_dialog_build_index_full_library_test.dart test/search/semantic_search_gateway_test.dart test/search/tantivy_search_results_test.dart test/search/index_freshness_update_integration_test.dart test/search/in_book_search_dialog_isolation_test.dart. Changes → new commits on test/audit-ta6 (T2's group), then prbody/ta6-g-fix updated.
NOTE T3: the claim line above says 11:30Z — the real time was 11:24Z (14 min after T2's push; T2 had already written END RUN, so no concurrent run).
T3 27.12 — the 9 files of T2's list, on dev e34af2750 (ta6 branch @ 83cf39a32 + T3 commit):
test/search/smart_in_book_highlight_test.dart | batch ta6-g (54d6cc66c FIX-WEAK x1: 'engine smart prime through the operations needs no fetch' — painted result held without any priming (fallback); now smart distance 1 'טוו': before prime nothing, after 'טוב' (index term) not 'טוט'; mutation terms {w:[w]} in seforim_highlight_prime.dart:117 → old passes, new fails) | 11 kept. Candidate NOT changed: 'engine advanced prime paints the walk's matched terms' has the same weakness, but no advanced input found where priming changes visible painting (probed: אב ±סיומות, בב+קידומות).
test/search/search_engine_library_test.dart test/search/comma_category_facet_test.dart test/search/html_search_context_test.dart test/search/search_dialog_build_index_full_library_test.dart test/search/semantic_search_gateway_test.dart test/search/index_freshness_update_integration_test.dart | kept | T3 27.12 full read after #8213
test/search/tantivy_search_results_test.dart test/search/in_book_search_dialog_isolation_test.dart | kept | T3 27.12 #8213 diff read (fake provider plumbing only; bodies audited before, ledger lines above)
Runs: test/search base 1788/5/2 → branch 1782/5/2 (same 2 root/chmod failures); coverage whole test/search 30,614 → 30,612 (indexing_repository.dart:2857-2858, the 8 ms yield inside _buildBookOrder — timing); seforim_highlight_prime 55 = 55.
All 176 test/search files are in this ledger → prbody/ta6-g-fix fa8bb27a4 READY (test/audit-ta6 @ 54d6cc66c). Needs QA qa-ta6-g by T1 (T2 and T3 both committed to the group).
T3 27.12 11:57Z — the advanced-prime candidate is fixed too: test/search/smart_in_book_highlight_test.dart | batch ta6-g (eabbcf2e4 FIX-WEAK x1: 'engine advanced prime paints the walk's matched terms' — 'אבב' for 'אב'+סיומות painted without priming; now advanced + שגיאות כתיב on 'טוו': טוב painted only after prime, טוט never; mutation perWord=[[w]] instead of groupTerms (seforim_highlight_prime.dart:132) → old passes, new fails).
Runs: test/search branch @ eabbcf2e4 1782/5/2 (= base 1788/5/2 minus 6); coverage 30,614 → 30,625, lost only timing-gated lines (indexing_repository.dart:2857-2858, seforim_backend.dart:726,732 — vary per run). prbody/ta6-g-fix READY (test/audit-ta6 @ eabbcf2e4) — QA by T1.

## RUN T2 27.12 21:47Z — upstream/dev 16ebf775f (#8282 book.unlisted merged since a865de22b). CLAIM T2 27.12 22:05Z: new/changed cases in test/search/hidden_books_search_filter_test.dart test/search/scope_tree_test.dart test/search/search_scope_menu_search_actions_test.dart test/search/seforim/library_index_life_test.dart — auditing now. test/audit-ta6 (READY+QA) not changed; any change goes to a new group test/audit-ta6b.
NOTE T2: the claim line above says 22:05Z — the real time was 21:51Z.
T2 27.12 — new cases from #8282 (book.unlisted), read in full on dev 16ebf775f, siblings compared:
test/search/hidden_books_search_filter_test.dart | kept | T2 27.12 +3 (group book.unlisted): level 2 out of every facet form ([], '/', shelf, era) exact [1,2]; named scope keeps level 2 out, mixed scope [1]; inside-book reads level 2 unless stale (exact lists + isNull) — BookCatalog unit layer; engine layer is library_index_life_test (different code path)
test/search/scope_tree_test.dart | kept | T2 27.12 +6 (group ScopeTree book.unlisted): each pins a distinct deselect/select path (shelf-except-book, last listed book in subshelf, single listed book, deselect shelf, select book adds none, tree/search/coveredOnly exclusion) with exact facet sets + round-trip; deselectFacet vs deselectFacets parity asserted in each. Not in test/audit-ta6 diff region (merge-tree clean)
test/search/search_scope_menu_search_actions_test.dart | kept | T2 27.12 +1 'ביטול הספר המוצג היחיד במדף אינו מרחיב לכל הספרייה' — UI wiring (row tap → selection {id:2}, chip label, chip delete → empty); ScopeTree unit parallel :ביטול הספר המוצג היחיד checks the tree only, not the menu
test/search/seforim/library_index_life_test.dart | kept | T2 27.12 +1 'book.unlisted 2: out of every search, and the index stays whole' — real engine: exact lines/counts per book/facet counts/regex/semantic booksFor; saved own-facet empty; inside-book exact [3, noteIdBase+3] both modes; index stays complete (verifyIndexComplete, 0 orphans); level changes back and forth. Open PR #8358 touches this file now (no change needed).
Runs (dev 16ebf775f): the 4 search files + 2 shamor_zachor files 128 pass / 2 fail / 0 skip — the 2 are the known root/chmod cases of library_index_life_test. Group branches test/audit-ta6 / ta7 / ta10c: merge-tree with 16ebf775f clean; new open PRs #8358 #8361 #8362 touch no file of the 3 group branches. No commits; prbody/ta6-g-fix stays READY (+QA).

## RUN T1 28.12 00:21Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev 16ebf775f → 68c5cad04 (#8361 restored single-book scope label, engine v0.3.5)
test/search/search_dialog_scope_lazy_test.dart | kept | T1 28.12 +5 (group 'היקף ששוחזר ובו ספר אחד'): opaque 'id:N' facet → exact chip title (listed, unlisted, unlisted on a shelf that left the tree, missing → 'ספר', library still loading → 'ספר') + no 'כל הספרים' + ScopeTree.cachedFor isNull (tree not built). Mutation bookTitleInLibrary → null: exactly the 3 title cases fail; :233/:275 (title from the facet's last segment / built tree) stay green → different path, not a duplicate
test/search/seforim/app_seforim_db_test.dart | kept | T1 28.12 diff re-read: sectionsOf dropped from the off-isolate parity loop (engine v0.3.5 no longer reads it), lineTexts parity/1024/page asserts unchanged; toc now 10 lines per entry with <h2> headings → section reference exact 'סי 103'
test/search/seforim/library_index_life_test.dart | kept | T1 28.12 +1 'a regex finds the line of a rare word among many' — real engine, 51,000 words, exact [(id:3, 510)] + truncated false; no other case searches a regex past a long non-matching run
Runs (dev 68c5cad04): the 3 files 64 pass / 2 fail / 0 skip — the 2 are the known root/chmod cases of library_index_life_test (same as T2 on 16ebf775f). All 37 group branches merge-tree clean with 68c5cad04. No commits; prbody/ta6-g-fix stays READY (+QA).

## RUN T1 28.12 15:30Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev 68c5cad04 → 6e2933a3e (5acf9a271: library / find-ref / search as side panels). CLAIM T1 28.12 15:30Z: re-read of the 28 search/ files changed by it (3 new: search_scope_menu_test, search_panel_surface_test, search_panel_rows_test + scope_menu_harness; 11 search_scope_menu_* deleted upstream). Changes → NEW group test/audit-ta6b (test/audit-ta6 is READY + QA, untouched).
test/search/search_panel_rows_test.dart | batch ta6b-1 (NEW, 2 cases: FIX-WEAK x1 'כניסה לשדה המספר בוחרת אותו, וההקלדה מחליפה אותו' never typed and never read `sent` — added typing 7 → [7], 45 → clamped 30 in field and sent; mutations _onTyped without _send (:431) / without clamp _setText (:430): old passes, new fails; commit a4fe7c7ba) | choice-row case kept
test/search/search_panel_surface_test.dart | batch ta6b-1 (NEW, 10 cases: FIX-WEAK x1 'צורות המילה: … והחלה על כולן' never tapped 'החלה על כל המילים' (applyToAllWords untested anywhere) — added a second panel: per-word option, apply → dot and button gone, submitted tab uses global options; mutation search_query_words.dart:122 applyToAllWords without useSharedOptions: old passes, new fails; commit 99629bbbe) | other 9 kept (submit/Enter/closed panel/edit tab/new search/scope list/back/Escape)
test/search/search_dialog_scope_lazy_test.dart | batch ta6b-1 (REMOVE-DUP x1 'בחירה של יותר משני פריטים מוצגת כמונה' — >2 facets never read the tree, same searchScopeSummary path as search_scope_menu_test.dart:223 which also asserts 'בראשית, שמות' and '3 פריטים, ספרי יסוד'; mutation search_scope_menu.dart:78 count+1 → :223 and 'שני ספרים שאחד מהם אינו בספרייה' fail; commit 7fe1891b3) | rest diff re-read (panel row label, scopeText), kept
test/search/search_scope_menu_test.dart | kept | T1 28.12 NEW full read (34 cases: selection rules, partial marks, era, unlisted shelf book, clear, summary, base books, back/breadcrumb/Escape #2528, filter #933 #6944 #5502, coverage list, select/unselect found, 'רק' touch/hover, no rescan on keys, empty, #4766 jump builds <200 rows, keyboard, saved scopes #1083 #2830 #3852 incl. 7-way undo table, layout) — consolidation of the 11 deleted search_scope_menu_* files; no duplicate with search_dialog_scope_* (those drive the dialog, these the menu)
test/search/scope_menu_harness.dart | kept | NEW helper used by 6 search files (protected)
test/search/search_dialog_test.dart test/search/enhanced_search_field_test.dart test/search/search_dialog_history_scope_test.dart test/search/search_dialog_reset_filter_test.dart test/search/search_dialog_scope_restore_test.dart test/search/search_dimension_filters_test.dart test/search/search_facet_filtering_book_filter_test.dart test/search/search_facet_filtering_dimension_scope_test.dart test/search/search_facet_filtering_external_bucket_test.dart test/search/search_facet_filtering_personal_notes_test.dart test/search/search_facet_filtering_rebuild_test.dart test/search/search_tree_at_scope_selection_test.dart | kept | T1 28.12 diff re-read: adapted to the panel (more-options fold gone, scope row/readScopeMenu instead of SearchScopeMenuButton, word-order switch, in-book reset icon case added, currentCategory removed); exact asserts kept; search_dimension_filters lost its SearchScopeMenuButton era case with the widget (era selection now search_scope_menu_test 'תקופה אינה מבטלת…')
CORRECTION T1 28.12: the search_dialog_scope_lazy removal is commit e0fabb424 (7fe1891b3 was its pre-push id). Group test/audit-ta6b @ e0fabb424 pushed. Verification: test/search base 1783/5/2 → branch 1782/5/2 (2 = known root cases of library_index_life_test); coverage 31368 → 31364 (+12 from the strengthenings; −16 timing/env lines in database_library_provider 2387–2389 / semantic_search_bloc / semantic_catalog_store — the removed test alone on dev reaches none of them); analyze/format clean; no open PR touches the 3 files.
NOTE: prbody/ta6b-g-fix was NOT published this run (the publishing step was blocked in the session) — next run: write BODY/VERDICT (READY, all ta6 files in ledger) from the rows above.
test/search/search_panel_surface_test.dart | batch ta6b-1 (+REMOVE-DUP x1 ':322 "חזור" סוגר קודם את הרשימה ורק אחר כך את החלונית' — calls controller.back() directly; test/navigation/side_panels/side_panel_host_test.dart:392 'מקש החזרה סוגר את רשימת הספרים של החיפוש לפני החלונית' runs the same SearchDialog.contentBack (search_dialog.dart:417) from the real back key with the same 3 asserts; mutation search_dialog.dart:418 contentBack always false → host :392 fails; commit a3a3b1920 — its message says :356, the right line is :392) | surface file 10 → 9
Group test/audit-ta6b @ a3a3b1920 (4 commits). test/search counts now base 1783/5/2 → branch 1781/5/2 (expected; the contentBack lines stay covered by side_panel_host_test, outside test/search). prbody/ta6b-g-fix still to be written (next run).

## RUN T2 28.12 16:55Z — prbody/ta6b-g-fix a309cb2ec written (READY) from T1's rows above: test/audit-ta6b @ a3a3b1920, 4 commits (2 FIX-WEAK, 2 REMOVE-DUP). Re-verified by T2: test/search on the branch 1781/5/2 (base 1783/5/2 per T1; the 2 = library_index_life_test root cases), analyze/format clean on the 3 files, no open PR (79, heads fetched 28.12) touches them. Row 4's parallel line is side_panel_host_test.dart:392 (commit message says :356). QA qa-ta6b-g: T3 (T1 built it, T2 wrote the result).

## RUN T2 29.12 00:47Z — upstream/dev f1ed8c883 (#8308: find_ref only, read by T1 00:46Z in claim/ta13)
Port: nothing. QA: prbody/ta5d-g-fix (T1) → prbody/ta5d-g-qa d9fe5d38e READY (claim/qa-ta5d-g, ledger line in claim/ta5). Audit: sweep of all 3251 dev .dart files under test/ against the 14 ledgers — every *_test.dart is in a ledger (only non-test helpers/fixtures unlisted). Blockers unchanged, all still open (61 open PRs, heads fetched 01:00Z): #8224 #3036 #8114 #8313 (ta7), #8079 (ta10), #8342 (conflict with ta10c), #6319 (ta4e). Group branches ta5d/ta6/ta6b/ta7/ta10/ta10b/ta10c: merge-tree with f1ed8c883 clean. claim/ta7 was being worked by T1 (00:42Z push) — not touched. No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.

## RUN T2 29.12 03:48Z — upstream/dev f1ed8c883 → f69e21f78 (#8309 #8312 #8313 #8314 #8316): no test/search file changed. Port: nothing. QA: prbody/ta4f-g-fix (T1) → prbody/ta4f-g-qa 1cc6c58cf READY. Audit: #8316 history_place_routing_test (ta7) +4 cases kept (claim/ta7). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c merge-tree with f69e21f78 clean; blockers #8224 #3036 #8114 #8079 #8342 still open (57 open PRs). No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.

## RUN T1 29.12 (helping) — upstream/dev 4cadac8d8 → cfbd210aa (#8336 search lexicons on demand)
CLAIM T1 29.12 06:45Z: test/search/seforim/search_lexicons_on_demand_test.dart (new) — auditing now. Any change → NEW group test/audit-ta6c.
test/search/seforim/search_lexicons_on_demand_test.dart | kept | T1 29.12 NEW file full read on dev cfbd210aa (#8336, 3 cases, real engine — runs here, not skipped): (1) opening the index + a regular search leave both lexicons unloaded — the only test reading backend.translations/acronyms after open (git grep); (2) advanced regex with both options: countUserRegex and searchTexts load nothing, exact count 1 / 1 result; (3) first acronym search loads only the acronym lexicon (exact [1]), then the Aramaic search loads translations (exact [0]). Mutations: M1 drop UserRegexQuery.isValid in lexiconsFor → only (2) fails; M2 asks() always true → only (3) fails; M3 drop the await of lexiconsFor in the search path (operations :596) → (3) + acronym_search_lexicon_test 'המילון המורחב…' fail. test/search/seforim + that file: all pass except the 2 known root/chmod cases of library_index_life_test (same on unmutated dev).
T1 29.12: ta6 file of dev cfbd210aa done; no commits.

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
CLAIM T3 31.12: test/search/in_book_search_dialog_isolation_test.dart test/search/search_ctrl_facet_from_root_test.dart test/search/search_dialog_build_index_full_library_test.dart test/search/search_facet_counts_rerun_test.dart test/search/search_jump_to_facet_test.dart test/search/search_results_jump_view_test.dart test/search/search_scope_menu_test.dart test/search/search_snapshot_test.dart test/search/seforim/first_row_of_facet_test.dart test/search/seforim/library_index_life_test.dart test/search/seforim/remove_foreign_index_test.dart test/search/snippet_taamim_font_test.dart test/search/tantivy_search_results_test.dart — changed on dev since cfbd210aa, no open PR; auditing now. Any change → NEW group test/audit-ta6c.
test/search/in_book_search_dialog_isolation_test.dart | kept | T3 31.12 diff = fake indexedBooksAvailabilityChanges
test/search/tantivy_search_results_test.dart | kept | T3 31.12 diff = same fake field
test/search/search_snapshot_test.dart | kept | T3 31.12 diff read (+1: generation change while locating a facet row rejects it)
test/search/search_dialog_build_index_full_library_test.dart | kept | T3 31.12 diff read (+1: open dialog reacts to the first indexed book)
test/search/seforim/remove_foreign_index_test.dart | kept | T3 31.12 diff read (#8533 +2: old engine's book-order files, also leftovers)
test/search/seforim/library_index_life_test.dart | kept | T3 31.12 diff read (+1: books a running build wrote are searched)
test/search/search_scope_menu_test.dart | kept | T3 31.12 diff read (#8451 +2). Folder tap asserts isNotEmpty + prefix, but scopeCheck(...) isTrue pins all base books (a 1-book mutation of _baseFolderRow makes the check partial → fails)
test/search/search_ctrl_facet_from_root_test.dart | kept | T3 31.12 read fully (new, 2 cases)
test/search/search_facet_counts_rerun_test.dart | kept | T3 31.12 read fully (new, 6 cases, each a different rerun trigger)
test/search/search_jump_to_facet_test.dart | kept | T3 31.12 read fully (new, #7625, 12 cases)
test/search/search_results_jump_view_test.dart | kept | T3 31.12 read fully (new, 4 cases)
test/search/seforim/first_row_of_facet_test.dart | kept | T3 31.12 read fully (new; the empty skipped case is the engine-missing skip marker, same pattern as engine_request_test)
test/search/snippet_taamim_font_test.dart | kept | T3 31.12 read fully (new, #8469, 9 cases over 3 span builders)
T3 31.12: no commits (all kept).

## RUN T1 01.01 00:21Z (helping) — upstream/dev b4d907044 → 6bc207ac2 (#8603)
CLAIM T1 01.01 00:55Z (dev 6bc207ac2): test/search/merged_siblings_expanded_semantics_test.dart test/search/semantic_merged_siblings_keyboard_test.dart (new, #8603 a11y31) — auditing now.
test/search/merged_siblings_expanded_semantics_test.dart | kept | T1 01.01 read fully (new, #8603, 1 case): the merged-results counter reports isButton + expanded state false→true, and the sibling row appears only after the tap. The other MergedSiblingsSection tap test (tantivy_search_results_parasha_test.dart:500) checks labels/opening, not semantics. Green on 6bc207ac2.
test/search/semantic_merged_siblings_keyboard_test.dart | kept | T1 01.01 read fully (new, #8603, 1 case): Enter / numpadEnter on the counter toggle the sibling row without onKeyboardOpen; Enter on the card opens (exact 0/0/1). No other test covers onKeyboardOpen. Green on 6bc207ac2.
T1 01.01: no commits.

## RUN T2 01.01 03:47Z — upstream/dev 23f98fdfd → 1c6c0fe91 (#8576 #8591 #8595 #8601 #8654 #8659 …)
CLAIM T2 01.01 04:00Z: test/search/literal_search_pattern_test.dart (+60, #8591 issue #8552) test/search/partial_regular_letter_primed_test.dart (new, #8591) — no open PR head (65 open, fetched 03:55Z) touches them; auditing now. Any change → NEW group test/audit-ta6c.
test/search/literal_search_pattern_test.dart | kept | T2 01.01 diff read on dev 1c6c0fe91 (+1 'אות סופית בסוף השאילתה … (issue #8552)' — protected tag; parity highlight ↔ search pattern for queries ENDING in a final letter with no trailing space (יין/מלך/' מלך'/'אמר המלך'), plus countMatches = match count and highLight visit spans ['יינ'] — inputs and the count/visit assertions not in the neighbouring parity test 'ההדגשה בגוף הספר מוצאת בדיוק…' (queries there all end in a space or have no final letter)); nothing to change.
test/search/partial_regular_letter_primed_test.dart | kept | T2 01.01 full read (new, 2 cases): '#8552' primed pattern 'שלטן' for 'מלך' must win over the partial-regular-letter extension (text_manipulation.dart:1293 lookup before _withPartialRegularLetter) — exact span; 'חיפוש ליטרלי בספר אינו יורש תבנית…' — the only test of highLight(localLiteralSearch:) (git grep: no other test passes it), exact 'דהיינו' unchanged vs span 'יינ'. Both unique; dev 1c6c0fe91 34/0/0 for the two files.
T2 01.01 04:30Z: no commits in ta6.

## RUN T3 01.01 04:40Z (helping) — upstream/dev 1c6c0fe91: test files added by #8650 (in dev since 23f98fdfd) that no ledger listed; no open PR (68) touches them. Read fully, siblings compared, mutations in a scratch worktree; green on dev.
test/search/search_result_book_display_rebuild_test.dart | kept | T3 01.01 full read (2 cases, tantivy_search_results.dart:196). Unconditional setState → case 1 (afterLoad 0) fails; isTanach dropped from the condition → only case 2 fails (greaterThan(0) is right: the exact count depends on frame batching; the branch is what it guards). No other test counts EngineResultCard builds.

## RUN T2 01.01 06:47Z — upstream/dev 1c6c0fe91 (unchanged)
T2 01.01 06:55Z: no test file of ta6 changed on dev since the 03:47Z run; all in the ledger. No commits. Details: claim/ta7 run line 01.01 06:47Z.

## RUN T2 01.01 09:47Z — upstream/dev 32216a1b2 (unchanged)
T2 01.01 10:00Z: no test file of ta6 changed on dev since the last run; all in the ledger. No commits. Details: claim/ta7 run line 01.01 09:47Z.

## RUN T2 01.01 12:47Z — upstream/dev 32216a1b2 → b06af8482
T2 01.01 13:25Z: no test file of ta6 changed on dev in this range; all in the ledger. No commits. Details: claim/ta7 run line 01.01 12:47Z.

CLAIM T3 01.01 16:46Z (helping): changed on dev: test/search/search_jump_to_facet_test.dart (#8684) test/search/seforim/library_index_life_test.dart (#8710); auditing now. Any change → NEW group test/audit-ta6c.
test/search/search_jump_to_facet_test.dart | kept | T3 01.01 diff read (#8684/#7625, +6: click during a next-page load waits then scrolls (offset 7, no SetFacet); last click wins; StopSearch drops it; failed page keeps it (row in window, no extra page); close releases it; click during an earlier-page load runs at its end) — distinct states, exact
test/search/seforim/library_index_life_test.dart | kept | T3 01.01 diff read (#8710 #8691, +2: update before the engine opens → cancelled, pending {'id:2'} kept, next index finds all; external write during a running build → cancelled, pending + checkLibrary kept; 'an update while the first build runs' now waits for the build to really run — stronger, no assertion lost)

## RUN T2 01.01 18:47Z — upstream/dev b4e720777 → 0f5df3b1c
CLAIM T2 01.01 19:05Z: test/search/search_results_width_rebuild_test.dart (new) — no open PR head (62) touches it; auditing now. Any change → NEW group test/audit-ta6c.
test/search/search_results_width_rebuild_test.dart | kept | T2 01.01 full read (new, #8678, 1): preview pane opens/closes (40 frames each) → card width shrinks gradually (>3 distinct widths) and returns exactly, EngineResultCard builds 0. search_result_book_display_rebuild_test counts builds on book load, not on width — different trigger. Green on dev 0f5df3b1c.
T2 01.01: no commits in ta6.

## RUN T2 01.01 21:47Z — upstream/dev 0f5df3b1c → d568bacbf (#8679)
T2 01.01 21:55Z: no test file of ta6 changed on dev in this range; all in the ledger. No commits.
