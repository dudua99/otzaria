start: 2026-12-14T20:14Z (S8 ta13)

LEDGER
test/find_ref/find_ref_debounce_test.dart | batch ta13-1 (DUP x1, branch test/audit-find-ref-ta13-1)
test/find_ref/find_ref_repository_test.dart | batch ta13-1 (FIX-WEAK x3; partial review — rest of file not yet audited in full; open: AltToc L3 half at :2198 vacuous, no input found)
test/indexing/repository/indexing_repository_test.dart | batch ta13-2 (FIX-WEAK x1; partial review)
test/semantic_search/semantic_search_dialog_test.dart | batch ta13-3 (FIX-WEAK x2; partial review)
test/find_ref/find_ref_open_result_test.dart | batch ta13-4 (DUP x1, branch test/audit-find-ref-ta13-4; partial review)
test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart | kept (manual benchmark, skipped without env)
test/find_ref/reference_books_cache_real_db_benchmark_test.dart | kept (manual benchmark)
test/find_ref/find_ref_personal_ranking_benchmark_test.dart | kept (manual benchmark)
test/find_ref/find_ref_bloc_test.dart | kept
test/find_ref/find_ref_structure_words_test.dart | kept
test/indexing/bloc/indexing_state_test.dart | kept
test/indexing/models/indexing_run_result_test.dart | kept
test/indexing/hidden_books_not_indexed_test.dart | kept
test/indexing/repository/indexing_pause_economy_test.dart | kept
test/indexing/repository/economy_indexing_native_test.dart | kept
test/indexing/utils/indexing_yield_test.dart | kept
test/semantic_search/semantic_fallback_log_test.dart | kept
test/semantic_search/onnx_runtime_locator_test.dart | kept
test/semantic_search/semantic_models_test.dart | kept
note: agent-assisted scan covered all four folders for NOOP/DUP/WEAK candidates (find_ref, indexing, search_feedback, semantic_search); unverified low-confidence candidates NOT acted on (need mutation proof): find_ref_repository_test.dart :1689/:4396/:4711/:2181 (DUP), find_ref_personal_ranking_test.dart:1000/:970 (DUP), find_ref_personal_books_test.dart:222 (DUP of :231), find_ref_dialog_view_test.dart:1978 (WEAK, mutation tried — no proof), semantic_results_screen_test.dart:1597 (WEAK), onnx_semantic_engine_adapter_test.dart:493 (cancel half), search_feedback_service_test.dart:397. Files not otherwise listed are NOT yet audited in full.
note: pre-existing failure on dev (root): semantic_models_test 'מחיקה שנכשלה באמצע משאירה את סימן הבעלות'. Setup: apt libgtk-3-dev needed for native build.
