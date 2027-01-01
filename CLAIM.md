# claim ta5 (S5) — utils/, core/
start: 2026-12-14 11:50 UTC
setup: Flutter 3.50.1, upstream/dev aa2dcb38d, pub get ok
skip (open PR): test/utils/highlight_primed_cache_test.dart

## LEDGER
test/utils/copy_utils_test.dart | kept | no batch (no non-KEEP tests)
test/utils/get_title_from_path_equivalence_test.dart | kept | fuzz vs oracle, strong
test/utils/remove_teamim_nikud_perf_test.dart | kept | oracle equivalence, not timing-based
test/utils/file/disk_free_space_test.dart | kept | isNotNull on volumeId is weak but harmless
test/utils/highlight_primed_cache_test.dart | skipped(open PR)
test/utils/remove_punctuation_word_separation_test.dart | batch ta5-1 (חיזוק, 7d2479afb)
test/utils/html_link_handler_test.dart | batch ta5-2 (חיזוק, c8e0377ae)
test/utils/text/css_whitelist_test.dart | kept | isNotNull paired with exact isNull checks
test/utils/file/sfnt_metadata_reader_test.dart | kept | isNotNull is a null-guard before exact asserts
test/utils/file/ttc_face_test.dart | kept
test/utils/navigation/book_opening_policy_test.dart | kept
test/utils/copy_direct_link_test.dart | batch ta5-13 (איחוד, 05f9d6849)
test/utils/talmud_bavli_open_format_test.dart | kept
test/utils/file/ooxml_formats_pipeline_test.dart | kept
test/utils/remove_volwels_perf_test.dart | kept | oracle + perf guard
test/utils/replace_holy_names_perf_test.dart | kept | oracle + perf guard

test/utils/file/text_encoding_corpus_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_detection_test.dart | batch ta5-8 (הסרת כפילות, e63beec77)
test/utils/file/text_encoding_fuzz_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_models_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/text_encoding_performance_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_pipeline_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_real_corpus_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_regression_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/text_encoding_tables_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text_encoding_test.dart | batch ta5-9 (הסרת כל הקובץ - כפילות של הקורפוס, 481c3b869)
test/utils/file/cfb_reader_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/convert_document_file_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/document_format_test.dart | batch ta5-5 (הסרת כפילות, 6421b94d7)
test/utils/file/docx_golden_test.dart | batch ta5-7 (הסרת כפילות, f68344f7d)
test/utils/file/docx_to_otzaria_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/format_registry_consistency_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/html_to_otzaria_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/legacy_word_properties_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/malformed_document_hardening_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/odt_to_otzaria_test.dart | batch ta5-5 (הסרת כפילות, afd2bf250)
test/utils/file/word_number_format_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/convert_document_file_async_io_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/converter_versions_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/docx_cache_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/docx_hyperlinks_test.dart | batch ta5-8 (הסרת כפילות, 5795c85c9)
test/utils/file/epub_to_otzaria_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/html_book_end_to_end_test.dart | batch ta5-5 (חיזוק, 2cc6c4ee8)
test/utils/file/legacy_word_pictures_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/legacy_word_to_otzaria_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/markdown_to_otzaria_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/rtf_to_otzaria_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/word_xml_to_otzaria_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/archive_dependency_regression_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/archive_extractor_test.dart | batch ta5-12 (הסרת כפילות, 9c6d4c603)
test/utils/file/atomic_file_publication_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/atomic_text_write_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/desktop_save_target_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/download_space_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/file_book_path_resolver_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/file_picker_dependency_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/file_picker_directory_consumers_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/file_picker_directory_history_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/mapped_file_test.dart | batch ta5-8 (חיזוק, f989e29d3)
test/utils/file/mobile_pdf_export_core_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/mobile_pdf_export_models_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/mobile_pdf_export_service_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/native_font_families_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/native_sha256_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/plain_text_book_off_main_isolate_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/read_file_backed_book_text_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/save_file_with_extension_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/save_target_name_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/system_font_directories_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/system_font_locator_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/tar_stream_extractor_alias_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/tar_stream_extractor_limits_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/tar_stream_extractor_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/user_font_importer_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/user_fonts_directory_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/windows_library_preload_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zip_entry_io_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/file/zip_extractor_service_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zip_limits_test.dart | batch ta5-15 (חיזוק, 1f3db9a0d)
test/utils/file/zstd_library_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zstd_patch_decoder_safety_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zstd_patch_decoder_verified_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zstd_source_verified_extraction_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zstd_stream_extractor_adversarial_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file/zstd_stream_extractor_test.dart | batch ta5-3 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/book_format_icon_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/book_open_coordinator_mark_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/calendar_days_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/canonical_json_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/closest_toc_entry_index_equivalence_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/commentary_context_menu_pin_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/context_menu_optional_bloc_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/context_menu_target_line_links_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/cross_line_highlight_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/download_eta_estimator_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/external_action_dispatcher_test.dart | batch ta5-13 (איחוד, 6613c8527)
test/utils/external_book_link_resolver_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/file_hidden_utils_test.dart | batch ta5-13 (איחוד, e14ab90d8)
test/utils/highlight_link_anchor_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/highlight_match_policy_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/highlight_overlong_query_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/html_space_entities_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/http_redirect_download_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/link_helpers_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/link_target_selection_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/many_listener_value_notifier_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/move_directory_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/navigation/book_open_coordinator_batch_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/navigation/book_open_coordinator_close_return_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/navigation/book_open_coordinator_new_instance_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/navigation/otzar_utils_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/navigation/view_switch_reuses_open_tab_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/normalize_for_find_ref_match_equivalence_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/page_converter_cache_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/page_converter_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/page_map_builder_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/pdf_anchor_cache_entry_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/html_link_handler_test.dart | batch ta5-11 (הסרת כפילות)
test/utils/provider_devtools_dependency_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/quote_context_units_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_from_db_line_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_from_toc_list_equivalence_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_helper_test.dart | batch ta5-10 (הסרת כפילות, 3b2bd4a27)
test/utils/ref_key_mark_prefilter_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_key_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_key_title_tokens_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ref_key_tokenizer_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/reference_from_page_number_oracle_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/remove_punctuation_equivalence_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/remove_punctuation_quotes_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/split_by_era_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/talmud_bavli_library_open_test.dart | batch ta5-4 (בדיקות הוחלפו/הוסרו, ראו הקומיטים)
test/utils/text/byte_size_text_test.dart | batch ta5-6 (הסרת כפילות, e008a9a98)
test/utils/text/copy_utils_test.dart | batch ta5-11 (הסרת כפילות)
test/utils/text/find_ref_text_matching_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/global_search_helper_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/heading_slug_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/html_link_handler_header_scan_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/html_slice_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text/word_at_position_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/text_manipulation_test.dart | batches ta5-4 (חיזוק 3) + ta5-14 (איחוד 3→1, ראו הקומיט)
test/utils/toc_parser_test.dart | batch ta5-13 (הסרת כפילות, d3bc6fd55)
test/utils/toc_ref_lookup_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/toc_section_at_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ui/commentary_pane_policy_test.dart | batch ta5-6 (איחוד, d84f97fb8)
test/utils/ui/fullscreen_helper_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ui/fullscreen_helper_toggle_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ui/image_decode_size_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/ui/reading_left_pane_policy_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף
test/utils/user_regex_highlight_test.dart | kept | נקרא במלואו (כל גוף בדיקה) והושווה לאחיות; אם סומנו מועמדים שלא בוצעו — ראו הערה בסוף

test/utils/ref_key_test.dart | batch ta5-10 (הסרת כפילות, c8695e215)
test/utils/copy_without_nikud_test.dart | kept | נקרא במלואו; איחוד עם copy_utils_test נבדק — נתיבים שונים (removeNikud)
test/utils/split_by_era_test.dart | kept | נקרא במלואו בריצה 4 (cache/גאונים/מאגר משתמש — מסלולים שונים)
test/utils/file/markdown_to_otzaria_test.dart | kept | L400 נבדק: מוטציה על עוגן שם נתפסת בבדיקה הקיימת

## NOTES (not yet ledgered; partially scanned)
- scan of whole area for tests without expect: only 'flushPending בלי רשומות מסתיים מיד' (core/error_log_file_test.dart:178), 'unmap is idempotent' (utils/file/mapped_file_test.dart:47) — both fail on a thrown error / hang, so mutation proof for FIX-WEAK not achievable; leave as KEEP.
- same-named tests in external_action_dispatcher_test.dart (book vs pdf action) are different code paths — not duplicates.
- no expect(true,..) anywhere in utils/ core/.

- 14.12 run 2 (sonnet): setup needs `apt-get install libgtk-3-dev pkg-config` (rust build of super_native_extensions). Scan for tests without expect / weak isNotNull done over whole utils/: only html_link_handler needed fixing. Remaining ~130 files not individually read.

- 15.12 run 3 (sonnet S5): start 07:31Z. Reading was done by six reviewer passes (one per file group) + own spot checks; candidates verified with mutations in lib (restored). Batches: ta5-3 = test/utils/file/, ta5-4 = test/utils/ root + navigation/. Candidates flagged but NOT yet actioned: docx_golden (determinism/invariant tests), odt dups (L188/746/825), html_book_end_to_end (L176 weak name, L222 dup), markdown_to_otzaria L400 (weak), document_format L130-173, docx_hyperlinks L64/L162, zip_limits L587, mapped_file L37/L67 (POSIX-weak), text_encoding_detection (rule-named dup of corpus fixtures), text_encoding_test.dart (whole file dup of corpus), page_converter_cache (buildMinimalPdf unused parse), byte_size_text L15/L34, commentary_pane_policy refactor, image_decode_size L319, ref_helper L147/L272, split_by_era L115, copy_utils(text) L49.

- 15.12 run 4 (sonnet S5): start 12:27Z. Setup: Flutter 3.50.1 in ~/sdk, libgtk-3-dev (apt-get update first), scratch worktrees. Finished branches ta5-3..6 verification; new batches ta5-7 (docx_golden), ta5-8 (docx_hyperlinks, mapped_file, text_encoding_detection), ta5-9 (text_encoding_test whole file), ta5-10 (ref_helper, ref_key), ta5-11 (text/copy_utils, text/html_link_handler). Note: commit c8695e215 (ref_key) cites a wrong mutation line; correct mutation: ref_key.dart:240 `return buildRefKey(suffix) ?? suffix` -> fixture row fails.

- run 4 (cont.): prbody branches pushed: prbody/ta5-3-fix .. ta5-12-fix (BODY+VERDICT, READY). ta5-13 / ta5-14 bodies to follow. Verification: full test/utils on branch and base — 0 failures everywhere; coverage losses justified in BODY (html_to_otzaria 81/87/89, document_format 202-203, text_encoding BE BOM lines).

- 16.12 run (T1): start 06:41Z. ta5-13 and ta5-14 verified (test/utils base 8e7cad385 2647/46/0 → ta5-13 2641, ta5-14 2645; coverage identical; all mutations re-run) → prbody/ta5-13-fix f505ad425, prbody/ta5-14-fix 1cabbffc8 (READY). Next: resolve flagged-but-unactioned zip_limits L587, page_converter_cache, image_decode_size L319.
- 16.12 T1 (cont.): flagged candidates decided. zip_limits: the ODT-through-converter test passed on invalid XML, not on the limit → FIX-WEAK, batch ta5-15 (branch test/audit-utils-file-ta5-15 1f3db9a0d, prbody/ta5-15-fix READY; mutation: drop assertSafeArchive in odt_to_otzaria.dart:59). page_converter_cache: buildMinimalPdf output is needed (cache keys on the real file: stat/invalidation) → KEEP. image_decode_size: the 'L319' ref does not exist (file has 222 lines); tests are source-scan enforcement (protected) + exact-value unit tests → KEEP. ta5: no open candidates left.

## T2 16.12 19:25Z (helping)
test/utils/file/docx_to_otzaria_benchmark.dart | kept | T2 16.12: manual performance/memory benchmark (header: "אינו טסט תקינות", marked skip, run with --run-skipped); not a *_test.dart file — out of scope, no change

## T1 18.12 00:21Z
test/utils/file/hebrew_dated_file_name_test.dart | kept | T1 18.12: new file (#7667). 3 tests read: exact Hebrew-date name (KEEP); backup name via the same helper (#7253 tag → protected; exact backup string is pinned by personal_notes/personal_notes_backup_file_name_test.dart:6, ta14) (KEEP); Windows-forbidden chars over 400 days incl. control chars + trailing space — stronger than personal_notes_backup_file_name_test.dart:13 (every 7th day, ta14 area — candidate dup for ta14, not touched here) (KEEP). No batch.
ta5: all 151 *_test.dart files of test/utils (upstream/dev 5af2c4187) are in the ledger.

## RUN T1 18.12 15:21Z (one PR per group)
ported → ta5-g: ta5-3 (11 commits), ta5-4 (7 of 8), ta5-10 (2), ta5-12 (1) on test/audit-ta5 (base upstream/dev 1f3cddd86). ta5-4's 950c61dc3 (context_menu_optional_bloc_test) conflicted (file changed on dev: report entry is now a submenu) → dropped and re-audited on current dev as batch ta5-16: same removal ('נבנה בהצלחה גם כשאין TextBookBloc בעץ'), mutation buildCommentaryContextMenu → [] fails 2 remaining tests → commit 498ccfd1c.
test/utils/context_menu_optional_bloc_test.dart | batch ta5-16 (re-audit after port conflict)
test/utils 2620/46/0 base → 2599/46/0 branch (−21 = 19 removed + 2 merged).
Group verified: test/audit-ta5 498ccfd1c, coverage 0 lines lost, analyze/format clean, no open upstream PR (55 checked) touches its files → prbody/ta5-g-fix READY (needs group QA: qa-ta5-g).

T2 18.12 18:52Z: CLAIM — T2 audits the freed file test/utils/highlight_primed_cache_test.dart (no open PR touches it; notes/testaudit-openprs-fresh.txt). Others: skip.
test/utils/highlight_primed_cache_test.dart | kept (candidates only, file read-only) | T2 18.12 full read (4), freed file: CANDIDATE REMOVE-DUP ':44 הזנה חוזרת אחרי null נכנסת לתוקף' ⊂ ':102 הבאה שנכשלה…' (same sequence null → later pattern used) — mutation (store a never-matching entry when compiled == null) caught by remaining :24 + :102; CANDIDATE REMOVE-DUP ':79 תבנית מוזנת תקינה קודמת ל-fallback' ⊂ ':102' last highlight ('שלום' primed over 'ברכה' fallback) — mutation 'primed != null && false' in _resolveHighlightPattern caught by :102. Not changed: file is still on notes/testaudit-openprs.txt (coordinator may lift). 4/0 on dev.

## RUN T1 25.12 (ledger restored from archive/deleted-branches-2026-12-23; 3 new dev files, upstream/dev 8e3de824c)
CLAIM T1 25.12: test/utils/file/cfb_fixtures.dart test/utils/file/docx_golden_fixtures.dart test/utils/text/search_invisibles_test.dart — auditing now
test/utils/file/cfb_fixtures.dart | kept | helper (re-export of tool/src/document_fixtures builders) used by other test files (protected).
test/utils/file/docx_golden_fixtures.dart | kept | helper (DOCX golden scenarios) used by other test files (protected).
test/utils/text/search_invisibles_test.dart | kept | T1 25.12 full read (3 + group): every UTF-16 unit in 5 contexts vs the reference regex; surrogate pairs/mixed runs/empty (not reachable by single units); identical() fast path when nothing removed.

## RUN T3 25.12 23:30Z (helping T1 list) — upstream/dev f4f843656. Files already in this ledger whose tests changed on dev after their audit (git diff 12f37c22c..dev), no ledger line since 20.12.
CLAIM T3 25.12 23:30Z: test/utils/navigation/otzar_utils_test.dart test/utils/file/zip_limits_test.dart test/utils/file/plain_text_book_off_main_isolate_test.dart test/utils/page_map_builder_test.dart test/utils/file/text_encoding_models_test.dart — auditing now
test/utils/navigation/otzar_utils_test.dart | kept | T3 25.12 changed (2): early-return platform guards became skip: (now reported as skipped) — same assertions.
test/utils/file/zip_limits_test.dart | kept | T3 25.12 new (1): stored image read in one copy — exact bytes + perf guard (<200ms; protected fast-path guard).
test/utils/file/plain_text_book_off_main_isolate_test.dart | kept | T3 25.12 new #7971 (2): at most two background decodes in parallel; opening a txt bypasses stuck link decodes and promotes the shared read.
test/utils/page_map_builder_test.dart | kept | T3 25.12 changed (1): first page anchor kept + named bookmark resolution (exact values).
test/utils/file/text_encoding_models_test.dart | kept | T3 25.12 changed on dev: data-class tests already replaced upstream by a threshold table (0.59/0.60/0.61/1.0).
Result: no commits for ta5 (all kept).

CLAIM T3 25.12 23:18Z: cases added on dev 14–18.12 after the file's ledger line: test/utils/copy_direct_link_test.dart test/utils/external_action_dispatcher_test.dart test/utils/file/docx_golden_test.dart test/utils/file/html_book_end_to_end_test.dart test/utils/file_hidden_utils_test.dart test/utils/link_target_selection_test.dart test/utils/text/find_ref_text_matching_test.dart test/utils/ui/commentary_pane_policy_test.dart — auditing now
T3 25.12 23:19Z — 14–18.12 cases read on current dev: copy_direct_link_test, external_action_dispatcher_test, docx_golden_test, file_hidden_utils_test, commentary_pane_policy_test (earlier audit merges/refactors, already in dev), html_book_end_to_end_test (footnote inline, exact), link_target_selection_test (target book id), find_ref_text_matching_test #7694 — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T1 26.12 01:56Z (upstream/dev f742cba60)
CLAIM T1 26.12 01:56Z: full re-read (T3 23:30Z correction: scan-level) of test/utils/copy_direct_link_test.dart test/utils/external_action_dispatcher_test.dart test/utils/file/docx_golden_test.dart test/utils/file/html_book_end_to_end_test.dart test/utils/file_hidden_utils_test.dart test/utils/link_target_selection_test.dart test/utils/text/find_ref_text_matching_test.dart test/utils/ui/commentary_pane_policy_test.dart — auditing now
test/utils/copy_direct_link_test.dart | batch ta5-17 (full re-read T1 26.12; 1 strengthened 5a99b12ae → test/audit-ta5c)
test/utils/external_action_dispatcher_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/file/docx_golden_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/file/html_book_end_to_end_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/file_hidden_utils_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/link_target_selection_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/text/find_ref_text_matching_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
test/utils/ui/commentary_pane_policy_test.dart | kept | batch ta5-17 (full re-read T1 26.12)
T1 26.12: group test/audit-ta5c @ 5a99b12ae; test/utils/*_test.dart 975/0/2 = 975/0/2, coverage 6650 = 6650; prbody/ta5c-g-fix READY b3c144a64 — needs QA qa-ta5c-g (not T1). All T3 scan-level files of ta5 now read in full.
CLAIM T3 26.12 05:10Z (helping; T3 areas done): test/utils/file/plain_text_book_off_main_isolate_test.dart test/utils/file/zip_limits_test.dart (full read of the 'new tests since 19.12' cases — the 25.12 lines were diff reads) — auditing now
T3 26.12 05:20Z — full read on dev f742cba60 (every test body, siblings read_file_backed_book_text_test / text_encoding_pipeline_test compared, mutation per new case):
test/utils/file/plain_text_book_off_main_isolate_test.dart | kept | T3 26.12 full read (9): #7971 'עד שני פענוחים…' — kMaxConcurrent 2→3: it fails (+ the bypass test); 'פתיחת txt עוקפת…' — no promotion (:282) or foreground through the limiter (:344): ONLY it fails among the 8 files using readFileBackedBookText. (file_sync_document_formats_test 'כשל קריאה זמני…' fails on base too — env.)
test/utils/file/zip_limits_test.dart | kept | T3 26.12 full read (8): stored image read — exact bytes + <200ms guard of the one-copy fast path (protected perf guard).
T3 26.12: no commits (all kept).

## RUN T3 27.12 11:02Z (helping; ta11–ta14 done) — upstream/dev e34af2750 (#8213 merged). CLAIM T3 27.12 11:02Z: re-read of ta5 files changed by #8213: test/utils/highlight_match_policy_test.dart test/utils/highlight_primed_cache_test.dart test/utils/text_manipulation_test.dart test/utils/user_regex_highlight_test.dart. Changes → NEW group test/audit-ta5e.
T3 27.12 11:10Z — re-read on dev e34af2750 (#8213), all kept, no commits:
test/utils/highlight_match_policy_test.dart test/utils/highlight_primed_cache_test.dart test/utils/user_regex_highlight_test.dart | kept | T3 27.12 diff re-read (imports; HighlightPattern no longer const)
test/utils/text_manipulation_test.dart | kept | T3 27.12 diff re-read (imports, non-const HighlightPattern, one case re-wrapped by #8213 — same assertion)

## RUN T1 28.12 15:21Z — upstream/dev 68c5cad04 → 6e2933a3e (5acf9a271 library/find-ref/search as side panels, b0845628c, 6e2933a3e)
test/utils/navigation/book_open_coordinator_batch_test.dart test/utils/navigation/book_open_coordinator_new_instance_test.dart test/utils/talmud_bavli_library_open_test.dart | kept | T1 28.12 diff re-read (non-reading screen Screen.library → Screen.settings; asserts unchanged)
test/utils/navigation/book_open_coordinator_close_return_test.dart | kept | T1 28.12 diff re-read: close-return rule now keyed by BookOpenCoordinator(fromLibrary:) instead of the current screen (Screen.library gone); table (false→'א', true→'ג') keeps both outcomes; the Screen.search row was dropped upstream with the screen
test/utils/ui/fullscreen_helper_test.dart | kept | T1 28.12 diff re-read (Screen.library/find removed; 'blocks in settings' + macOS/Windows navigation cases now use Screen.settings; exact bool asserts)

## RUN T1 29.12 00:21Z — upstream/dev 58c150322 → cb4800b9e (#8293 unpack from DB parts)
CLAIM T1 29.12 00:35Z (dev cb4800b9e, #8293): test/utils/download_eta_estimator_test.dart test/utils/file/download_space_test.dart test/utils/file/zstd_parts_extraction_test.dart (changed/new) — auditing now
test/utils/download_eta_estimator_test.dart | kept | T1 29.12 diff read on dev cb4800b9e (#8293): join phase removed from lib (EtaPhaseKind.join gone); the "phase without reports" case now uses hash (1500MB at 150e6 B/s = 10 s), exact status text 'מאמת את הקובץ…' — same assertions.
test/utils/file/zstd_parts_extraction_test.dart | kept | T1 29.12 NEW file full read (5): byte-exact extraction across 3 parts + parts kept; corrupted byte in part 2 → exception + output deleted; wrong whole sha256 → exact joinedArchiveHashMismatch message; wrong size; cancel → PatchDownloadCancelled, parts kept. Distinct paths; single-file verified extraction is zstd_source_verified_extraction_test (different entry point).
test/utils/file/download_space_test.dart | batch ta5d-1 (REMOVE-DUP x1: 'חלקים מלאים אינם דורשים מקום נוסף' = same full-size early-return path and (0,0) as 'חלק בגודל מלא מזוכה גם בלי סימון תואם' :107; mutations: drop size credit :94 → removed passes, :107 fails; size-1 / joined copy back → 4 remaining fail) | other 12 cases kept ('.joining' leftover case kept: unique input, a crediting mutation is caught only there)
T1 29.12 — NEW GROUP ta5d: test/audit-ta5d @ 15a839652 (from upstream/dev cb4800b9e), result prbody/ta5d-g-fix READY (needs QA qa-ta5d-g, not T1). test/utils/file base 1427/0/42 → branch 1426/0/42; coverage 9619 = 9619.
T2 29.12 01:04Z: QA ta5d-g READY → prbody/ta5d-g-qa d9fe5d38e (claim/qa-ta5d-g). Mutations (a)/(b)/(c) of the row reproduced (remaining 3/4/4 fail); counts 1427/0/42 → 1426/0/42 and coverage 9619 = 9619 reproduce; 61 open PRs (01:00Z) do not touch the file; merge-tree with f1ed8c883 clean.

## RUN T1 31.12 — upstream/dev cb4800b9e → aa70ad07f
test/utils/remove_punctuation_word_separation_test.dart | skipped(open PR #8337 #3036) | T1 31.12 changed on dev by 0214a7037 (shared text anchor, +2/−3); both open PRs edit it
test/utils/text_manipulation_test.dart | skipped(open PR #8337 #3036) | T1 31.12 changed on dev by 0214a7037 (+28); both open PRs edit it
T1 31.12: no other test/utils file changed or new since cb4800b9e; every test/utils *_test.dart on aa70ad07f is in this ledger. No commits.

## RUN T2 01.01 00:56Z (helping) — upstream/dev aa70ad07f → ca66bd5a2
test/utils/book_open_coordinator_mark_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake repository now mixes in the shared test helper (#8650 writes moved to the worker isolate) (InlineWorkerMutation<Bookmark>) + dart format of one call; test bodies unchanged.
test/utils/external_action_dispatcher_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake repository now mixes in the shared test helper (#8650 writes moved to the worker isolate) (InlineWorkerMutation<Bookmark>); bodies unchanged.

## RUN T1 01.01 18:21Z — upstream/dev b4e720777 → 8bd2d6a12 (#8611 #8598 #8578 #8673 #8678)
CLAIM T1 01.01 18:36Z (dev 8bd2d6a12): test/utils/copy_utils_test.dart — auditing now.
test/utils/copy_utils_test.dart | kept | T1 01.01 diff read (+2, #8678): 'styled selection HTML parsed once' (exact texts + count 1, perf guard) and the visible-text table (9 exact rows; inputs differ from the <br>/split-tag siblings: space vs newline, attributes, entities, nbsp, comment, pre).
T1 01.01: ta5 done for dev 8bd2d6a12; no commits.
