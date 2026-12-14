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
