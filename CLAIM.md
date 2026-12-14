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
