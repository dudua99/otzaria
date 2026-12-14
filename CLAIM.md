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
