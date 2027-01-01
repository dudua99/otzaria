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

RUN 2026-12-15T07:31Z (S8 ta13, ledger update)
Setup done (Flutter 3.50.1). Remaining ~127 files were read by 5 read-only sub-agents (not by me line-by-line); their results are RECORDED BELOW AS CANDIDATES, none verified by mutation, so no branch pushed this run. Files with no candidate are marked `agent-read` (NOT `kept` — re-read by a worker before counting as audited).
agent-read, no candidate: all other test files under find_ref/ semantic_search/ search_feedback/ indexing/ not listed above or in the claim/ta6 ledger, except the candidate files below.
CANDIDATES (unproven, need mutation proof; line numbers from agent reports, re-check):
- find_ref/find_ref_commentators_test.dart:152 DUP of :479; :118 low DUP
- find_ref/find_ref_conjunction_match_test.dart:64 DUP of :123
- find_ref/find_ref_acronym_match_test.dart:516 WEAK (nezirut==-1||>0): exact list is [רמב"ם על משנה נזיר, משנה תורה, הלכות נזירות]; my tried mutations (drop fuzzy/secondary/variant hits in findRefs) did not distinguish — need a better mutation
- find_ref/find_ref_book_name_match_test.dart:378 WEAK (if deep!=-1): exact list [מגילה, תוספתא מגילה, מגלה עמוקות על התורה]; same, no mutation proof yet; :98 name over-promises ("and reverse")
- find_ref/alt_toc_flat_index_test.dart:230 WEAK tautology; attached_find_ref_worker_batch_test.dart:325 missing await; find_ref_attached_library_test.dart:405 partial DUP
- find_ref/reference_books_cache_race_test.dart:351 NOOP, :311 WEAK(name vs assert), :287 / :194 DUP
- find_ref/pdf_outline_prewarm_test.dart:61 NOOP; quoted_words_of_oracle_test.dart:97 DUP
- find_ref/find_ref_preference_store_test.dart:492 NOOP+DUP (setUp sets enabled true); find_ref_dialog_view_test.dart:1978 WEAK; find_ref_dibbur_test.dart:188 WEAK, :128 DUP; find_ref_personal_ranking_test.dart:1000/:1118 DUP; find_ref_personal_books_test.dart:358 WEAK
- indexing: indexing_lifecycle_test.dart:27 DUP; indexing_resource_policy_test.dart:67 DUP; pdf_text_timeout_test.dart:286/:337/:310 DUP; pdf_extraction_prefetcher_test.dart:165/:130 DUP; library_batch_indexing_test.dart:630; pdf_indexing_document_test.dart:507 DUP
- semantic_search: semantic_compact_pardes_test.dart:192 DUP of settings/panels/semantic_catalog_panel_test.dart:108; semantic_model_catalog_test.dart:722 WEAK; semantic_results_restart_races_test.dart:235 DUP; semantic_search_repository_test.dart:1667 DUP of semantic_search_bloc_test.dart:50; semantic_search_repository_lifecycle_test.dart:63 DUP; semantic_search_session_test.dart:52/:37 DUP; semantic_results_screen_test.dart:1597/:1586 WEAK; smart_result_highlight_test.dart:52/:67 low DUP
- search_feedback: search_feedback_concurrency_test.dart:75 WEAK; search_feedback_service_test.dart:576 WEAK, :397 partial DUP
NEXT RUN: take candidates strongest-first, prove with mutation in a scratch worktree, then batch per folder.
BATCH ta13-5 DONE (branch test/audit-semantic-search-ta13-5 head d6cbf1b14, prbody/ta13-5-fix): DUP x4 — semantic_compact_pardes_test:192, semantic_search_repository_test:1667, semantic_search_repository_lifecycle_test:63, semantic_results_restart_races_test:235. Removed from candidate list above. Files: semantic_compact_pardes_test.dart | batch ta13-5; semantic_search_repository_test.dart | batch ta13-5 (partial); semantic_search_repository_lifecycle_test.dart | batch ta13-5 (partial); semantic_results_restart_races_test.dart | batch ta13-5 (partial)
BATCH ta13-6 DONE (test/audit-indexing-ta13-6 head f2ec1ee42, prbody/ta13-6-fix): DUP x2 — indexing_lifecycle_test:27, pdf_extraction_prefetcher_test:165 (partial files).
BATCH ta13-7 DONE (test/audit-find-ref-ta13-7 head 86367eb1a, prbody/ta13-7-fix): FIX-WEAK x3 — reference_books_cache_race_test:311, find_ref_preference_store_test:492, find_ref_dibbur_test:188 (partial files). Tried & dropped: dialog_view:1978 (old test already catches the crash), attached_find_ref_worker_batch:325 (no mutation), pdf_outline_prewarm:61 (no distinguishing mutation).
BATCH ta13-8 DONE (test/audit-semantic-feedback-ta13-8 head 78052c5fb, prbody/ta13-8-fix): FIX-WEAK x3 — search_feedback_concurrency_test:75, semantic_results_screen_test:1586+1597 (partial files). Findings NOT acted on: semantic_model_catalog_test:722 'offline and disabled refresh never fetch a catalogue' is VACUOUS — refresh() only loads the cache, the catalogue fetch is in the download job (_refreshCatalog), and 'disabled' (dataEnabled=false) still fetches in enableAndDownload; a real fix needs a job-level offline test with the 3 offline gates mutated (lib:278,306,1497) — not proven yet. search_feedback_service_test:576 weak assertion: old test already fails under the cap mutation, so keep. NEXT: remaining candidates in the list above (commentators:152 DUP, conjunction:64 DUP, restart/session DUPs, race_test:194/287, pdf_text_timeout, library_batch:630, personal_ranking:1000/1118, personal_books:358, indexing_resource_policy:67, pdf_indexing_document:507, onnx adapter:295); then real line-by-line audit of the agent-read files.
BATCH ta13-10 DONE (test/audit-indexing-ta13-10 head 0d4090cb6, prbody/ta13-10-fix): DUP x1 indexing_resource_policy_test:67 (file fully read by me: kept others). Checked & dropped: find_ref_commentators:152 (different input: no targetBookId), find_ref_conjunction:64 (mutation of titleMatchTokensOf does not hit it; keep).

RUN 2026-12-15T12:27Z (S8 ta13, fresh worker; start 12:27Z). Files below were READ IN FULL by me (every test body), compared with same-unit siblings; ledger format `path | kept | batch`:
test/search_feedback/search_feedback_events_test.dart | kept | batch ta13-11
test/search_feedback/search_feedback_queue_test.dart | kept | batch ta13-11
test/search_feedback/search_feedback_multiwindow_test.dart | kept | batch ta13-11
test/search_feedback/search_feedback_service_test.dart | kept | batch ta13-11 (candidate :397/:576 re-checked: unique assertions, keep)
test/search_feedback/search_feedback_concurrency_test.dart | kept | batch ta13-11 (the :75 fix is on branch ta13-8)
test/indexing/utils/book_source_hashes_test.dart | kept | batch ta13-11
test/indexing/utils/pending_reindex_store_test.dart | kept | batch ta13-11
test/indexing/models/indexing_run_diagnostics_test.dart | kept | batch ta13-11
test/indexing/utils/indexing_crash_canary_test.dart | kept | batch ta13-11
test/indexing/services/indexing_failure_reporter_test.dart | kept | batch ta13-11
test/indexing/services/release_index_builder_cli_test.dart | kept | batch ta13-11
test/indexing/services/indexing_wakelock_test.dart | kept | batch ta13-11
test/indexing/indexing_work_status_test.dart | kept | batch ta13-11
test/indexing/utils/book_facet_metadata_cache_test.dart | kept | batch ta13-11
test/indexing/repository/indexing_failure_classifier_test.dart | kept | batch ta13-11
test/indexing/repository/pdf_index_setting_native_test.dart | kept | batch ta13-11
test/indexing/repository/pdf_book_bytes_equivalence_test.dart | kept | batch ta13-11
test/indexing/repository/text_book_bytes_equivalence_test.dart | kept | batch ta13-11
test/indexing/repository/pdf_text_timeout_test.dart | kept | batch ta13-11 (full read; the candidate DUPs :286/:310/:337 are not duplicates — different inputs/assertions)
test/semantic_search/semantic_search_session_test.dart | kept | batch ta13-11
test/semantic_search/semantic_search_bloc_test.dart | kept | batch ta13-11
test/semantic_search/semantic_query_options_test.dart | kept | batch ta13-11
test/semantic_search/semantic_search_tab_test.dart | kept | batch ta13-11
test/semantic_search/semantic_slow_search_log_test.dart | kept | batch ta13-11
test/semantic_search/semantic_work_status_test.dart | kept | batch ta13-11
test/semantic_search/semantic_legacy_model_cleanup_test.dart | kept | batch ta13-11 (names-near-duplicates 68/473, 83/484 are install-path vs removeData-path: different code)
test/find_ref/find_ref_recent_store_test.dart | kept | batch ta13-11
test/find_ref/find_ref_result_subtitle_test.dart | kept | batch ta13-11
test/find_ref/find_ref_alt_toc_chapter_number_test.dart | kept | batch ta13-11
test/find_ref/attached_find_ref_worker_queue_test.dart | kept | batch ta13-11
test/find_ref/find_ref_tractate_number_repository_test.dart | kept | batch ta13-11
test/find_ref/find_ref_talmud_bavli_pdf_filter_test.dart | kept | batch ta13-11
test/find_ref/find_ref_deep_link_test.dart | kept | batch ta13-11
test/find_ref/find_ref_cancellation_test.dart | kept | batch ta13-11
test/find_ref/find_ref_dedupe_sqlite_test.dart | kept | batch ta13-11 (test 1 is a sub-input of test 2; kept as minimal repro, no mutation proof of redundancy)
test/find_ref/find_ref_ranking_transitivity_test.dart | kept | batch ta13-11
test/find_ref/book_title_spelling_priority_test.dart | kept | batch ta13-11
test/find_ref/find_ref_named_book_before_commentaries_test.dart | kept | batch ta13-11
test/find_ref/find_ref_death_year_order_test.dart | kept | batch ta13-11
test/find_ref/find_ref_generation_era_test.dart | kept | batch ta13-11
test/find_ref/find_ref_tractate_number_bavli_first_test.dart | kept | batch ta13-11
test/find_ref/find_ref_chapter_before_section_test.dart | kept | batch ta13-11
test/find_ref/find_ref_masechet_prefix_test.dart | kept | batch ta13-11
test/find_ref/find_ref_genre_prefix_test.dart | kept | batch ta13-11
test/find_ref/find_ref_amud_mark_query_test.dart | kept | batch ta13-11
test/find_ref/find_ref_daf_citation_exact_line_test.dart | kept | batch ta13-11
test/find_ref/find_ref_daf_section_test.dart | kept | batch ta13-11
test/find_ref/find_ref_volume_and_numeral_test.dart | kept | batch ta13-11
test/find_ref/attached_find_ref_worker_background_test.dart | kept | batch ta13-11
test/find_ref/quoted_words_of_oracle_test.dart | kept | batch ta13-11 (3rd test is a weaker twin of test 2, not removed)
Files with changes in batch ta13-11 (branch test/audit-find-ref-ta13-11 head 650f49ebd, prbody/ta13-11-fix READY; test/find_ref 1244/0/6 base vs 1241/0/6 branch; coverage lost 0):
test/find_ref/reference_books_cache_race_test.dart | batch ta13-11 (DUP x2; file read in full)
test/find_ref/find_ref_attached_library_test.dart | batch ta13-11 (DUP x1; only the worker group + neighbours read: partial)
test/find_ref/find_ref_repository_test.dart | batch ta13-11 (FIX-WEAK x3 at :1689 :2198 :3154; partial: read ~1640-2260, 3100-3260, 4600+ names only)
test/find_ref/find_ref_book_name_match_test.dart | batch ta13-11 (FIX-WEAK x1 :378; partial: read 1-30, 335-413)
test/find_ref/find_ref_acronym_match_test.dart | batch ta13-11 (FIX-WEAK x1 :497; partial)
test/find_ref/find_ref_commentators_test.dart | batch ta13-11 (FIX-WEAK x2 :67/:84; read 60-200, partial)
test/find_ref/reference_books_cache_persistent_outline_test.dart | batch ta13-11 (NOOP x1 sentinel :113; read 40-125, partial)
Dropped this run (no proof / not real): find_ref_repository_test 'רב-מילים' ranking test (matchRank 2 hits with non-contiguous tokens are dropped by the repo, so a swap of orderIndex made it vacuous — the real token-wise path needs a different fixture); attached_library 'עבודה מאוגדת'/'עבודה תקועה' (unique); personal_ranking:1000 vs :1025 (no mutation separates them); quoted_words oracle test 3 (cheap, kept).
PATTERN FOUND (use for remaining files): (1) conditional asserts `if (x != -1)` / `a == -1 || a > 0` that vacuously pass; (2) the expected winner already first by orderIndex/input order; (3) guard tests whose input trips two guards at once (name promises one). Look for these in the unaudited files.

BATCH ta13-12 DONE (test/audit-semantic-search-ta13-12 head e7fd7278a, prbody/ta13-12-fix READY; test/semantic_search 688/1/0 base vs 687/1/0 branch — the 1 failure is pre-existing semantic_models_test 'מחיקה שנכשלה באמצע...' (root/permissions); coverage lost 0): NOOP x1 semantic_model_catalog_test:722 (refresh() never fetches a catalogue; offline gate masks it; parallel :626 / :578).
test/semantic_search/semantic_model_catalog_test.dart | batch ta13-12 (NOOP x1; read 36-60, 576-740: partial)
test/semantic_search/semantic_mode_gate_test.dart | kept | batch ta13-12
test/semantic_search/semantic_data_ownership_test.dart | kept | batch ta13-12
test/semantic_search/semantic_personal_scope_engine_test.dart | kept | batch ta13-12
test/semantic_search/semantic_staged_model_compatibility_test.dart | kept | batch ta13-12
test/semantic_search/semantic_user_book_concurrency_test.dart | kept | batch ta13-12
test/semantic_search/smart_result_highlight_test.dart | kept | batch ta13-12 (candidate :52/:67 low-DUP: tests 1-3 are pure-Dart and run without the native engine, test 4 is engine-only — not duplicates)
test/semantic_search/semantic_covered_books_test.dart | read 1-50, 187-251 only (partial)

BATCH ta13-14 DONE (test/audit-find-ref-ta13-14 head 9b4c96252, prbody/ta13-14-fix READY; test/find_ref 1244/0/6 base vs branch; coverage: 0 lost in 2 of 3 full runs, 5 timing-dependent PDF-outline lines in 1 run — see BODY): FIX-WEAK x3 find_ref_repository_test:4218, :4314, :4149 (every(...) on an EMPTY result list — vacuous). merge-tree with ta13-11: clean.
PATTERN #4: `expect(list.every(...), isTrue)` / `where(...).isEmpty` with no non-empty guard — check the list is really non-empty (debug print) before trusting it.

## T2 helping (16.12 07:50Z): T2 audits test/indexing/ (6 unaudited files: models/indexing_resource_policy, repository/attached_library_index, indexing_lifecycle, library_batch_indexing, load_text_book_source, utils/pdf_extraction_prefetcher, utils/pdf_indexing_document). Other T workers: skip test/indexing/.
test/indexing/models/indexing_resource_policy_test.dart | kept | T2 16.12 (full read)
test/indexing/repository/load_text_book_source_test.dart | kept | T2 16.12 (full read)
test/indexing/repository/attached_library_index_test.dart | batch ta13-15 (merge 2->1, full read)
test/indexing/repository/indexing_lifecycle_test.dart | batch ta13-15 (DUP x1, full read)
test/indexing/repository/library_batch_indexing_test.dart | batch ta13-15 (FIX-WEAK x1, full read)
test/indexing/utils/pdf_extraction_prefetcher_test.dart | kept | T2 16.12 (full read)
test/indexing/utils/pdf_indexing_document_test.dart | batch ta13-16 (DUP x1, full read)
BATCH ta13-15 (test/audit-indexing-repository-ta13-15 fdac8c049, prbody/ta13-15-fix READY; test/indexing/repository 335/0/0 -> 333/0/0, coverage lost 0). BATCH ta13-16 (test/audit-indexing-utils-ta13-16 992f632c9, prbody/ta13-16-fix READY; test/indexing/utils 72/0/0 -> 71/0/0, coverage lost 0).
note: Flutter 3.50.1 dart format inserts blank lines between import groups — touched files with mixed imports need a separate format commit.

## T2 (16.12 07:50Z) now takes test/semantic_search/: semantic_tokenizer_zip, semantic_model_upgrade, semantic_search_repository_lifecycle, semantic_compact_pardes, semantic_update_frequency, semantic_retire_previous, semantic_results_restart_races, semantic_results_source. Others: skip these.
test/semantic_search/semantic_tokenizer_zip_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_model_upgrade_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_search_repository_lifecycle_test.dart | kept | T2 16.12 (full read; 'retry must redownload…' = hashes OK, differs from 'retry verifies hashes…' = hash mismatch)
test/semantic_search/semantic_compact_pardes_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_update_frequency_test.dart | kept | T2 16.12 (full read; lastVectorsUpdate isNotNull also guarded by semantic_staged_import_test:551 isAfter)
test/semantic_search/semantic_retire_previous_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_results_restart_races_test.dart | kept | T2 16.12 (full read; 'lasting failure' = reindexRequired input, distinct from queryFailed)
test/semantic_search/semantic_results_source_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~07:55Z) next takes test/find_ref/ small files: reference_books_cache_short_word, reference_books_cache_batch, reference_books_cache_install_titles_yield, find_ref_repository_lifecycle, find_ref_personal_books_cancellation_worker, find_ref_toc_batch, find_ref_alias_coverage_regression, external_find_ref, acronyms_cache_isolate_warmup, pdf_outline_prewarm. Others: skip these.
test/find_ref/reference_books_cache_short_word_test.dart | kept | T2 16.12 (full read)
test/find_ref/reference_books_cache_batch_test.dart | kept | T2 16.12 (full read)
test/find_ref/reference_books_cache_install_titles_yield_test.dart | kept | T2 16.12 (full read)
test/find_ref/find_ref_repository_lifecycle_test.dart | kept | T2 16.12 (full read)
test/find_ref/find_ref_personal_books_cancellation_worker_test.dart | kept | T2 16.12 (full read)
test/find_ref/find_ref_toc_batch_test.dart | kept | T2 16.12 (full read)
test/find_ref/external_find_ref_test.dart | kept | T2 16.12 (full read)
test/find_ref/acronyms_cache_isolate_warmup_test.dart | kept | T2 16.12 (full read)
test/find_ref/pdf_outline_prewarm_test.dart | kept | T2 16.12 (full read)
test/find_ref/find_ref_alias_coverage_regression_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked: swapping seed order of 308/5325 and 123/71 still passes — ranking is real)
## T2 (16.12 ~08:00Z) next takes test/find_ref/: find_ref_category_match, find_ref_dibbur, find_ref_direct_alias_foundational, find_ref_exact_alias_priority, find_ref_global_daf_alt_toc, find_ref_title_letter_partial, find_ref_substring_starvation, find_ref_toc_batch_worker, find_ref_structure_regression, find_ref_ranking_quality. Others: skip these.
test/find_ref/find_ref_category_match_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_dibbur_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_direct_alias_foundational_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_global_daf_alt_toc_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_title_letter_partial_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_substring_starvation_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_toc_batch_worker_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_structure_regression_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_ranking_quality_test.dart | kept | T2 16.12 (full read; PATTERN #2 checked by reversing seed orderIndex / swapping orderIndex)
test/find_ref/find_ref_exact_alias_priority_test.dart | kept | T2 16.12 (full read) — NOTE for coordinator: 'כינוי קצר אינו דוחק זיהוי ספר ארוך יותר (5 ספרים)' (:239 loop, shortMatches=true) passes ONLY because 323 is seeded first: with seedLibrary orderIndex reversed it fails (60-book variant still passes). Making the test order-independent would fail on current lib => possible lib ranking gap (long exact alias + TOC vs short alias + TOC tie broken by catalogue order). Not changed (tests-only rule); decide if an issue is wanted.
## T2 (16.12 ~08:00Z) next takes: test/find_ref/find_ref_conjunction_match, attached_find_ref_worker_batch, find_ref_suppress_variants_perf, reference_books_cache_era, alt_toc_flat_index, global_alt_toc_host_title, find_ref_title_heading. Others: skip these.
test/find_ref/find_ref_conjunction_match_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/attached_find_ref_worker_batch_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/find_ref_suppress_variants_perf_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/reference_books_cache_era_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/alt_toc_flat_index_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/global_alt_toc_host_title_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
test/find_ref/find_ref_title_heading_test.dart | kept | T2 16.12 (full read; seed-order reversal passes)
## T2 (16.12 ~07:55Z) next takes: test/find_ref/find_ref_book_aliases, find_ref_preference_store, find_ref_db_isolate_shared_queries. Others: skip these.
test/find_ref/find_ref_book_aliases_test.dart | kept | T2 16.12 (full read; '"רמבן מב"' depends on catalogue order on purpose — three equal TOC matches, Bereshit first in the real catalogue)
test/find_ref/find_ref_preference_store_test.dart | kept | T2 16.12 (full read)
test/find_ref/find_ref_db_isolate_shared_queries_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~08:00Z) next takes: test/find_ref/global_alt_toc_prune, find_ref_personal_books. Others: skip these.
test/find_ref/global_alt_toc_prune_test.dart | kept | T2 16.12 (full read; oracle-based)
test/find_ref/find_ref_personal_books_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~08:00Z) next takes: test/find_ref/find_ref_personal_ranking_test.dart. Others: skip it.
test/find_ref/find_ref_personal_ranking_test.dart | kept | T2 16.12 (full read; :1000 'ספר מועדף שאינו בתוצאות' is subsumed in intent by :1025 'מאגר ריק או העדפות לספרים אחרים' — left as-is, see earlier run's note)
## T2 (16.12 ~08:05Z) next takes: test/semantic_search/semantic_model_upgrade done; now in_book_semantic_search_dialog, semantic_passage_model_download. Others: skip these.
test/semantic_search/in_book_semantic_search_dialog_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_passage_model_download_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~08:10Z) next takes: test/semantic_search/engine/onnx_semantic_engine_adapter, semantic_release_locator. Others: skip these.
test/semantic_search/engine/onnx_semantic_engine_adapter_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_release_locator_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~08:15Z) next takes: test/semantic_search/semantic_staged_import, semantic_results_bloc. Others: skip these.
test/semantic_search/semantic_staged_import_test.dart | kept | T2 16.12 (full read)
test/semantic_search/semantic_results_bloc_test.dart | kept | T2 16.12 (full read)
## T2 (16.12 ~08:20Z) next takes: test/semantic_search/semantic_search_repository_test.dart. Others: skip it.
test/semantic_search/semantic_search_repository_test.dart | batch ta13-17 (merge 2->1: 'chunking שהמנוע דוחה בהתקנה' folded into the '$field שהמנוע אינו קורא' loop; full read)
BATCH ta13-17 (test/audit-semantic-repo-ta13-17 7ba7c8a3c, prbody/ta13-17-fix READY; test/semantic_search 688/1 base = 688/1 branch, the 1 = pre-existing semantic_models_test root-permission failure; coverage lost 0).
T2 run end state (16.12): ta13 still unaudited: test/find_ref/find_ref_dialog_view_test.dart (2133 lines), test/semantic_search/semantic_results_screen_test.dart (1925 lines). Everything else in test/indexing, test/semantic_search and test/find_ref has a full-read ledger line.
## T2 (16.12 08:03Z) takes test/semantic_search/semantic_results_screen_test.dart. Others: skip it.
test/semantic_search/semantic_results_screen_test.dart | kept | T2 16.12 (full read; findsWidgets on source labels is layout-dependent with the lazy list)
## T2 (16.12 08:10Z) takes the last ta13 file: test/find_ref/find_ref_dialog_view_test.dart. Others: skip it.
test/find_ref/find_ref_dialog_view_test.dart | kept | T2 16.12 (full read; retry is covered by three tests with different conditions — left as-is)
## T2 run end (16.12 ~08:15Z): ta13 = every file in find_ref/, semantic_search/, search_feedback/, indexing/ now has a ledger line (or is on the open-PR skip list). Batches this run: ta13-15, ta13-16, ta13-17 (all READY). Open note for the coordinator: find_ref_exact_alias_priority_test 5-book variant (see above).
test/find_ref/plugin_find_ref_dispatch_test.dart | kept | T2 16.12 (full read). Remaining unlisted ta13 files are all on the open-PR skip list (find_ref_personal_books_refresh, find_ref_visibility, indexing/bloc/indexing_bloc).

## T3 (16.12 11:05Z) re-audits the PARTIAL files in full: semantic_covered_books, semantic_model_catalog, semantic_search_dialog, find_ref_open_result, find_ref_acronym_match, find_ref_book_name_match, find_ref_commentators, reference_books_cache_persistent_outline, find_ref_attached_library, find_ref_repository. Others: skip these.
test/semantic_search/semantic_covered_books_test.dart | kept | T3 16.12 (full read; all 13 tests distinct invalidation/consent/session paths; no other test file covers loadCoveredBookFilePaths)
test/semantic_search/semantic_model_catalog_test.dart | kept | T3 16.12 (full read of the rest; only change is the open batch ta13-12 removal)
test/find_ref/find_ref_book_name_match_test.dart | kept | T3 16.12 (full read; vs book_title_spelling_priority_test — distinct)
test/find_ref/find_ref_commentators_test.dart | kept | T3 16.12 (full read; :152 era sort has shuffled input — the era-batch tests :479+ feed rows already in expected order, so :152 is the only sort guard; key-field cache tests each guard a different key part)
test/find_ref/reference_books_cache_persistent_outline_test.dart | kept | T3 16.12 (full read; migration/file_cache_dao_busy_test covers only SQLITE_BUSY timing)
test/find_ref/find_ref_attached_library_test.dart | kept | T3 16.12 (full read)
test/find_ref/find_ref_acronym_match_test.dart | kept | T3 16.12 (full read; issue-tagged groups #1310 #3933 #4933 #5077 #2431 #5599 all distinct)
test/find_ref/find_ref_open_result_test.dart | batch ta13-18 (T3 16.12 full read; REMOVE-DUP :628 vs :697, 19d0b4d24; branch test/audit-find-ref-open-result-ta13-18, prbody/ta13-18-fix READY; merge-tree clean vs open ta13-4)
test/semantic_search/semantic_search_dialog_test.dart | kept | T3 16.12 (full read of all 67 test defs beyond the open batch ta13-3. Notes, not acted on: :761 'בורר המצב בארבעה מקטעים אינו גולש במסך צר' overlaps the :338 responsive loop at width 320 (needs a layout mutation to prove); :1065/:1074 depend on session memory set by the earlier test :1032 (order-dependent, still catch the mutation in file order))
test/find_ref/find_ref_repository_test.dart | batch ta13-19 (T3 16.12: FIX-WEAK x2 :1023 :1037 'קלט שולי' — stub always [] so isEmpty passed even if search ran; 28209bfaa; prbody/ta13-19-fix READY) — STILL PARTIAL: read in full so far 712–1635 (T3) + 1640–2260, 3100–3260 (earlier). Remaining: 1–711 (helpers), 2260–3100, 3260–5105.
test/find_ref/find_ref_repository_test.dart | batch ta13-19 extended (T3 16.12): + REMOVE-DUP :3721 (a57791139, vs :4149/:3738) + FIX-WEAK :4246 :4353 vacuous every (a4022a512); head a4022a512, prbody/ta13-19-fix updated READY. Read in full now: 712–5105. Remaining: 148–711 (10 top-level tests). Not acted on: 'TOC L2 בספר "שגוי"' trade-off test duplicates the code path of 'per-book מצא TOC L2+' (both assert flatCacheCalled false) but documents a deliberate design trade-off — left.
test/find_ref/find_ref_repository_test.dart | FULLY READ (T3 16.12): 148–711 read too — top-level acronym tests (:411 משנב, :476 שוע אוח, :536 טור חושן) run on stubbed hits, the parallel find_ref_acronym_match_test cases run on the real seeded cache — distinct layers, kept. Batch ta13-19 is the only change.
## T3 16.12 ~11:40Z: every ta13 file that was 'partial' is now fully read (covered_books, model_catalog, search_dialog, open_result, acronym_match, book_name_match, commentators, persistent_outline, attached_library, repository). ta13 done except the open-PR skip files.
NOTE T3 16.12: semantic_search_dialog_test :761 'בורר המצב בארבעה מקטעים אינו גולש במסך צר' — with ready availability fuzzy is hidden (#6679), so only 3 segments render (name says four). Tried: needsDownload input (4 segments) + mutations twoRowsWhenClipped:false and a fixed 340px SizedBox around the selector on the 320px surface — NO overflow exception in either the old or the new test (the dialog harness clips/scrolls), so the test cannot detect the overflow it names; :338 responsive loop at 320 also stayed green. Needs a real layout probe (e.g. compare selector rect to dialog rect) — not done, no branch pushed.
NOTE T3 16.12 (cont.): UnconstrainedBox/OverflowBox(420px) around the selector makes BOTH the old :761 and a 4-segment version fail, so :761 does catch real overflow; a SizedBox(340) is clamped by the parent and was not a real mutation. Only the 3-vs-4-segment input/name mismatch remains — fixing it needs a mutation that overflows only with 4 segments. Left as is.

## T3 (16.12 13:30Z) takes the 6 ta13 files that no ledger lists yet: find_ref/find_ref_book_by_id, find_ref/find_ref_library_not_ready, find_ref/find_ref_line_level, search_feedback/search_feedback_identity, search_feedback/search_feedback_privacy, semantic_search/semantic_dwell_tracker. Others: skip these.
test/search_feedback/search_feedback_privacy_test.dart | kept | T3 16.12 (full read; only test of redactSearchFeedbackQuery/EventLine, table-driven)
test/search_feedback/search_feedback_identity_test.dart | kept | T3 16.12 (full read; RFC vector, store round-trip, lock tests distinct from service_test layer)
test/semantic_search/semantic_dwell_tracker_test.dart | kept | T3 16.12 (full read; each test a distinct tracker path: bind/pending timeout, cap, replacement, clone, exit await)
test/find_ref/find_ref_book_by_id_test.dart | batch ta13-20 (REMOVE-DUP :97 :117 vs :219 oracle + :53/:71; 68aa25e9a)
test/find_ref/find_ref_library_not_ready_test.dart | batch ta13-20 (REMOVE-DUP :76 ⊂ :97, :207 vs find_ref_bloc_test:407; 8322ef346)
test/find_ref/find_ref_line_level_test.dart | batch ta13-20 (FIX-WEAK :208 single-candidate input → 'טור שט ג' two books; 95b503a87; :311 AltToc skip proven real by mutation)
BATCH ta13-20 DONE (test/audit-find-ref-new-files-ta13-20 head 95b503a87, prbody/ta13-20-fix READY; test/find_ref 1244/0/6 base vs 1240/0/6 branch; coverage lost 0).
T3 16.12 ~13:55Z: every ta13 file now has a full-read ledger line (or is on the open-PR skip list).

## T3 (16.12 14:15Z): two test files belong to NO area in notes/testaudit.md and appear in no ledger: test/external_catalog/external_catalog_repository_test.dart (2062 lines), test/dependencies/super_native_extensions_native_assets_test.dart (26 lines). T3 audits them here (batch key ta13-2x). Others: skip these.
test/dependencies/super_native_extensions_native_assets_test.dart | kept | T3 16.12 (out-of-area; full read; native-asset build guard)
test/external_catalog/external_catalog_repository_test.dart | batch ta13-21 (out-of-area; T3 full read of all 2062 lines: REMOVE-DUP :1046 vs :1655 byIds dump, f62a9a43e; FIX-WEAK :1075 empty table → row added, mutation idList.isNotEmpty, c55c73750; branch test/audit-external-catalog-ta13-21, prbody/ta13-21-fix READY; 65/0 → 64/0, coverage lost 0. Left: :118 overlaps version==3 asserts of failure tests (direct unit test, kept); :902 Windows-only `return` guard)
NOTE T3 16.12 14:25Z: coordinator — test/external_catalog/ and test/dependencies/ are in no area of the table; now audited here.

## T3 (16.12 17:30Z) takes the 3 ta13 test files no ledger lists (likely dropped off the open-PR list): find_ref/find_ref_personal_books_refresh, find_ref/find_ref_visibility, indexing/bloc/indexing_bloc; plus the 5 helper files (no tests). Others: skip these.
test/find_ref/find_ref_personal_books_refresh_test.dart | kept | T3 16.12 full read (13 race/refresh tests, each a distinct scenario with exact asserts)
test/find_ref/find_ref_visibility_test.dart | kept | T3 16.12 full read (17); :518 AltToc filter proven real (mutation find_ref_repository.dart:1052). Gap noted: isOfficial gate find_ref_visibility.dart:28 caught by no test in the file
test/indexing/bloc/indexing_bloc_test.dart | batch ta13-22 (T3 16.12 full read: FIX-WEAK :328 stale disk probe — newer probe answered first so the shown-once flag masked the workId guard; mutation indexing_bloc.dart:372; 46eb384a1, branch test/audit-indexing-bloc-ta13-22, prbody/ta13-22-fix READY; 81/0 base=branch, coverage lost 0; #6283 also touches the file — no new conflict, coordinator note)
test/find_ref/support/seeded_reference_library.dart | kept | helper, no tests
test/search_feedback/search_feedback_test_support.dart | kept | helper, no tests
test/search_feedback/support/queue_writer.dart | kept | helper, no tests
test/semantic_search/semantic_test_support.dart | kept | helper, no tests
test/semantic_search/semantic_ui_test_support.dart | kept | helper, no tests
T3 16.12 17:35Z: ta13 has no unaudited file left.
CORRECTION T3 16.12 17:45Z: the 3 files above (find_ref_personal_books_refresh #6319/#6368/#6385, find_ref_visibility #6283, indexing_bloc #6283) ARE on notes/testaudit-openprs.txt (lines are "path #PR"; my exact-line match missed them). Status = skipped(open PR), read in full by T3 anyway (findings above stay valid). prbody/ta13-22-fix changed to NOT READY (FILE TOUCHED BY OPEN PR), branch kept for the coordinator's decision.

## RUN T3 (17.12 01:20Z–01:55Z)
QA: ta8-1 READY (prbody/ta8-1-qa, no commits added). Other NOT READY -fix/-qa (ta6-3/4/5 fix, ta6-4/5 qa, ta13-2 qa, ta13-22 fix) are coordinator decisions, no fix request.
upstream/dev 03ad28b55: every *_test.dart under test/ is in some ledger or on the open-PR skip list; ta11/ta12/ta13/ta14 and all T-list areas have no unaudited file. Nothing left to audit.

## RUN T3 (17.12 04:20Z)
QA: no READY -fix without -qa; NOT READY items (ta6-4/5 qa, ta13-2 qa, ta13-22 fix) are coordinator decisions, no fix request. upstream/dev still 03ad28b55: every *_test.dart under test/ is in a ledger or on the open-PR skip list. Nothing left to audit.

## RUN T3 (17.12 07:20Z) upstream/dev 9497f8c61
QA: nothing pending (no READY -fix without -qa; ta13-22 fix NOT READY = coordinator decision).
T3 takes the new file test/semantic_search/semantic_release_locator_shared_listing_test.dart (added 17.12). Others: skip it.
test/semantic_search/semantic_release_locator_shared_listing_test.dart | batch ta13-23 (T3 17.12 full read of 16 tests: FIX-WEAK :268 delta chain never reached tagOf — cached-list tag seeding (locator:129) unguarded; mutation [...?cached]→[] old passes/new fails; 2f8df97c3, branch test/audit-semantic-shared-listing-ta13-23, prbody/ta13-23-fix READY; test/semantic_search 700/1 base = branch; coverage lost 0)
T3 17.12 ~08:05Z: ta13 has no unaudited file left. Next: new unledgered files outside T areas — test/library_update/cached_library_release_client_test, companion_release_redirect_test (ledger claim/ta9), test/shortcuts/find_result_shortcuts_test (claim/ta8).
CORRECTION T3: the clock times in the T3 17.12 lines above after 07:20Z are approximate; real times = commit times (run 07:20–07:40Z).

## RUN T3 17.12 07:20–07:45Z summary (upstream/dev 9497f8c61 → e0293da15)
QA: none pending at start. Audited every new unledgered file: ta13 semantic_release_locator_shared_listing (batch ta13-23, FIX-WEAK 1, READY — needs QA by another T worker); ta9 cached_library_release_client + companion_release_redirect (kept); ta8 find_result_shortcuts (kept); ta10 update_check_on_resume (kept); ta1 empty_toc_left_pane (kept). Every *_test.dart under test/ is now in a ledger or on the open-PR skip list.

## RUN T3 17.12 10:20Z upstream/dev e0293da15 (unchanged)
QA: nothing pending (no READY -fix without -qa; ta13-22 fix NOT READY = coordinator decision, no fix request). Every *_test.dart under test/ is in a ledger or on the open-PR skip list. Nothing left to audit.

## RUN T3 17.12 13:20Z upstream/dev e0293da15 (unchanged)
QA: nothing pending (no READY -fix without -qa; ta13-22 fix / ta13-2, ta6-4, ta6-5 qa NOT READY = coordinator decisions, no fix request). Every *_test.dart under test/ is in a ledger or on the open-PR skip list. Skip list: 33 of its 58 PRs are closed now (same as T2 16.12 15:50Z report) — those files stay skipped until the coordinator updates notes/testaudit-openprs.txt. Nothing left to audit.

## RUN T3 17.12 16:20Z upstream/dev e0293da15 (unchanged)
QA: nothing pending (ta13-23 now has a READY -qa; ta13-22 fix / ta13-2, ta6-4, ta6-5 qa NOT READY = coordinator decisions, no fix request). All 2914 *_test.dart under test/ are in a ledger or on the open-PR skip list. Nothing left to audit.

## RUN T3 17.12 19:20Z upstream/dev e9d50c3de (only a CI commit since e0293da15, no test/ change)
QA: nothing pending (no READY -fix without -qa; ta13-22 fix / ta13-2, ta6-4, ta6-5 qa NOT READY = coordinator decisions, no fix request). All 2914 *_test.dart under test/ are in a ledger or on the open-PR skip list. Nothing left to audit.

## RUN T3 17.12 22:20Z upstream/dev 796a8aa69 (60 commits since e9d50c3de; 3 new test files: 1 in ta13, 1 in ta2, 1 in ta4)
QA: nothing pending (no READY -fix without -qa; ta13-22 fix NOT READY = coordinator decision).
test/find_ref/find_ref_whole_word_before_prefix_test.dart | kept | T3 17.12 (all 3 bodies read; exact-order asserts; no other test names #7584 / לבוש החור. Mutations in find_ref_ranking.dart compareFindRefRelevance: drop `if (wholeCmp != 0) return wholeCmp;` → only test 1 fails (tests 2/3 still pass: a later key gives the same order for "לבוש" alone; "לבושי" decided by match class); reverse the wholeCmp direction → tests 1+2 fail. Test 3 is the opposite-direction guard (לבוש החור is in its results). 3/3 on dev.)
Run summary T3 17.12 22:20–23:00Z (upstream/dev 796a8aa69): 3 new test files, all audited — ta13 find_ref_whole_word_before_prefix (kept), ta2 plugin_runtime_permission_prompt (kept, in claim/ta2), ta4 calendar_events_selector_centered (batch ta4-26, REMOVE-DUP x2, prbody/ta4-26-fix READY — needs QA by T1/T2). Every *_test.dart under test/ is now in a ledger or on the open-PR skip list. QA queue: only ta4-26 (mine, cannot self-QA); ta13-22 fix NOT READY = coordinator decision.

## RUN T3 18.12 01:20–02:30Z upstream/dev e6d8b90c9
QA: ta10-21 READY (prbody/ta10-21-qa; its 3 files were on the skip list, verified #6841/#6890 closed and #6840 head 895392361 no longer touches test/update; coordinator: update notes/testaudit-openprs.txt), ta1-9 READY (prbody/ta1-9-qa). Both branches unchanged.
Audit: ta11–ta14 have no unaudited file. 5 new test files merged to dev 01:27–01:30Z, all audited and ledgered: ta3 scrollbar_target_label (kept), ta4 calendar_zman_time_centered (kept), ta8 about_tour_neutral_icons (kept), ta9 shelf_order (kept), ta9 book_dao_leads_shelf (2 proven REMOVE-DUP of official_catalog_off_ui_test:143/:153 + dead `$leadsShelf` in the file-columns SELECT — not batched, ta9 not on a T list; details in claim/ta9).
Skip list: 7 unledgered files remain, all still touched by an open PR. Dev unchanged 02:00–02:30Z. Nothing left to audit.

CLAIM T1 18.12 03:40Z: test/indexing/indexing_resource_mode_listener_test.dart (new on upstream/dev f8b889ec5) — auditing now
test/indexing/indexing_resource_mode_listener_test.dart | kept | T1 18.12 full read (1): the only test of indexingResourceModeListener (prod: main_window_screen.dart:3711); exact verify(...).called(3) for economy/normal/automatic + verifyNever(SetEconomyIndexing) (#7735: no engine swap mid-book). The IndexingBloc side (IndexingResourceModeChanged handler) is tested separately in bloc/indexing_bloc_test.dart:1632+ — different unit. 1/1 on dev 926007d86.

## RUN T3 18.12 04:20Z upstream/dev 1ac6201a7
QA: nothing pending (only ta13-22 -fix lacks -qa and it is NOT READY = coordinator decision; NOT READY -qa ta13-2, ta6-4, ta6-5 have no fix request).
Audit: ta11/ta12/ta13 have no unaudited file; ta14 skipped (T2 pushed its ledger 04:05Z). All 2934 *_test.dart under test/ are in a ledger except 7, all still touched by an open PR (#3442 #6368 #6385 #6554 #6969 #7085 open; #6918 #7273 closed but each of those files also has an open PR). Nothing left to audit.

## RUN T3 18.12 10:20Z upstream/dev 1ac6201a7 (unchanged since previous run)
QA: nothing pending (only ta13-22 -fix lacks -qa and it is NOT READY = coordinator decision; NOT READY -qa ta13-2, ta6-4, ta6-5 have no fix request).
Audit: all 2934 *_test.dart under test/ are in a ledger or on the open-PR skip list. Nothing left to audit.

## T3 18.12 13:21Z — port to group branch test/audit-ta13 (one PR per group)
CLAIM T3 18.12: porting ta13-1, ta13-3, ta13-4, ta13-12 onto test/audit-ta13 (from upstream/dev a30fecf4d).
ta13-1 ported → ta13-g (8aa1bff15→eed2bf072). 40687c54b (find_ref_repository_test, 3 strengthenings) DROPPED: cherry-pick conflicts — dev already carries the same strengthening (outline :4327 hasLength(3); bookId :4397 query 'בראשית פרק' + isNotEmpty; FS PDF hasLength(1)). Nothing left to port for that file.
ta13-3 ported → ta13-g (52c79356a→8d00e10fa)
ta13-4 ported → ta13-g (2452b20df→8103244b3)
ta13-12 ported → ta13-g (e7fd7278a→e1a4a8484; subject says "הסרת כפילות" as its QA corrected)
T3 18.12 14:25Z: group branch test/audit-ta13 @ e1a4a8484 pushed (4 commits). find_ref+semantic_search dev 1954/6/1 → branch 1951/6/1; coverage 24885 = 24885, 0 lost; analyze/format clean; both dialog tests pass alone. prbody/ta13-g-fix READY (all files in ledger).
CORRECTION T3: the '14:25Z' above is wrong; actual time 14:04Z.

## RUN T3 18.12 16:20Z
test/find_ref/find_ref_toc_spelling_fallback_test.dart | kept | T3 18.12 full read (4 tests, new on dev bd9863158 for issue #7721): exact reference lists via real SeforimRepository TOC; "דינים אינו דיינים" covers the main-TOC path, global_alt_toc_host_title_test:391 covers only AltToc — not a duplicate. All kept.

CLAIM T3 19.12 19:45Z: test/semantic_search/semantic_drive_files_test.dart, test/semantic_search/semantic_mirror_update_test.dart (new on upstream/dev a5ed2ae40) — auditing now. ta13 group (#7810) is merged, so changes go to a NEW group branch test/audit-ta13b + prbody/ta13b-g-fix.
CORRECTION T3: the claim time '19:45Z' above is wrong; actual ~19:22Z.
test/semantic_search/semantic_drive_files_test.dart | batch ta13b-1 | T3 19.12 full read (20): REMOVE-DUP :93 (vs :154 stamp), FIX-WEAK :111 dir size (type check never reached; mutation drop type check), FIX-WEAK :166 progress cumulative (mutation chunk.length), MERGE :123 into :300 (cancel hit stat, not hash; mutations in _hashInIsolate / boundedDriveRead both left it green). Commits 0a8f466b3 6744579bf 81bb2a111.
test/semantic_search/semantic_mirror_update_test.dart | batch ta13b-1 | T3 19.12 full read (69): FIX-WEAK :937 in-place progress bytes (mutation onProgress(1,…)), commit b4df6ddf9; rest kept (catalog_test :439/:482 are catalog-specific, :955 vs :1104 differ by prior lastVectorsUpdate).
T3 19.12 19:41Z: NEW group branch test/audit-ta13b @ b4df6ddf9 (test/audit-ta13 is merged #7810 — not touched). semantic_search dev 809/0/1 → branch 807/0/1; coverage 14745 = 14745; analyze/format clean. prbody/ta13b-g-fix READY (every ta13 file in ledger).

## RUN T1 25.12 (helping T3 list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c)
CLAIM T1 25.12: test/find_ref/find_ref_acronym_initials_tail_test.dart test/find_ref/find_ref_format_choice_test.dart test/find_ref/find_ref_format_safety_test.dart test/find_ref/find_ref_format_visual_test.dart test/find_ref/find_ref_whole_talmud_work_test.dart test/find_ref/helpers/find_ref_format_harness.dart test/indexing/repository/orphan_official_index_entries_native_test.dart test/semantic_search/semantic_identity_assets_test.dart — auditing now
test/find_ref/find_ref_acronym_initials_tail_test.dart | kept | T1 25.12 full read (3 incl. loop, issue #7973 in header): acronym tail "בק"/"במ" not sent as TOC tokens (exact token list), real part name "יורה דעה" still sent.
test/find_ref/find_ref_format_choice_test.dart | kept | T1 25.12 full read (20 incl. loops, formatTestWidgets): PDF/text companion buttons — exact tab/book/page/index/reuse flags, extra bookmark same page, stale title, no companion, button order, official vs personal id, shared path source, first line→page 1, ambiguous shelves (#7655), single other shelf, plain tap stays text, hidden/none companion, late mapping after close/query/route/catalog, stale catalog button.
test/find_ref/find_ref_format_safety_test.dart | kept | T1 25.12 full read (9): no reliable mapping → message + default open, book-only result uses edition history (0 anchor reads), Tab+Enter, shared companion lookup / title index (counts), two windows one index, found shelf reused (0 tree scans), new catalog generation, ambiguous same category.
test/find_ref/find_ref_format_visual_test.dart | kept | T1 25.12 full read (6 scenes light/dark/white × desktop/mobile, issue #6435 screenshots): visual scene with button size/hit-test checks (like responsive scenes; overlap with choice test :27 is the PDF open, scene adds layout per theme/size).
test/find_ref/find_ref_whole_talmud_work_test.dart | kept | T1 25.12 full read (5, issue #8086): whole-Talmud work TOC title found, other section not probed, global matches kept, same-section hits do not push out existing TOC lookups, personal book without category not probed.
test/find_ref/helpers/find_ref_format_harness.dart | kept | helper used by find_ref_format_choice/safety/visual tests (protected).
test/indexing/repository/orphan_official_index_entries_native_test.dart | kept | T1 25.12 full read (5, issue #8052 in header): deleted official (+external) dropped, catalog without official books drops none, replaced catalog keeps returned book, new index path drops none, dictionary swap during commit keeps tracking.
test/semantic_search/semantic_identity_assets_test.dart | kept | T1 25.12 (1): bundled model.json set == vector families' identity assets (repo-scan meta test, protected).
CLAIM T2 25.12 19:06Z: test/find_ref/find_ref_amud_mark_rank_test.dart test/find_ref/find_ref_tractate_initials_tail_test.dart (new on dev 25.12) — auditing now
test/find_ref/find_ref_amud_mark_rank_test.dart | kept | T2 25.12 19:10Z full read (4, #8215): colon / period / period after a Tanakh chapter (order kept) / ע"ב — distinct branches of the amudCitation path (91e9afbba) vs the queryLooksDafCitation path; parallel find_ref_amud_mark_query_test:150 uses ע"א vs a Yerushalmi heading, no mishnah competitor.
test/find_ref/find_ref_tractate_initials_tail_test.dart | batch ta13c-1 | T2 25.12: full read (10). :118 'שם מלא … עבודה זרה' FIX-WEAK: input had 'דף' so _isExplicitPageToken alone kept 'עז'; mutation :4419 !_namesTractate→true: old passes, new no-'דף' input fails. Removal considered and rejected: mutation of both rules at :4419-4420 caught ONLY by this test. Rest kept. Commit 59da6b8f8 on NEW group branch test/audit-ta13c (ta13 merged #7810, ta13b READY+QA untouched); prbody/ta13c-g-fix READY 02d8b805e. test/find_ref base 1331/0/6 → 1332/0/6, coverage 0 lost.

## RUN T3 25.12 22:21Z — upstream/dev 52cd389b0. Files already in this ledger gained new test cases on dev after their audit (git diff 12f37c22c..dev); re-reading the new cases. Blocked by open PRs: indexing_repository_test (#6283/#8213), semantic_search_dialog_test (#8213).
CLAIM T3 25.12 22:40Z: test/find_ref/find_ref_open_result_test.dart find_ref_personal_books_test.dart reference_books_cache_batch_test.dart test/semantic_search/semantic_release_locator_test.dart semantic_model_catalog_test.dart in_book_semantic_search_dialog_test.dart (new tests since 19.12) — auditing now
test/find_ref/find_ref_personal_books_test.dart | batch ta13d-1 | T3 25.12 read of the 9 new cases (#7973 group, tag kept in the group name): 1 removed (dup) 9ffd8ef47 '"ראשונים בענין" — תוצאות הדור נשארות' = same repo/book/query as :326 'ספר אישי בשאילתת דור אינו מריץ חיפוש רשמי נוסף' which asserts the exact list; mutation find_ref_repository.dart:1575 drop ...eraResults → 4 remaining tests fail incl. :326. Rest kept. NEW group branch test/audit-ta13d (ta13 merged #7810; ta13b/ta13c READY+QA untouched).
test/find_ref/find_ref_open_result_test.dart | kept | T3 25.12 read of the new #8038 group (9 cases, protected): frames during refresh with/without provider, removed provider mid-refresh, Enter after reopen, close during local search, cancelled search refreshed, hidden-library change, unanswered provider asked again — distinct.
test/find_ref/reference_books_cache_batch_test.dart | kept | T3 25.12 new (1): exact-title ids include visible PDF, respect hiding, null for unknown.
test/semantic_search/semantic_release_locator_test.dart | kept | T3 25.12 new (8 + 14 table rows): local source picks drive tag over cache, upper-case SHA256: digest, manifest file-name path rejection table, findUnrecognizedVectorsTag (3).
test/semantic_search/semantic_model_catalog_test.dart | kept | T3 25.12 new (3): two mirror-offer refusals (different setups), explicit download offline never requests catalogue.
test/semantic_search/in_book_semantic_search_dialog_test.dart | kept | T3 25.12 new (2, #7686): smart covered book hides fuzzy → exact (per policy); uncovered book keeps fuzzy.

## RUN T3 25.12 22:21Z–23:10Z summary
Method: files already in the ledger whose tests changed on dev after their audit (git diff 12f37c22c..upstream/dev, added test(/testWidgets(/group( lines) were re-read. ta13d-g: NEW test/audit-ta13d @ 9ffd8ef47 (1 dup removed); test/find_ref base 1331/0/6 → branch 1330/0/6; coverage 14202 = 14202; prbody/ta13d-g-fix b16649958 READY — needs QA qa-ta13d-g (not T3). All on upstream/dev 52cd389b0; merge-tree clean with f4f843656. analyze/format clean; only test/.

T3 25.12 23:20Z — cases added on dev 14–18.12 after this file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c), read on current dev: find_ref_repository_test (8: no-search guards, exact-title vs order, AltToc rank + specificity table, Tanach before Midrash made unconditional), find_ref_masechet_prefix_test #7561 (3 + phrases cap + six-word title + 3 linking-word titles), acronyms_cache_isolate_warmup_test (category alias ×2), find_ref_book_aliases_test #7495 — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T3 26.12 01:52Z — upstream/dev f742cba60. Full re-read (DEPTH RULE) of the files the 25.12 23:30Z correction marked scan-level only. Any change → NEW group branch test/audit-ta13e (ta13/ta13b/c/d not touched).
CLAIM T3 26.12 01:52Z: test/find_ref/find_ref_masechet_prefix_test.dart test/find_ref/acronyms_cache_isolate_warmup_test.dart test/find_ref/find_ref_book_aliases_test.dart test/find_ref/find_ref_repository_test.dart (full bodies of every case added after its first audit) — auditing now
T3 26.12 full re-read (every test body, siblings compared) — all kept, no commits:
test/find_ref/find_ref_masechet_prefix_test.dart | kept (13 incl. table cases; #5609/#7561 regression data)
test/find_ref/acronyms_cache_isolate_warmup_test.dart | kept (7)
test/find_ref/find_ref_book_aliases_test.dart | kept (28)
test/find_ref/find_ref_repository_test.dart | kept — the cases added after the 16.12 full read (diff vs dev e8435c90b): 'AltToc מדורג אחרי TOC L2', 'סדר הספציפיות' table, and the 5 #7495 tests (:4077–:4240) read in full; the other hunks are our own merged strengthenings.
CLAIM T2 26.12 05:02Z (helping): full read of the cases T3 added as "T3 25.12 new" (150+ added lines, diff read): test/semantic_search/semantic_release_locator_test.dart — auditing now
test/semantic_search/semantic_release_locator_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c: local source picks the drive tag over the cached one, upper-case SHA256: digest, 14 unsafe manifest file names rejected as releaseMalformed, findUnrecognizedVectorsTag ×3 — exact.
CLAIM T2 26.12 05:06Z (helping): full read of the cases T3 added as "T3 25.12 new" (80-150 added lines, diff read): test/semantic_search/semantic_model_catalog_test.dart — auditing now
test/semantic_search/semantic_model_catalog_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c (drive offer null + no lookup when the catalog prefers another model or no longer recommends the set; explicit download offline requests nothing).
CLAIM T1 27.12 03:25Z (helping; T1 areas done): upstream/dev 29ee380c6 → e6894b942 (#8244 #8294 #8300): test/semantic_search/semantic_models_test.dart (new #8167 case) — auditing now
T1 27.12 — full read on dev e6894b942 (new case + neighbours of the group; siblings: every test that reaches SemanticSearchMessages.failure / .offline):
test/semantic_search/semantic_models_test.dart | kept | T1 27.12 full read of the new #8167 case 'הודעת המצב הלא מקוון אומרת במפורש מה לכבות' (:225): failure(offline) → withName → contains 'לכבות את המצב הלא מקוון' and not 'לכבות אותו'. Only test of the offline message text (git grep: no other test names SemanticSearchMessages.offline or its text; 'לכל סוג יש הודעה בעברית' checks isNotEmpty only; semantic_passage_model_download_test:501 checks the failure kind, not the text). Mapping offline→another message or the old wording would fail only here. No commits.
T1 27.12: other dev test changes since 29ee380c6 are blocked by open PRs: test/book_common/view/commentator_links_preview_test.dart (#8114, ta7), test/reports/link_target_report_dialog_test.dart (#8079, ta10). Port: nothing. QA: nothing open (all 29 READY -g-fix have READY -g-qa). ta6/ta7 still IN PROGRESS (blockers #8213 #7669 #8224 #3036 #8114 #8079 open; no CLOSE line).

## RUN T3 27.12 10:20Z — upstream/dev e34af2750 (#8213 merged: new otzaria_search engine). Audit of ta13 files the merge added or changed (new files never audited; changed files: full re-read of each changed test).
CLAIM T3 27.12 10:25Z: NEW test/indexing/repository/user_pdf_index_engine_test.dart test/semantic_search/engine/app_semantic_host_scope_test.dart test/semantic_search/engine/embedded_text_test.dart test/semantic_search/engine/keyed_semantic_backend_test.dart test/semantic_search/engine/resolved_result_list_test.dart test/semantic_search/engine/vector_line_resolver_test.dart test/semantic_search/engine/vector_set_fixture.dart test/semantic_search/semantic_keyed_update_test.dart; CHANGED by #8213: test/indexing/** and test/semantic_search/** files in git diff 5d32e38bf..e34af2750. Changes → NEW group test/audit-ta13e (ta13–ta13d READY+QA, not touched).
T3 27.12 11:05Z — audit on dev e34af2750 (#8213). NEW GROUP ta13e: test/audit-ta13e @ 901c09591, result prbody/ta13e-g-fix (READY, needs QA qa-ta13e-g, not T3).
test/indexing/repository/user_pdf_index_engine_test.dart | kept | T3 27.12 full read (2: unchanged PDF not re-marked; delete+optimize frees space)
test/semantic_search/engine/app_semantic_host_scope_test.dart | kept | T3 27.12 full read (7 decl. incl. mode/dictionary loops)
test/semantic_search/engine/embedded_text_test.dart | kept | T3 27.12 full read (18 published-key samples + empty line)
test/semantic_search/engine/keyed_semantic_backend_test.dart | kept | T3 27.12 full read (12; env-gated SEFORIM_SEMANTIC_TEST_LIBRARY, CI job only — not run here)
test/semantic_search/engine/resolved_result_list_test.dart | kept | T3 27.12 full read (10)
test/semantic_search/engine/vector_line_resolver_test.dart | kept | T3 27.12 full read (17)
test/semantic_search/engine/vector_set_fixture.dart | kept | helper used by 2 files (protected)
test/semantic_search/semantic_keyed_update_test.dart | batch ta13e-1 (FIX-WEAK x1: "offers the engine only an intact model file" tested only the reject path → custom 5-byte catalogue: wrong size / same size other SHA rejected, intact offered; a507533ca) | 24 kept
test/indexing/services/release_index_builder_cli_test.dart | batch ta13e-1 (FIX-WEAK x1: absolute paths → all three; cb4fa7379) | 21 kept (rewritten by #8213, full read)
test/indexing/repository/indexing_pause_economy_test.dart | batch ta13e-1 (FIX-WEAK x1: "ושומר אותו לריצות הבאות" now asserts saved economy/normal; 901c09591) | new #8213 case kept
test/indexing/repository/orphan_official_index_entries_native_test.dart | kept | T3 27.12 full read (7, ported to seforim backend)
test/indexing/bloc/indexing_bloc_test.dart | kept | T3 27.12 changed case (#7735 appliedModes) kept
test/indexing/repository/indexing_repository_test.dart | kept | T3 27.12 changed cases (engineWait < delay; hostReadsDatabases pair) kept; book-order group removed by #8213 with the API
test/indexing/repository/attached_library_index_test.dart test/indexing/repository/indexing_lifecycle_test.dart test/indexing/repository/library_batch_indexing_test.dart test/indexing/repository/load_text_book_source_test.dart | kept | T3 27.12 diff re-read (fakes → IndexWriteEngine; cases removed by #8213 with LibraryLineSource)
test/semantic_search/semantic_personal_scope_engine_test.dart | kept | T3 27.12 full read (1, rewritten: BookCatalog.booksFor incl. notes book)
test/semantic_search/smart_result_highlight_test.dart | kept | T3 27.12 changed case read (SeforimTestLibrary)
test/semantic_search/{semantic_compact_pardes,semantic_mirror_update,semantic_passage_model_download,semantic_query_options,semantic_results_bloc,semantic_results_restart_races,semantic_results_screen,semantic_results_source,semantic_search_dialog,semantic_search_repository,semantic_search_session,semantic_search_tab,semantic_slow_search_log,semantic_test_support,semantic_ui_test_support}_test.dart | kept | T3 27.12 diff re-read (imports/type renames only)
Runs: indexing/services+semantic_search base 916/12/1 = branch 916/12/1 (semantic_models_test chmod case fails as root on both); indexing/repository 333/0/0 = 333/0/0; coverage no line lost (+1).
Note: test/audit-ta13b (semantic_mirror_update_test, READY+QA) still merges cleanly into e34af2750.

## RUN T1 27.12 18:21Z (helping; ta1/ta2/ta4/ta5 nothing new) — upstream/dev 2eb9b4caa → a865de22b ("Move the app off the archived engine repositories", no PR number; #8343 closed). CLAIM T1 27.12 18:25Z: re-read of ta13 files changed by a865de22b: test/semantic_search/engine/keyed_semantic_backend_test.dart test/semantic_search/semantic_compact_pardes_test.dart test/semantic_search/semantic_model_catalog_test.dart test/semantic_search/semantic_search_repository_lifecycle_test.dart (semantic_passage_model_download_test.dart deleted upstream with its lib code). Changes → NEW group test/audit-ta13f.
T1 27.12 18:55Z — read on dev a865de22b, all kept, no commits:
test/semantic_search/semantic_model_catalog_test.dart | kept | T1 27.12 full read of the a865de22b cases: 16 new 'rejects untrusted or mutable origin' rows (scheme/port/host/userinfo/latest/trailing slash/query/fragment/raw/look-alike repos/%2F) + 'accepts a model release of Otzaria/{SeforimSemanticSearch,otzaria-semantic-search}' (exact graph URL) + :402 'the model may move to the new repository; its files may not' (8 changes rejected, revision reuse rejected, move persisted after reopen). Mutation _descriptor also removes 'license' (semantic_catalog_store.dart:236) → only :402 fails. Removing 'graph' there fails nothing — graph is pinned through identityJson (parse rejects, :138 'package identity rejects a mismatched graph'), so the row still guards real behavior. Parallel :385 'changing an immutable profile or reusing revision' = no-move case + state kept after rejection — different input, both kept. http/port/latest rows exist for both trusted repositories (one table, cheap) — kept.
test/semantic_search/semantic_search_repository_lifecycle_test.dart | kept | T1 27.12 full read of new 'a library move waits for an in-flight backend disable': mutation semantic_search_repository.dart:1186 'if (!wasOpen && _disablingSession == null) return' → 'if (!wasOpen) return' → this test fails (moveCompleted true).
test/semantic_search/engine/keyed_semantic_backend_test.dart test/semantic_search/semantic_compact_pardes_test.dart | kept | T1 27.12 diff re-read (fixture repository read from the mirror index; Pardes release constant moved into the test; 2 Pardes-choice cases removed upstream with kPardesModelReleases)
Runs on dev a865de22b: the 6 changed test files (ta13 ×4, plugin_semantic_bridge_test, semantic_release_components_test) 135 pass / 12 skip (fixture-gated) / 0 fail.

## RUN T2 27.12 21:47Z (helping; ta6/ta7/ta10 done) — upstream/dev a865de22b → 16ebf775f (#8282 book.unlisted merged). Read in full on dev 16ebf775f, siblings compared; all green there (7 files 67 pass / 12 skip — the skips are the env-gated live semantic cases of keyed_semantic_backend_test).
test/find_ref/find_ref_visibility_test.dart | kept | T2 27.12 +4 (group book.unlisted): unlistedOnly candidate/commentator/hiddenOfficialTextIds exact; flag applies to the DB row's fileType not a companion PDF / user file (5 cases); joins user hides (exact id set + commentator); FindRefRepository respectHiddenLibrary true [2] / false [1,2] — each a distinct branch of FindRefVisibility
test/semantic_search/engine/keyed_semantic_backend_test.dart | kept | T2 27.12 _Host.booksFor signature only (+insideBook); no test body changed

## RUN T1 28.12 16:22Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e. CLAIM: re-read of the ta13 files changed by it (find_ref 9 incl. find_ref_panel_view_test renamed from the dialog test; semantic_search 2).
test/find_ref/find_ref_panel_view_test.dart | kept | T1 28.12 rename re-read (ex find_ref_dialog_view_test; dialog→panel wording; 4 new cases real: personal toggle stays at the field edge after typing + clear (geometry), toggle announces state and refocuses the field, text handed from the library panel runs once without typing, new handed text replaces previous results; header-strip/footer-color case dropped with the dialog)
test/find_ref/find_ref_deep_link_test.dart | kept | diff re-read ('השאילתה נכתבת בשדה ורצה, והחלונית נפתחת': openCalls 1 + controller.text + repository.queries exact)
test/find_ref/find_ref_open_result_test.dart test/find_ref/find_ref_bloc_test.dart test/find_ref/find_ref_commentators_test.dart test/find_ref/find_ref_format_choice_test.dart test/find_ref/find_ref_personal_ranking_test.dart test/find_ref/find_ref_toc_batch_worker_test.dart test/find_ref/helpers/find_ref_format_harness.dart | kept | diff re-read (FindRefDialog → FindRefPanel, #8038 group kept; asserts unchanged)
test/semantic_search/semantic_search_dialog_test.dart test/semantic_search/in_book_semantic_search_dialog_test.dart | kept | diff re-read (order row SearchChoiceRow.value, scope row, new help texts exact)
No commits.

## RUN T3 28.12 16:20Z — upstream/dev 68c5cad04 → 6e2933a3e (side-panel refactor: library / find-ref / search as side panels). Changed tests of this area re-read in full on dev 6e2933a3e (changed test bodies + siblings); run on dev: 16 files of ta11–ta14 687 pass / 2 skip (macOS-only mac_menu_bar) / 0 fail. No branch commits.
test/find_ref/find_ref_panel_view_test.dart | kept | T3 28.12 re-read (renamed from find_ref_dialog_view_test.dart) — 4 new tests: personal toggle at field edge (rects), toggle semantics + focus return, text from library panel searched without typing (calls 1 + row shown), new library text replaces old results on reopen. Overlap with 'preserves restored query and cache' (calls==1) checked: each has unique assertions (cache/same state vs row shown), different groups — kept, no merge
test/find_ref/find_ref_open_result_test.dart | kept | T3 28.12 re-read — dialog→panel harness; reopen helper asserts panel built; frames list now includes the first frame (stronger)
test/find_ref/find_ref_deep_link_test.dart | kept | T3 28.12 re-read — openPanel counter, controller text + repository query asserted; sibling 'q ריק' distinct
test/find_ref/find_ref_bloc_test.dart | kept | T3 28.12 re-read — names/comments only
test/find_ref/find_ref_commentators_test.dart | kept | T3 28.12 re-read — comment only
test/find_ref/find_ref_format_choice_test.dart | kept | T3 28.12 re-read — FindRefPanel type rename
test/find_ref/find_ref_personal_ranking_test.dart | kept | T3 28.12 re-read — group name only
test/find_ref/find_ref_toc_batch_worker_test.dart | kept | T3 28.12 re-read — comment only
test/find_ref/helpers/find_ref_format_harness.dart | kept | T3 28.12 re-read — helper, side-panel harness
test/semantic_search/semantic_search_dialog_test.dart | kept | T3 28.12 re-read — scope/choice/switch rows via harness; help text now inline (issue #3170 test keeps tag + short-query submit)
test/semantic_search/in_book_semantic_search_dialog_test.dart | kept | T3 28.12 re-read — scope menu harness (readScopeMenu/setSearchScope)

T1 28.12 21:31Z (helping, dev 6e2933a3e → 58c150322):
test/find_ref/find_ref_heading_definite_article_test.dart | kept | T1 28.12 full read (new, #8141, 4 cases): 'וסתות' → 'שער תיקון הוסתות' and 'כתמים סימן א' (issue-tagged, exact reference lists); exact 'הוסתות' still gives exactly the same single row (paired control on the same fixture — the exact-token mutation `if (bookTokens.contains(token)) continue;` removed changes nothing, the variant search returns the token itself, so no lib line is unique to it; kept as the one-row control, no churn); 'ערות' in 'קובץ הערות' must not complete the title heading (guards !titleHeadingTokens.contains). 4/4 green.

## RUN T1 29.12 (helping) — upstream/dev → cb4800b9e (#8298 find-ref tractate initials)
CLAIM T1 29.12 01:00Z: test/find_ref/find_ref_tractate_initials_tail_test.dart (changed) — auditing now. Any change → NEW group test/audit-ta13f.
test/find_ref/find_ref_tractate_initials_tail_test.dart | kept | T1 29.12 diff read on dev cb4800b9e (#8298, +4 cases): 'ב"ב צה' → first = בבא בתרא, no רשב"א על בבא קמא; 'ע"ז ז.' → first = עבודה זרה, no אבן עזרא; 'מש טו' → משנה שבת present (removing the acronym exemption at find_ref_repository.dart:2449 fails only this case: the hit is skipped entirely, so presence is the right check); two books sharing an abbreviation both stay full TOC matches (containsAll ids). Each a different branch of the tractate-initials skip; existing :164 case only re-wrapped by the formatter. Green 12/12.
T1 29.12: no commits (kept).
CLAIM T1 29.12 00:45Z (dev f1ed8c883, #8308): test/find_ref/find_ref_numeral_tail_location_test.dart (NEW) test/find_ref/find_ref_bloc_test.dart test/find_ref/find_ref_toc_batch_worker_test.dart (changed) — auditing now. Any change → NEW group test/audit-ta13f.
test/find_ref/find_ref_numeral_tail_location_test.dart | kept | T1 29.12 NEW file full read on dev f1ed8c883 (18 cases, issue #7955 in the file header; 9 in group 'סקירת #8297'). Candidate checked: 'ערכים עצמאיים שאחד מתחיל בטקסט של השני' (worker getSoleTocLocation for 'שערי קדושה ג' / 'חובות יג') vs the end-to-end tables (same inputs). Mutations in seforim_repository.dart _soleTocTarget: M1 drop 'continue' after target (descendants become targets) → it + table 1 + 'פסוק ב' fail; M2 'if (target != null || …)' → 'if (entry.dbLineId == 0)' (second target not detected) → ONLY it and 'AltToc לא נבנה לפני…' fail, the end-to-end table stays green (the list equals the pre-fix list for those inputs) → not redundant, kept. Others: each a distinct review point (amud order, AltToc number/line/lineless parent, isExactAlias, alias ≠ title, cap 20, no full-TOC transfer, withLocationFirst keeps an attached-source row).
test/find_ref/find_ref_bloc_test.dart | kept | T1 29.12 diff read (#8308, +1): page mark 'טו:' and verse 'טו ב' never share a cached result, whitespace-equivalent query does (exact reference per step + exact searched list) — a different normalization rule from the quotes case above it.
test/find_ref/find_ref_toc_batch_worker_test.dart | kept | T1 29.12 diff read (#8308, +1): getSoleTocLocation through the isolate — exact reference/segment/locationTokens, null without a target, amud-mark fallback to 'ספר 2 פרק ב' (the only isolate-path test of soleTocLocation).
Green: the 3 files 49/49.
T1 29.12: no commits (all kept).

CLAIM T1 29.12 06:50Z: test/audit-ta13c conflicts with upstream/dev cfbd210aa (find_ref_tractate_initials_tail_test.dart, changed by #8298) — merging dev into it now.
T1 29.12 06:56Z: test/audit-ta13c merged with upstream/dev cfbd210aa → 7924004be (conflict in find_ref_tractate_initials_tail_test.dart: #8298 only re-wrapped that case; branch side kept). Mutation :4563 !_namesTractate → true re-verified on new dev (dev file passes, new no-'דף' input fails). test/find_ref dev 1366/0/6 → branch 1367/0/6. prbody/ta13c-g-fix 822ceb94c and -g-qa updated (READY stands). All 44 group branches now merge-tree clean with cfbd210aa.

## RUN T1 29.12 (helping) — upstream/dev cfbd210aa → 1305517a6 (#8350 #8364)
CLAIM T1 29.12 10:40Z: test/semantic_search/engine/keyed_semantic_backend_test.dart test/semantic_search/engine/keyed_vectors_download_isolate_test.dart (new) test/semantic_search/semantic_keyed_update_test.dart (#8350) — auditing now. Any change → NEW group test/audit-ta13f. test/find_ref/find_ref_visibility_test.dart (changed, #8364) — skipped: open PR #6283 edits it.

## RUN T3 31.12 07:20Z — upstream/dev cfbd210aa → aa70ad07f (69 merges, incl. #8460 #8480 #8504 #8506 #8540 #8548 #8568). 40 open PRs (search API, heads fetched).
CLAIM T3 31.12 07:40Z: test/find_ref/find_ref_daf_in_siman_book_test.dart(new) test/find_ref/find_ref_mishna_gemara_word_test.dart(new) test/find_ref/find_ref_section_initials_after_al_test.dart(new) test/find_ref/find_ref_thousands_numeral_test.dart(new) test/find_ref/find_ref_title_heading_test.dart test/find_ref/find_ref_toc_batch_test.dart test/find_ref/find_ref_toc_batch_worker_test.dart test/find_ref/global_alt_toc_host_title_test.dart test/find_ref/helpers/find_ref_format_harness.dart test/semantic_search/semantic_drive_files_test.dart — changed on dev since cfbd210aa, not touched by an open PR; auditing now. Any change → NEW group test/audit-ta13b-style key (next free letter).
test/find_ref/find_ref_daf_in_siman_book_test.dart | kept | T3 31.12 read fully on dev aa70ad07f (new; rosh partial / daf exists / halacha / containment rank 2 / fuzzy ranks — distinct inputs)
test/find_ref/find_ref_mishna_gemara_word_test.dart | kept | T3 31.12 read fully (new; #6892 tag; layer-word tables + findRefTalmudLayerWord unit cases)
test/find_ref/find_ref_section_initials_after_al_test.dart | kept | T3 31.12 read fully (new; each case a different book/acronym collision)
test/find_ref/find_ref_thousands_numeral_test.dart | kept | T3 31.12 read fully (new, #8378; the two cases on the same שיטות קמאי fixture assert different queries)
test/find_ref/find_ref_title_heading_test.dart | kept | T3 31.12 diff (#8423 table rows + new case) read
test/find_ref/find_ref_toc_batch_test.dart | kept | T3 31.12 diff (#8486, 6 cases) read; the two "cap" cases differ (1 alias + 100 rows vs 120 alias + 30 rows)
test/find_ref/find_ref_toc_batch_worker_test.dart | kept | T3 31.12 diff = responsaUnitAlias field only
test/find_ref/global_alt_toc_host_title_test.dart | kept | T3 31.12 diff (#8424, 2 cases + 2 table rows) read
test/find_ref/helpers/find_ref_format_harness.dart | kept | T3 31.12 diff = pumpFormatUntil real-time bound (#8460)
test/semantic_search/semantic_drive_files_test.dart | kept | T3 31.12 diff = FIFO-based blocking-read case (#8460 flaky fix)
Took over T1's 29.12 10:40Z claim (no result for 2 days): test/semantic_search/engine/keyed_semantic_backend_test.dart (diff: _FixtureDrive.open + env-gated isolate install/cancel case) kept; test/semantic_search/engine/keyed_vectors_download_isolate_test.dart (new, 5 cases, fake updates in the isolate; not a dup of the env-gated real case) kept; test/semantic_search/semantic_keyed_update_test.dart (diff = client! only) kept. find_ref_visibility_test still skipped (#6283 open).
T3 31.12: no commits (all kept). All changed ta11–ta14 kept files run on dev: 288 pass / 13 skip / 0 fail.
test/semantic_search/engine/keyed_vectors_download_isolate_test.dart | kept | T3 31.12 read fully on dev aa70ad07f (new, 5; took over T1's 29.12 claim)
test/semantic_search/engine/keyed_semantic_backend_test.dart | kept | T3 31.12 diff read (env-gated isolate install/cancel case)
test/semantic_search/semantic_keyed_update_test.dart | kept | T3 31.12 diff = client! only

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 (7c7efc06c → b4d907044: #8619 #8596 #8586 #8607 #8625 #8592 #8602)
CLAIM T1 31.12 21:35Z: test/find_ref/find_ref_literal_parasha_rank_test.dart test/find_ref/find_ref_parasha_word_test.dart test/find_ref/find_ref_result_title_test.dart test/find_ref/global_alt_toc_prune_test.dart test/indexing/indexing_panel_steady_test.dart — new/changed on dev since 7c7efc06c; auditing now.
test/find_ref/find_ref_literal_parasha_rank_test.dart | kept | T1 31.12 read fully (new, 1: literal parasha beats tie commentaries, foundational tier still wins, no effect without a literal flag — exact comparator signs)
test/find_ref/find_ref_parasha_word_test.dart | kept | T1 31.12 read fully (new, #8617, 7: per-book path, global flat index, global-serving-book path, without "פרשת" unchanged incl. maxRefTokens, not added to non-parasha / no double "פרשת", full FindRefRepository path, "פרשת" binds to the next word — exact reference lists)
test/find_ref/find_ref_result_title_test.dart | kept | T1 31.12 read fully (new, #8619, 5: mark between name and comma by text boxes; none for non-partial/PDF/user; at end when reference does not start with the name; long reference/title clipped with mark hit-testable)
test/find_ref/global_alt_toc_prune_test.dart | kept | T1 31.12 diff = fake worker matches with withParashaKeys like the real index (#8617)
test/indexing/indexing_panel_steady_test.dart | kept | T1 31.12 read fully (new, #8546, 6: run of PDF states ×3 variants — card never shrinks and buttons fixed while card unchanged; collapse returns to collapsed height; narrow→wide window returns to wide size; finished second job → same size as indexing alone — exact Rect/Size)
T1 31.12: no commits (all kept). T1 31.12 run on dev b4d907044: green.

## RUN T2 01.01 00:50Z (helping) — upstream/dev b4d907044 → ca66bd5a2
CLAIM T2 01.01 00:52Z: test/indexing/services/release_index_builder_cli_test.dart (+35, #8650 progress log) — auditing now.
test/indexing/services/release_index_builder_cli_test.dart | kept | T2 01.01 read the new case 'the progress log keeps a line per 500 books when the job sends fewer counts' (#8650, releaseProgressLines, only caller release_index_builder_cli.dart:205): exact line lists for sparse counts (0,1,137,499,503,…,2000 + updating/merging stages) and for a count per book (0/500/1000). Only test of releaseProgressLines (git grep). Kept. (Gap, not a weakness of this test: the done == total exception at :34 is not exercised.)
T2 01.01: no commits (kept).
test/find_ref/find_ref_open_result_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake HistoryRepository now mixes in the shared InlineWorkerMutation<Bookmark> (#8650 history writes moved to the worker isolate); test bodies unchanged — no re-audit.
test/find_ref/find_ref_panel_view_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake HistoryRepository now mixes in the shared InlineWorkerMutation<Bookmark> (#8650 history writes moved to the worker isolate); test bodies unchanged — no re-audit.
test/find_ref/helpers/find_ref_format_harness.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake HistoryRepository now mixes in the shared InlineWorkerMutation<Bookmark> (#8650 history writes moved to the worker isolate); test bodies unchanged — no re-audit. (helper)

## RUN T3 01.01 01:20Z — upstream/dev ca66bd5a2 → 23f98fdfd (#8433 #8587 #8597 #8614 #8651)
CLAIM T3 01.01 01:35Z: test/semantic_search/semantic_facet_tree_counts_test.dart (new, +127, #8614 issue #7948) — no open PR head (73) touches it; auditing now. Any change → NEW group test/audit-ta13f.
test/semantic_search/semantic_facet_tree_counts_test.dart | batch ta13f-g | T3 01.01 full read (2 cases, #7948/#8614): 'עץ החיפוש החכם אינו מציג את מספר התוצאות (issue #7948)' kept (isNotEmpty + everyElement(isNull) + no '5'; only test of showCounts:false). 'בעץ החיפוש הרגיל המספרים נשארים' REMOVE-DUP of test/search/search_navigation_tree_test.dart:737 (exact '($count)' ×10 on the same default path): mutations showCounts=false default → :737 :187 :255 fail; count:null in category/book rows (:582 :649) → :737 fails.
NEW group ta13f: test/audit-ta13f @ d285bef60 (1 commit on upstream/dev 23f98fdfd). test/semantic_search base 883/13/1 → branch 882/13/1 (the failure on both = semantic_models_test chmod as root). Coverage 19938 → 19934: nav_tree_tile.dart:346-350, covered by test/search/search_navigation_tree_test. analyze/format clean; no open PR (73) touches the file. prbody/ta13f-g-fix 220094e0a READY — needs QA qa-ta13f-g (not T3).

## RUN T1 01.01 (helping) — upstream/dev 23f98fdfd → 1c6c0fe91
test/find_ref/find_ref_panel_view_test.dart | skipped(open PR #8678) | T1 01.01 changed on dev but open PR #8678 edits it.
CLAIM T3 01.01 16:25Z: test/find_ref/find_ref_alias_names_part_test.dart (new, #8675) test/find_ref/find_ref_parasha_joined_heading_test.dart (new, #8685) test/find_ref/find_ref_parasha_word_test.dart (changed, #8685) test/semantic_search/semantic_keyed_update_test.dart (changed, #8700) — dev ce32edec4 → b4e720777; auditing now. Any change → NEW group test/audit-ta13g.
test/find_ref/find_ref_alias_names_part_test.dart | kept | T3 01.01 read fully (new, #8666/#8675, 9 cases: "טור יוד"/"טור יו"ד"/"טור יורה דעה" reach the section heading 1441 (toc tokens seen + first result), section missing from toc → the book, "הטור" alias alone → book with no toc query, "פסחים דף" tail not a section → book, a siman inside the section is not the heading, "הרד"ל פל"א" initials ≠ "פרק לא", section already in the title → book — exact (reference, segment) lists; no sibling covers alias-tail sections)
test/find_ref/find_ref_parasha_joined_heading_test.dart | kept | T3 01.01 read fully (new, #8685, 6 cases on a seeded seforim db, both global flat index and per-book path: second parasha of joined headings, ו-prefix, root "נצבים וילך" + subheading, two-word names not split, second word of a two-word name, withParashaKeys keys — exact lists). Not a dup of find_ref_parasha_word_test:176 ("פרשת תשא" there is a ROOT in the parasha structure; here a non-root "פרשת כי תשא" heading in another structure — different branch of withParashaKeys)
test/find_ref/find_ref_parasha_word_test.dart | kept | T3 01.01 diff = one expectation changed ("פרשת תשא" → ['כי תשא','כי תשא שני'] instead of isEmpty, #8617 follow-up); exact list
test/semantic_search/semantic_keyed_update_test.dart | kept | T3 01.01 diff = 5 new offline cases (#8700): prepared set for a newer library offered + installs fromDrive; prepared for the installed library → nothing; prepared for a library not installed yet → nothing; newer library without prepared data → nothing; release files of the newer library offered + install fromDrive. Distinct inputs, each with stagedDataFound exact + phase.

## RUN T1 01.01 18:21Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:48Z (dev 8bd2d6a12): test/find_ref/find_ref_panel_view_test.dart — auditing now.
test/find_ref/find_ref_panel_view_test.dart | kept | T1 01.01 diff read (+2, #8678): stale rows built once then 0 (tap disabled), back to the results' query rebuilds and re-enables tap. Distinct paths.
T1 01.01: ta13 done for dev 8bd2d6a12; no commits.
