# claim ta10 (S10)
start: 2026-12-14 11:50 UTC

Scope note: an automated assertion scan was run over all ~3137 tests of the area (no-assert tests, single weak assert, duplicate names, tiny tests). It flagged no obvious no-op; the area is high quality. Only files listed below were read in full. The rest of the area is NOT yet audited — the next run continues from here (do not treat unlisted files as audited).

## LEDGER
test/tabs/models/docx_book_wrap_test.dart | batch ta10-1 (REMOVE-DUP x1)
test/tabs/models/epub_book_wrap_test.dart | kept
test/tabs/models/pdf_tab_risk_flag_test.dart | kept
test/tabs/models/text_tab_lazy_bloc_test.dart | kept
test/tabs/models/commentators_tab_lazy_bloc_test.dart | kept
test/tabs/models/reading_navigation_history_persistence_test.dart | kept
test/tabs/bloc/active_pane_test.dart | kept
test/tabs/bloc/pane_events_test.dart | kept
test/work_status/work_status_cubit_test.dart | kept
test/work_status/indexing_economy_test.dart | kept
test/work_status/external_link_work_status_overlay_test.dart | kept
test/update/windows_installer_test.dart | kept
test/update/update_ready_messages_test.dart | kept
test/shamor_zachor/widgets/error_boundary_single_retry_test.dart | kept
test/reports/qa_book_pre_close_test.dart | batch ta10-2 (REMOVE-DUP x2) branch test/audit-reports-ta10-2 7a9c26a8a, prbody/ta10-2-fix
test/reports/report_draft_pre_close_test.dart | kept
test/services/data_collection_library_version_test.dart | kept
test/services/geonim_era_test.dart | kept
test/services/support_organizations_test.dart | kept
test/user_content_import/import_lookup_cache_test.dart | kept
test/user_content_import/user_book_versions_test.dart | kept

NOTES (run 2, 14.12 15:xx): env needs `apt-get install -y libgtk-3-dev` for tests (native assets build). Flutter 3.50.1 in /home/user/flutter. Scans (no-assert tests, identical bodies) found nothing further. Next: look for overlap between other test/reports/qa_* and the non-qa files (qa_app_draft_database_test vs report_draft_store_test / app_report_draft_lifecycle_test; qa_book_delivery_revision, qa_book_source, qa_link_target_*), then tabs/, personal_notes/ (skip open-PR files).
test/reports/qa_app_draft_database_test.dart | batch ta10-2 (REMOVE-DUP x1; branch head c52c45eee) — other 15 tests read only by name, not fully audited
test/tabs/models/tool_tab_test.dart | batch ta10-3 (איחוד x1) branch test/audit-tabs-models-ta10-3 501aa98a8, prbody/ta10-3-fix
test/tabs/models/tab_clone_independence_test.dart | kept
test/reports/qa_app_draft_database_test.dart(rest) , report_draft_store_test.dart, app_report_draft_lifecycle_test.dart | kept (checked overlap by name; remaining qa tests exercise real bloc/db integration, not duplicated)
NOTES (run 3): env setup: Flutter 3.50.1 tarball from storage.googleapis.com, apt-get update before libgtk-3-dev. Next: tabs/bloc/tabs_bloc_test.dart (4130 lines), personal_notes/ (skip #7256 files), app_report/, shamor_zachor/.

## RUN 4 (15.12 07:31-~08:15 UTC, S10) — reading delegated to 6 read-only readers (each read every test body of its slice); candidates verified by me only where noted
batches: ta10-4 services (branch test/audit-services-ta10-4 0fe71fc5b, REMOVE-DUP x4), ta10-5 tabs (test/audit-tabs-ta10-5 154de6d97, x3), ta10-6 update (test/audit-update-ta10-6 5e9989dfc, FIX-WEAK x1 + NOOP x1); prbody/ta10-{4,5,6}-fix
LEDGER (files read fully; verdict kept unless candidate listed in PENDING):
test/tabs/reading_screen_pane_shows_plugin_test.dart | kept (read fully, run 4)
test/tabs/tab_swipe_direction_test.dart | kept (read fully, run 4)
test/update/tree_fs_verification_test.dart | kept (read fully, run 4)
test/reports/report_queue_flush_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_view_mode_preference_test.dart | kept (read fully, run 4)
test/update/latest_release_redirect_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_catalog_title_test.dart | kept (read fully, run 4)
test/tabs/pane_memory_budget_test.dart | kept (read fully, run 4)
test/tabs/tab_swipe_settle_test.dart | kept (read fully, run 4)
test/update/update_quit_all_test.dart | kept (read fully, run 4)
test/shamor_zachor/progress_model_test.dart | kept (read fully, run 4)
test/tabs/models/tab_decoder_test.dart | kept (read fully, run 4)
test/reports/sent_report_history_test.dart | kept (read fully, run 4)
test/tabs/models/pdf_tab_from_preserves_state_test.dart | kept (read fully, run 4)
test/tabs/tab_commentary_font_sizes_test.dart | kept (read fully, run 4)
test/update/app_release_version_test.dart | kept (read fully, run 4)
test/tabs/view/pane_card_transition_layout_test.dart | kept (read fully, run 4)
test/tabs/models/pdf_commentators_tab_test.dart | kept (read fully, run 4)
test/update/macos_installer_test.dart | kept (read fully, run 4)
test/shamor_zachor/mark_range_dialog_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_combined_commentary_tab_test.dart | kept (read fully, run 4)
test/tabs/bloc/active_pane_update_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_correction_session_test.dart | kept (read fully, run 4)
test/reports/book_report_form_interaction_test.dart | kept (read fully, run 4)
test/tabs/bloc/set_plugin_tab_info_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_location_title_test.dart | kept (read fully, run 4)
test/tabs/touch_tab_swipe_recognizer_test.dart | kept (read fully, run 4)
test/reports/qa_link_target_contract_mapping_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_fixed_page_mode_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_notes_bloc_per_pane_test.dart | kept (read fully, run 4)
test/reports/qa_book_source_test.dart | kept (read fully, run 4)
test/tabs/bloc/tabs_bloc_close_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_bootstrap_worker_test.dart | kept (read fully, run 4)
test/reports/report_sender_email_field_test.dart | kept (read fully, run 4)
test/shamor_zachor/widgets/error_boundary_test.dart | kept (read fully, run 4)
test/tabs/bloc/tabs_bloc_restart_session_test.dart | kept (read fully, run 4)
test/tabs/models/opened_tab_from_test.dart | kept (read fully, run 4)
test/tabs/bloc/open_tab_showing_test.dart | kept (read fully, run 4)
test/tabs/tab_content_vertical_drag_recognizer_test.dart | kept (read fully, run 4)
test/update/download_verification_test.dart | kept (read fully, run 4)
test/tabs/models/searching_tab_new_search_test.dart | kept (read fully, run 4)
test/tabs/bloc/tool_restore_ownership_test.dart | kept (read fully, run 4)
test/tabs/view/active_pane_marker_test.dart | kept (read fully, run 4)
test/update/signature/release_app_trust_test.dart | kept (read fully, run 4)
test/tabs/reading_pane_test.dart | kept (read fully, run 4)
test/update/signature/openpgp_matrix_test.dart | kept (read fully, run 4)
test/tabs/window_tabs_session_test.dart | kept (read fully, run 4)
test/services/offline_report_script_payload_test.dart | kept (read fully, run 4)
test/tabs/recent_books_empty_state_test.dart | kept (read fully, run 4)
test/tabs/bloc/tabs_bloc_selection_on_open_test.dart | kept (read fully, run 4)
test/tabs/models/active_pane_persistence_test.dart | kept (read fully, run 4)
test/tabs/models/text_tab_json_roundtrip_test.dart | kept (read fully, run 4)
test/tabs/view/pane_drop_geometry_test.dart | kept (read fully, run 4)
test/tabs/models/reading_anchor_persistence_test.dart | kept (read fully, run 4)
test/update/portable_zip_update_test.dart | kept (read fully, run 4)
test/reports/qa_link_target_backup_preservation_test.dart | kept (read fully, run 4)
test/update/update_changelog_test.dart | kept (read fully, run 4)
test/update/update_download_timeouts_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_regression_test.dart | kept (read fully, run 4)
test/update/signature/otzaria_verify_cli_test.dart | kept (read fully, run 4)
test/reports/crash_report_draft_regression_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_commentary_open_reuse_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_tour_targets_test.dart | kept (read fully, run 4)
test/services/link_target_report_script_test.dart | kept (read fully, run 4)
test/tabs/models/tab_page_shape_layout_test.dart | kept (read fully, run 4)
test/tabs/bloc/tabs_bloc_open_close_order_test.dart | kept (read fully, run 4)
test/shamor_zachor/widgets/add_books_to_tracking_dialog_test.dart | kept (read fully, run 4)
test/user_content_import/user_headings_import_test.dart | kept (read fully, run 4)
test/reports/report_flush_disk_error_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_offscreen_tab_open_test.dart | kept (read fully, run 4)
test/tabs/bloc/adopt_tab_test.dart | kept (read fully, run 4)
test/tabs/restore_skipped_tab_index_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_split_drop_test.dart | kept (read fully, run 4)
test/reports/no_free_text_report_test.dart | kept (read fully, run 4)
test/reports/report_draft_store_test.dart | kept (read fully, run 4)
test/reports/app_report_draft_lifecycle_test.dart | kept (read fully, run 4)
test/reports/qa_book_delivery_revision_test.dart | kept (read fully, run 4)
test/reports/report_drafts_section_test.dart | kept (read fully, run 4)
test/tabs/models/searching_tab_json_config_test.dart | kept (read fully, run 4)
test/update/installed_release_test.dart | kept (read fully, run 4)
test/update/tree_swap_test.dart | kept (read fully, run 4)
test/tabs/floating_pane_drag_handle_test.dart | kept (read fully, run 4)
test/tabs/models/commentators_tab_test.dart | kept (read fully, run 4)
test/shamor_zachor/screens/book_detail_restore_position_test.dart | kept (read fully, run 4)
test/shamor_zachor/mishnah_tracking_catalog_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_scrollbar_tab_switch_test.dart | kept (read fully, run 4)
test/tabs/utils/confirm_close_tabs_corrections_test.dart | kept (read fully, run 4)
test/work_status/work_status_title_chips_test.dart | kept (read fully, run 4)
test/tabs/window_session_test.dart | kept (read fully, run 4)
test/reports/report_export_and_note_test.dart | kept (read fully, run 4)
test/services/link_target_report_service_test.dart | kept (read fully, run 4)
test/tabs/view/pane_drop_target_test.dart | kept (read fully, run 4)
test/update/update_check_concurrency_test.dart | kept (read fully, run 4)
test/tabs/models/searching_tab_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_library_refresh_test.dart | kept (read fully, run 4)
test/update/differential_update_service_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_widget_test.dart | kept (read fully, run 4)
test/update/signature/release_verification_test.dart | kept (read fully, run 4)
test/update/signature/openpgp_regression_test.dart | kept (read fully, run 4)
test/tabs/tabs_repository_test.dart | kept (read fully, run 4)
test/user_content_import/user_alt_toc_repository_test.dart | kept (read fully, run 4)
test/tabs/models/tab_search_state_clone_test.dart | kept (read fully, run 4)
test/reports/transport_compatibility_test.dart | kept (read fully, run 4)
test/tabs/models/combined_tab_test.dart | kept (read fully, run 4)
test/update/signature/openpgp_test.dart | kept (read fully, run 4)
test/tabs/view/pane_divider_input_test.dart | kept (read fully, run 4)
test/tabs/tab_strip_split_integration_test.dart | kept (read fully, run 4)
test/services/commentary_group_era_sort_test.dart | kept (read fully, run 4)
test/shamor_zachor/category_books_grid_test.dart | kept (read fully, run 4)
test/update/signed_update_e2e_test.dart | kept (read fully, run 4)
test/shamor_zachor/screens/mishnah_tracking_screen_test.dart | kept (read fully, run 4)
test/tabs/bloc/tool_tab_dedupe_test.dart | kept (read fully, run 4)
test/update/signature/release_data_test.dart | kept (read fully, run 4)
test/tabs/utils/confirm_close_tabs_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_background_resize_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_progress_provider_test.dart | kept (read fully, run 4)
test/tabs/view/split_pane_view_test.dart | kept (read fully, run 4)
test/update/tree_update_test.dart | kept (read fully, run 4)
test/user_content_import/user_import_parser_test.dart | kept (read fully, run 4)
test/user_content_import/user_book_versions_catalog_test.dart | kept (read fully, run 4)
test/shamor_zachor/mishnah_progress_test.dart | kept (read fully, run 4)
test/user_content_import/user_link_ref_resolver_test.dart | kept (read fully, run 4)
test/update/differential_update_engine_test.dart | kept (read fully, run 4)
test/update/updater_swap_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_data_provider_test.dart | kept (read fully, run 4)
test/tabs/tab_swipe_detector_test.dart | kept (read fully, run 4)
test/update/my_update_widget_test.dart | kept (read fully, run 4)
test/shamor_zachor/screens/book_detail_screen_test.dart | kept (read fully, run 4)
test/user_content_import/user_sidecar_sync_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_text_input_focus_test.dart | kept (read fully, run 4)
test/shamor_zachor/shamor_zachor_focus_test.dart | kept (read fully, run 4)
test/update/signature/openpgp_lifecycle_test.dart | kept (read fully, run 4)
test/update/signature/openpgp_fuzz_test.dart | kept (read fully, run 4)
test/services/target_line_links_service_test.dart | kept (read fully, run 4)
test/reports/reporting_visual_qa_test.dart | kept (read fully, run 4)
test/tabs/reading_screen_move_tab_state_test.dart | kept (read fully, run 4)
test/reports/link_target_report_dialog_test.dart | kept (read fully, run 4)
test/services/direct_error_report_service_test.dart | kept (read fully, run 4)
test/tabs/bloc/tabs_bloc_test.dart | kept (read fully, run 4)

(files with actioned batch rows: services/commentary_group_era_sort, services/target_line_links_service, tabs/reading_screen_combined_commentary_tab (deleted), tabs/pane_memory_budget, tabs/view/pane_drop_geometry, update/differential_update_service, update/signature/openpgp_matrix)

PENDING CANDIDATES (found by readers, NOT yet verified by mutation / not yet edited — next run does these as new batches; verify each before acting):
tabs/bloc: tool_tab_dedupe_test:115 dup of :94 (parametrize builtin/plugin); tabs_bloc_test:1087 dup of :958; tabs_bloc_test:111,:134 FIX-WEAK (no expect, add currentTab same()); :2223 trivial currentTabIndex 0; confirm_close_tabs_test:543 findsWidgets->exact; confirm_close_tabs_corrections_test:288 near-subset of :210 (merge)
tabs/view+models: pane_drop_geometry:179 dup; split_pane_view:255 weak/dup of :356, :277 dup of :470, :386 weak, :488 weak; pane_divider_input:141 weak/dup of :436, :417 weak, :333 near-dup of :74; active_pane_marker:123 name vs input; searching_tab_test:306,:82,:61 dups; searching_tab_json_config:237 dup of :51; tab_decoder:33 name, :63 merge w/ pdf_tab_from_preserves_state:57; tab_search_state_clone:339 name vs input (rename), :142/:172/:259/:291 REFACTOR; commentators_tab_test json literal helper
tabs top-level: reading_pane_test:50 dup of bloc/active_pane_update_test:101; tab_strip_split_integration:281,:316 dup of reading_screen_split_drop:178; reading_screen_move_tab_state:931 dup of tab_swipe_detector:105; tab_swipe_detector:538 dup of :484/:454, :712 trivial isA; text_input_focus:636 subset of :674 (+weak :674); tabs_repository:207 weak, :292 dup; tab_swipe_settle:45 (#3946 merge only)
update: release_verification:169 dup of loop :182, :394 dup/name vs openpgp_test:94, :328 subset of release_data:82; my_update_widget:440 and installed_release:297 test their own lambda/URL (NOOP/FIX-WEAK, needs lib-based rewrite); differential_update_service:379 dup of my_update_widget:292; tree_swap:286 dup of my_update_widget:656; my_update_widget:223,:232 follow from :216; openpgp_regression:399 dup of openpgp_fuzz:315; openpgp_test:252 low-confidence dup of :228
reports/services: direct_error_report_service:745 dup of loop :989; target_line_links_service:511 near-dup of :584; link_target_report_dialog:940 en loop asserts nothing language specific (weak)
shamor_zachor/user_content_import: user_import_parser:534 dup of :406, :116 dup of :124; user_headings_import:58 dup of user_import_parser:640; book_detail_screen:636 and :577 weak; category_books_grid:193; progress_provider:222 weak; add_books_dialog:241; mishnah_tracking_screen:246/267/285 REFACTOR; user_book_versions_catalog:675 inline helper copy; shamor_zachor_data_provider:598/:625 REFACTOR
NOTE: container gpg makes test/update/signature/openpgp_matrix_test 'live gpg every case Dart accepts…' fail on base too (env). zstd needed for differential_update_service tests (apt-get install zstd).

RUN 4 addendum: ta10-7 update/signature release_verification dup:169 removed (test/audit-update-sig-ta10-7 5fe623478, prbody/ta10-7-fix); ta10-8 user_import_parser:534 removed (test/audit-uci-ta10-8 50269ead8, prbody/ta10-8-fix). CORRECTION: user_import_parser:116 (TARGUM) is NOT redundant (the loop at :124 iterates the set itself, cannot catch removal from it) - keep. Drop release_verification:169 and parser:534 from PENDING. Run ended ~08:05 UTC (30 min): remaining PENDING items are for the next run.

## RUN 5 (15.12 12:27-, S10) — all 163 listed files + 13 unlisted (all 13 are on the open-PR skip list: reading_snapshot, latest_release, linux_installer, private_directory_check, signed_ready_to_install_reset, swap_recovery(_guard), update_trust_regression, verified_artifact, user_content_importer, user_import_library(_lifecycle), user_links_loader) => area fully covered. This run works the PENDING candidates by mutation.
batches: ta10-9 tabs/bloc (test/audit-tabs-bloc-ta10-9 be47ff50f, merge x1), ta10-10 update (test/audit-update-ta10-10 2c6ebf757, FIX-WEAK x1 + DUP x2), ta10-11 update/signature (test/audit-update-sig-ta10-11 f95dbe9dc, DUP x3 + merge x1), ta10-12 user_content_import (test/audit-uci-ta10-12 be7c83f2b, DUP x1), ta10-13 shamor_zachor/screens (test/audit-shamor-screens-ta10-13 b7cb4595c, FIX-WEAK x2), ta10-14 shamor_zachor (test/audit-shamor-ta10-14 208f2e4fc, FIX-WEAK x1), ta10-15 tabs/view (test/audit-tabs-view-ta10-15 df63eac5d, DUP x1+x1, merge, FIX-WEAK x1); prbody/ta10-{9..15}-fix
PENDING resolved as KEEP after reading (do not redo): tool_tab_dedupe/tabs_bloc:1087 vs :958 (different params); tabs_bloc:111,:134 (goBackTo has the assertion via stream firstWhere); confirm_close_tabs:543 findsWidgets (mutation not caught -> unchanged); confirm_close_tabs_corrections:288 (differs from :210: session alive vs ended); tree_swap:286 portable-no-deb (UNIQUE, no parallel); direct_error_report_service:745 (bug-report input kind differs from correction loop); my_update_widget:440 legacyPick (fixture-only, kept: documents naming constraint); category_books_grid:193 (overflow smoke, valid); add_books dialog:241 (UIL contract); mishnah_tracking_screen:246/267/285 (distinct input paths: button/Escape/Enter); pane_divider_input:141 strengthening not provable (mutation not caught); active_pane_marker:123 (name only); reading_pane_test:50 (different input than active_pane_update:101); tabs_repository:207/:292 (different input); tab_search_state_clone:339 (covers absent + invalid).
STILL PENDING (not yet verified): searching_tab_test:306/:82/:61; searching_tab_json_config:237 vs :51; tab_decoder:63 vs pdf_tab_from_preserves_state:57; tab_strip_split_integration:281/:316 vs reading_screen_split_drop:178; reading_screen_move_tab_state:931 vs tab_swipe_detector:105; tab_swipe_detector:538/:712; text_input_focus:636/:674; update/my_update_widget:223,:232; target_line_links_service:511 vs :584; link_target_report_dialog:940; user_book_versions_catalog:675; shamor data_provider:598/:625; split_pane_view:277->done; openpgp_test:252.

## RUN T2 (16.12 06:51Z-) — STILL PENDING worked by mutation
batches: ta10-17 tabs/models (test/audit-tabs-models-ta10-17 4bdaf79cc: searching_tab_test :61 :82 :306 REMOVE-DUP x3, prbody/ta10-17-fix READY), ta10-18 tabs (test/audit-tabs-ta10-18 5be225e5e: reading_screen_text_input_focus_test :636 REMOVE-DUP, group tag #5127 kept, prbody/ta10-18-fix READY), ta10-19 services (test/audit-services-ta10-19 c548b5fc4: target_line_links_service_test :511 REMOVE-DUP, prbody/ta10-19-fix READY)
resolved KEEP after reading (do not redo): searching_tab_json_config:237 vs :51 (:237 has the saved preference set — different input); tab_decoder:63 vs pdf_tab_from_preserves_state:57 (each has a unique assertion: pageNumber via OpenedTab.fromJson vs savedLayoutMode; merging across files not worth it); tab_strip_split_integration:281/:316 vs reading_screen_split_drop:178 (fake leaves vs real PdfCommentatorsTabScreen, close-sibling path); reading_screen_move_tab_state:931 vs tab_swipe_detector:105 (real ReadingScreen vs bare detector); tab_swipe_detector:538 (timestamped 2-step pinch, could not prove redundant cheaply), :712 (part of log test); my_update_widget:223/:232 (invariants that survive a deliberate change of :216 values — kept as intent guards); link_target_report_dialog:940 (en locale run of the same identity checks); user_book_versions_catalog:675 (API choice per book kind); shamor data_provider:598/:625 (two different merge paths BackupImportMerge vs BackupMerge); openpgp_test:252 (different tamper input, crypto).
STILL PENDING: none.
test/reports/qa_app_draft_database_test.dart | kept | T3 16.12 (full read of the 15 remaining tests: each is a distinct durable-draft/queue scenario on the real DB; no overlap with report_draft_store_test / app_report_draft_lifecycle_test beyond setup)

## RUN T2 (16.12 15:47Z–15:50Z)
test/reports/fixtures/legacy_backup_gate.dart | kept (CI probe: copied by .github/workflows/reporting_qa.yml:229 into the legacy checkout)
test/reports/reporting_test_pump.dart | kept (helper, used by 12)
test/shamor_zachor/helpers/mishnah_tracking_fixture.dart | kept (helper, used by 5)
test/update/signature/support/gpg_oracle.dart | kept (helper, used by 2)
test/update/signature/support/pgp_forge.dart | kept (helper, used by 3)
ta10: all files (tests + helpers) now in the ledger; no open candidates.
Skip-list check (T2 16.12 15:50Z): of the 212 test files in notes/testaudit-openprs.txt, 50 _test files are touched by NO currently open upstream PR (all 100 open PRs fetched via refs/pull/N/head, diff vs merge-base; 33 of the 58 listed PRs are closed). They stay skipped until the coordinator updates notes/testaudit-openprs.txt. ta10 ones:
  freed (still skipped): test/user_content_import/user_content_importer_test.dart
  freed (still skipped): test/user_content_import/user_import_library_lifecycle_test.dart
  freed (still skipped): test/user_content_import/user_import_library_test.dart
  freed (still skipped): test/user_content_import/user_links_loader_test.dart

## RUN T2 (16.12 18:47Z–19:30Z)
QA queue: no READY -fix without -qa (ta13-22-fix is NOT READY: open-PR file); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request — coordinator decisions only.
ta10: no unaudited test file on upstream/dev 2de93777c (all in ledger or on the skip list); no open candidates. Helped ta8/ta9 (2 new files, kept; 2 ta9 dups verified, not batched) and ta4/ta5 (capture/benchmark tools noted).

## RUN T2 (16.12 21:47Z–21:55Z)
QA queue: no READY -fix without -qa (only ta13-22-fix lacks -qa, and it is NOT READY = coordinator decision); no NOT READY -qa with a fix request.
Full check on upstream/dev 882cb33b1 (unchanged since T1's 21:38Z run): every *_test.dart under test/ (all areas ta1–ta14) is in a ledger or on the open-PR skip list (172 paths). ta6/ta7/ta10 have nothing left. Nothing to do until dev gains new test files or the coordinator frees skip-list files.

## RUN T2 (17.12 00:47Z–00:58Z)
QA queue: no READY -fix without -qa (ta13-22-fix NOT READY = coordinator decision); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request.
upstream/dev 03ad28b55: ta6/ta7/ta10 have no unaudited test file (outside the open-PR skip list). Dev added 8 test files since 882cb33b1; 5 were already in ledgers, the other 3 audited by T2 and kept (ledgers ta1, ta3, ta8; 16/0). Every *_test.dart under test/ is now in a ledger or on the skip list.

## RUN T2 (17.12 03:47Z–03:55Z)
QA queue: no READY -fix without -qa (ta13-22-fix NOT READY = coordinator decision); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request.
upstream/dev 03ad28b55 (unchanged since the 00:47Z run); notes/testaudit-openprs.txt unchanged. All 2908 *_test.dart under test/ are in a ledger or on the skip list. ta6/ta7/ta10 and every other area: nothing left.

## T3 17.12 07:38Z — new file on upstream/dev e0293da15 with no ledger line: test/update/update_check_on_resume_test.dart. T3 reads it. Others: skip it.
test/update/update_check_on_resume_test.dart | kept | T3 17.12 full read (7 tests, #7351 in file doc): resume after 7h re-checks; throttle (30m/2.5h no, 7.5h yes, resume check restarts wait); successful resume cancels offline retry timer; failed Latest counts for throttle but does not block recovery; weekly frequency respected; offline mode blocks; shouldCheckForUpdateOnResume table (interval edge, clock back, not due, 5 busy statuses). Note: :145 (7h → check, status upToDate) is covered jointly by :161 (count) + :221 (status after success) but by no single test — left (headline #7351 scenario, no single stronger parallel)
T3 17.12: no unaudited test file left in ta10 (upstream/dev e0293da15).

## RUN T2 17.12 12:47Z–12:55Z
QA queue: no READY -fix without -qa (ta13-22-fix NOT READY = coordinator decision); NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request.
upstream/dev e0293da15 (unchanged since the 09:47Z run); notes/testaudit-openprs.txt unchanged since 16.12. All 2914 *_test.dart under test/ are in a ledger or on the skip list. ta6/ta7/ta10 and every other area: nothing left.

## RUN T2 17.12 21:47Z — the 4 "freed (still skipped)" user_content_import files
Their only skip-list PR #7286 is CLOSED (search API) and none of the 71 open PRs touches them (heads fetched, diffs read). Changing the earlier "stay skipped" decision: T2 audits them now (batch ta10-20 if non-KEEP), with a note in VERDICT for the coordinator.
test/user_content_import/user_import_library_test.dart | batch ta10-20 (T2 17.12 full read, 30 tests: REMOVE-DUP x1 :215 'removeAll מרוקן' ⊂ :238 lock variant; mutations DELETE user_import_file / clearAllUserContent caught)
test/user_content_import/user_content_importer_test.dart | batch ta10-20 (T2 17.12 full read, 48 tests: REMOVE-DUP x1 :246 textual ref via resolveRef ⊂ :65 same ref+resolver; mutations targetLineIndex=0 / targetRef=null caught). Dead code: UserContentImporter.importFiles (no lib caller; tests only).
test/user_content_import/user_links_loader_test.dart | kept | T2 17.12 full read (24): one-way linker, range windows both ways, attached-db side, SOURCE shown as commentary, #7088 deleted user book, separate read connection, #4852 group (protected), read lifecycle x2 entries, dedupeUserLinks.
test/user_content_import/user_import_library_lifecycle_test.dart | kept | T2 17.12 (4): close waits for active import, queued op cancelled, close from restore queue, new op during close cancelled.
batch ta10-20: branch test/audit-user-content-import-ta10-20 b869d4fac, prbody/ta10-20-fix READY (skip-list note). test/user_content_import 271→269/0, coverage 0 lost.

## RUN T2 18.12 00:47Z — CLAIM (freed test/update files)
QA: qa-ta10-20 done (prbody/ta10-20-qa READY). upstream/dev 5af2c4187.
#6890 and #6841 are CLOSED (search API) and open #6840 (head 895392361, rebased) now touches only test/installer/*; none of the 69 open PRs (heads fetched, diffs read) touches these 8 skip-listed files → T2 audits them now: test/update/{latest_release,linux_installer,private_directory_check,signed_ready_to_install_reset,swap_recovery_guard,swap_recovery,update_trust_regression,verified_artifact}_test.dart.
test/update/private_directory_check_test.dart | batch ta10-21 (T2 18.12 full read, 29 tests: REMOVE-DUP x1 :363 createPrivateDirectory 0700 ⊂ verified_artifact_test:26 after it was strengthened to exact 0700; mutation chmod 500 caught). Rest kept: SDDL parsing table, injected ACL/owner wiring, real POSIX (fake-owner variant kept beside the real-chown one, which skips without root/sudo), Windows-only group.
test/update/verified_artifact_test.dart | batch ta10-21 (T2 18.12 full read, 16 tests: FIX-WEAK x1 :26 mode&0x3f → exact 0700 (mutation chmod 500: old passes as root, new fails); REMOVE-DUP x1 :37 777 dir ⊂ private_directory_check_test:315 (700 ok / 755 refused); mutation drop mode check caught). Note: :44 'cannot be written…' fails when run as root because its skip checks $USER only (same on base; env).
test/update/swap_recovery_test.dart | batch ta10-21 (T2 18.12 full read, 8 tests: REMOVE-DUP x1 :119 give-up marker w/o backup ⊂ :30 + swap_recovery_guard_test:225; pendingInterruptedSwapPlan never reads the marker; mutation drop backup check caught by both). 'Windows keeps the fixed directory' kept: only test of the missing-dir early return in clearDifferentialWorkDirectory.
test/update/latest_release_test.dart | kept | T2 18.12 full read (5): old dev-channel pref ignored + key removed, 404 no fallback, 403/429/500 throw, malformed/draft/prerelease Latest rejected, build-number vs hotfix (update_changelog_test covers hotfix ordering, not '+build').
test/update/linux_installer_test.dart | kept | T2 18.12 full read (6): apt/dnf/zypper commands (verified_artifact_test:192 repeats only the apt case), unsupported manager, script pid wait/pkexec/cleanup, relaunch only with executable, quote escaping, NoSupportedPackageManagerException.
test/update/signed_ready_to_install_reset_test.dart | kept | T2 18.12 (1 e2e, real gpg): changed installer refused once, leaves readyToInstall, reference dropped.
test/update/swap_recovery_guard_test.dart | kept | T2 18.12 full read (10): interrupted swap blocks plan/backup overwrite, new swap over backup aborted, recovery then new update, give-up not blocking, rollback, re-run after failure at each step, blocked while failing, two-process lock x3.
test/update/update_trust_regression_test.dart | kept | T2 18.12 full read (6): hash on worker isolate + error propagation, fixed Windows dir keeps plan/backup and clears leftovers, cleared without swap, one manifest per update, no update while swap unfinished.
batch ta10-21: branch test/audit-update-ta10-21 7539d10fe (base upstream/dev 5af2c4187), prbody/ta10-21-fix READY (skip-list note). test/update 555/44/2 → 552/44/2 (2 env failures same on base), coverage 0 lost.

## RUN T2 18.12 00:47Z–01:22Z (summary)
QA: qa-ta10-20 → prbody/ta10-20-qa READY (4 mutations reproduced, 271→269/0, coverage 0 lost; only note: BODY coverage wording "150/150" fixed to "150 of 157"). qa-ta7-21 is T1's (claimed 00:38Z). NOT READY -qa (ta6-4, ta6-5, ta13-2) carry no fix request; ta13-22-fix NOT READY = coordinator decision.
Freed skip-list files: #6841 and #6890 closed, #6840 (open) rebased and now touches only test/installer → 8 test/update files audited: batch ta10-21 (prbody/ta10-21-fix READY: 3 REMOVE-DUP + 1 FIX-WEAK), 5 kept.
New files on upstream/dev 5af2c4187 with no ledger line: 2 in text_book (ta1, batch ta1-9: 1 merge, prbody/ta1-9-fix READY), 1 in utils (T1 did it, ta5 ledger 01:06Z).
Now every *_test.dart on upstream/dev 5af2c4187 is in a ledger or touched by a currently open PR (69 open; heads fetched, diffs read). Nothing left to audit in ta6/ta7/ta10 or elsewhere.
Env notes: Flutter 3.50.1 at /opt/flutter, apt libgtk-3-dev for native assets. Run as root: verified_artifact_test 'a 0700 directory that cannot be written…' fails (skip checks $USER only) and openpgp_matrix 'live gpg…' fails — both same on base.
Next run: QA ta10-21 and ta1-9 (made by T2 → T1/T3 preferred).

## RUN T2 18.12 15:47Z — port to group branch (owner 18.12: one PR per group)
ta10-4 ported → ta10-g (5812075b7 8169c64e4)
ta10-6 ported → ta10-g (7d8767da8 dc7b9f4cf)
ta10-7 ported → ta10-g (8ecaf4e18)
ta10-8 ported → ta10-g (724209aea)
ta10-10 ported → ta10-g (51b0171a0 ebcc14905 15e2c5804)
ta10-11 ported → ta10-g (fcea5a5af fe30735ad eefaec7a9)
ta10-12 ported → ta10-g (8d100ea2f)
ta10-14 ported → ta10-g (a191f9b73)
Group branch test/audit-ta10 @ a191f9b73 on upstream/dev 1f3cddd86: all 14 cherry-picks clean (no file changed on dev since). Verification on the whole branch: services+update+user_content_import+shamor_zachor base 1207/54/2 → branch 1194/54/2 (-13 = removals; 2 env failures same both sides), coverage 0 lost +20, analyze/format clean, no open PR (55) touches the 12 files.
prbody/ta10-g-fix: IN PROGRESS — only unaudited file test/tabs/models/reading_snapshot_test.dart is blocked by open #3442 (checked 16:20Z). Coordinator: write CLOSE ta10 to make it READY.

## RUN T2 25.12 09:47Z (ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c8; #3442 closed)
CLAIM T2 25.12 09:47Z: test/tabs/models/reading_snapshot_test.dart (freed) + new on dev — test/reports/plugin_report_images_backup_test.dart test/services/commentary_sort_by_death_year_test.dart test/services/offline_send_all_reports_script_test.dart test/services/plugin_report_offline_images_test.dart test/shamor_zachor/category_progress_test.dart test/tabs/services/windows_jump_list_service_test.dart test/update/open_installer_safer_mode_test.dart test/update/update_dialog_keyboard_scroll_test.dart + new cases in ta10 files since 82a2d5085 — auditing now
test/tabs/models/reading_snapshot_test.dart | kept | T2 25.12 full read (962 lines; 12-case phase×results loop, #4560, pane state ×4, workspace ×2, settings reload, snapshot anchor (#4205), unmeasured ×2, left pane text/PDF ×3, #4126 group ×2, cleared state, enrichment, deep copy ×2, live controller ×2). Strongest clone/JSON test of TextBookTab/PdfBookTab — it made 10 older tests redundant (batch ta10-22 below).
test/tabs/models/opened_tab_from_test.dart | batch ta10-22 | T2 25.12: REMOVE-DUP ×4 (whole file) — OpenedTab.from == tab.clone(); all 4 covered by reading_snapshot_test :55 loop (initial/loaded/null) and :705 deep copy. Mutations d, e, f2, g: reading_snapshot fails.
test/tabs/models/text_tab_json_roundtrip_test.dart | batch ta10-22 | T2 25.12: REMOVE-DUP ×3 (round-trip 5 fields, empty set vs null, loaded state wins) ⊂ reading_snapshot :55 loop; mutations h, i, e. Kept 4 (back-compat JSON, defaults not written + openLeftPane, malformed values, copyWith clears + isPermanentHighlight).
test/tabs/models/pdf_tab_from_preserves_state_test.dart | batch ta10-22 | T2 25.12: REMOVE-DUP ×3 (from keeps 3 fields, set not shared, json control) ⊂ reading_snapshot :764 / :705; mutations a, b, c. externalMatches group kept.
test/tabs/services/windows_jump_list_service_test.dart | kept | T2 25.12 full read (19): one/several windows, reveal wait, empty startup, view first, rebuilt/reused slot, item uri → window+key, hidden/empty, closed, unchanged not resent, collapse during send, retry after failure, duplicate titles, replaced slot, reorder/rename, split copy vs clone, untitled, rebuilt hidden main, off Windows.
test/update/open_installer_safer_mode_test.dart | kept | T2 25.12 full read (5, #7990 QA): installer no password; external link still asks (no-context branch → _activeWindowContext, not covered by the context-passing loop); book link cancel/approve ×2 (html/inline); missing navigator / provider.
test/update/update_dialog_keyboard_scroll_test.dart | kept | T2 25.12 full read (4, issue #7878).
test/shamor_zachor/category_progress_test.dart | kept | T2 25.12 full read (9 incl. loop, issue #7496).
test/reports/plugin_report_images_backup_test.dart | kept | T2 25.12 full read (1): backup v3 queues pending/pendingV2 + restore twice without duplicates.
test/services/plugin_report_offline_images_test.dart | kept | T2 25.12 full read (9 incl. target loops): ack rules, MB payload, PS array ack, export from queues = in-memory script, partial row, scan builds no payload, row broken after scan, sent between scan and write.
test/services/offline_send_all_reports_script_test.dart | kept | T2 25.12 full read (issue #7873): file names + endpoints, empty kind omitted, per-target send to each endpoint, retry counter per endpoint ×4 workloads.
test/services/commentary_sort_by_death_year_test.dart | kept | T2 25.12 full read (10, issue #8012): "no years at all" (chronological path with null years) vs "years failed to load" (catch → sortLinksByEraSync, non-chronological) are different branches — both kept.
NEW CASES since 82a2d5085 (T2 25.12, all read, all kept): text_tab_catalog_title_test (#7831), reading_screen_split_drop_test (window open wait ×2), pane_drop_geometry_test (#7119 group), pane_drop_target_test (#7119 groups), tab_strip_split_integration_test (#7119 group), tab_swipe_detector_test (settling + #7385 ×2), shamor_zachor_focus_test (space held), user_sidecar_sync_test (#7924 group, #7923 cases), direct_error_report_service_test / link_target_report_script_test / offline_report_script_payload_test / user_content_importer_test / user_links_loader_test (dev refactors to the shared script builder, no new behavior cases).
Skipped (open PRs 25.12): tabs/bloc/tabs_bloc_test, tabs/models/searching_tab_new_search_test (#8213), reports/link_target_report_dialog_test (#8079), reports/no_free_text_report_test (#8213).
group branch test/audit-ta10 @ 836bff5fc pushed; prbody/ta10-g-fix READY @ ebd6e6852 (25.12 T2). Verification 5 folders base 1547/62/1 → branch 1524/62/1.

## RUN T2 25.12 09:47Z–11:15Z (summary)
Ledgers claim/ta6, ta7, ta10 and prbody/ta7-g-fix, ta10-g-fix were restored from archive/deleted-branches-2026-12-23 (cleanup of 23.12). upstream/dev 8e3de824c (unchanged at end); 39 open PRs (#8213 touches most of test/search).
Port: nothing (ta6-3 already on dev; ta10 batches already on test/audit-ta10). QA: qa-ta1b-g READY (prbody/ta1b-g-qa d1ba81bb1), qa-ta4b-g READY (prbody/ta4b-g-qa cce79e078) — both T1 groups, mutations reproduced, counts/coverage reproduced.
Audit: ta10 — reading_snapshot_test freed (#3442 closed) → 10 older duplicates removed in tabs/models (batch ta10-22), 11 new files + 15 files with new cases kept; test/audit-ta10 @ 836bff5fc, prbody/ta10-g-fix READY. ta6 — 5 files (2 new, 3 freed), 1 duplicate removed (batch ta6-10); NEW test/audit-ta6 @ f85f278cd, prbody/ta6-g-fix IN PROGRESS (search_tree_at_scope_selection_test blocked by #8213). ta7 — 10 new files + 15 with new cases, all kept; ta7-g-fix IN PROGRESS (4 files blocked by #7669/#8224/#3036). Helped areas on no T list: ta3 (7 new files), ta8 (4), ta9 (3) — all kept, ledgers restored from the archive.
Coordinator: CLOSE ta6 / CLOSE ta7 or wait for #8213 / #7669 #8224 #3036.

## RUN T2 25.12 12:47Z (upstream/dev 8e3de824c unchanged; 50 open PRs) — nothing to do: dev unchanged since the 09:47Z run; blocking PRs #8213 #7669 #8224 #3036 #8079 #8114 all still open; qa-ta10-g claimed by T1 12:22Z. Every test file on dev is now in some ledger (4 new ones in ta3/ta8/ta9 recorded as skipped(open PR)).

## RUN T1 25.12 12:22Z–13:13Z (upstream/dev 8e3de824c unchanged; 50 open PRs)
QA: qa-ta10-g READY → prbody/ta10-g-qa 3011c7610 (15 mutations all caught; 3 strengthenings old-pass/new-fail; counts 1547/62/1 → 1524/62/1 reproduce, with zstd 1586/23/1 → 1563/23/1; coverage 0 lost; no open PR touches the 15 files; BODY: 2 drifted line refs + row-3 mutation wording fixed).
test/update/support/hold_swap_lock.dart | kept | T1 25.12: child-process helper, no test cases (takes the updater's OS file lock, prints LOCKED, holds until stdin closes); used only by test/update/swap_recovery_guard_test.dart — protected helper.
Cross-check of all T areas (ta1 ta2 ta4 ta5 ta6 ta7 ta10 ta11–ta14) vs all ledgers and the files of the 50 open PRs: no other unaudited, unblocked file.

## RUN T3 25.12 16:40Z (upstream/dev 426c57099)
CLAIM T3 25.12: test/reports/report_ref_from_source_test.dart (new on dev) — auditing now

## RUN T2 25.12 15:47Z (upstream/dev 6aa6162c1, 6 commits since 8e3de824c; 48 open PRs)
test/reports/report_ref_from_source_test.dart | kept | T2 25.12 full read (3, new on dev #8236, Refs #1692): ref from current DB in one query with 0 TOC reads after tocText update; DB swapped at same path → falls back to TOC (repository identity); line without line_toc → TOC fallback. Three distinct branches of ErrorReportHelper.resolveReportRef; no other test calls resolveReportRef.
Skipped still (open PRs): tabs_bloc_test (#8213 #8260), searching_tab_new_search_test, no_free_text_report_test (#8213), link_target_report_dialog_test (#8079). test/audit-ta10 / prbody ta10-g-fix+qa unchanged (no new commits; group still READY+QA).
test/reports/report_ref_from_source_test.dart | kept | T3 25.12 full read (3): ref from the current DB in one query with no TOC read after a library update (tocReads 0), DB replaced at the same path → falls back to the TOC (not another book's id), line without line_toc mapping → TOC. Three distinct branches of ErrorReportHelper.resolveReportRef; no other test calls it.
## RUN T3 25.12 summary — no commits (all kept); test/audit-ta10 untouched (READY+QA stays valid).

CLAIM T3 25.12 23:15Z (helping T2): cases added on dev 14–18.12 after the file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c): test/tabs/models/text_tab_fixed_page_mode_test.dart test/tabs/bloc/tool_tab_dedupe_test.dart test/update/swap_recovery_test.dart test/tabs/reading_screen_text_input_focus_test.dart test/shamor_zachor/widgets/add_books_to_tracking_dialog_test.dart test/tabs/models/docx_book_wrap_test.dart test/tabs/view/split_pane_view_test.dart test/update/latest_release_redirect_test.dart test/update/verified_artifact_test.dart — auditing now
T3 25.12 23:24Z — 14–18.12 cases read on current dev: text_tab_fixed_page_mode_test (fixed page in reading anchor), tool_tab_dedupe_test (table + pending queues), swap_recovery_test (createDifferentialWorkDirectory group), reading_screen_text_input_focus_test #7323 group, add_books_to_tracking_dialog_test #6232, docx_book_wrap_test, split_pane_view_test (earlier audit refactor), latest_release_redirect_test, verified_artifact_test — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

CLAIM T2 26.12 01:08Z: full re-read (DEPTH RULE) of the 9 files T3 marked scan-level only (23:30Z correction), on upstream/dev f742cba60. (ta6 ledger line "01:40Z" of 26.12 means 01:04Z.)
T2 26.12 01:12Z — full re-read on dev f742cba60 (every test body, compared with sibling tests of the same lib unit):
test/tabs/models/docx_book_wrap_test.dart | kept | T2 26.12 full read (3): ids/categoryId/externalLibraryId through OpenedTab.fromBook, filePath→path fallback, fileType fallback (book_identity_test checks keys only)
test/update/latest_release_redirect_test.dart | kept | T2 26.12 full read (4): tag + no follow, non-redirect/non-tag null, foreign host null, stuck HEAD body → fallback
test/update/swap_recovery_test.dart | kept | T2 26.12 full read (7): Windows fixed dir test stays (only test of the missing-dir path, update_trust_regression_test creates the dir first)
test/update/verified_artifact_test.dart | kept | T2 26.12 full read (16)
test/tabs/models/text_tab_fixed_page_mode_test.dart | kept | T2 26.12 full read (9): same-title preference test is stronger than fixed_page_source_entry_test:740 (different titles)
test/tabs/bloc/tool_tab_dedupe_test.dart | kept | T2 26.12 full read (26)
test/tabs/view/split_pane_view_test.dart | kept | T2 26.12 full read (29): drag-no-reinit and drag-no-paneBuilder-call guard different properties
test/shamor_zachor/widgets/add_books_to_tracking_dialog_test.dart | batch ta10b-g (FIX-WEAK x1: AppDialogFrame height isNotNull → exact 85%; mutation factor 0.95 → old passes, new fails) | 8 kept
test/tabs/reading_screen_text_input_focus_test.dart | kept | T2 26.12 full read (20)
NEW GROUP ta10b: test/audit-ta10 is READY + QA READY (836bff5fc) — new work goes to a separate group branch test/audit-ta10b from upstream/dev f742cba60 (like ta12b/ta13b), so the QA-ed branch stays untouched; result prbody/ta10b-g-fix.
T2 26.12 02:12Z: test/audit-ta10b @ 9d3141986 pushed; prbody/ta10b-g-fix 9dcff241f READY (test/shamor_zachor base 217 = branch 217; coverage identical). QA by T1/T3.

T1 26.12 19:05Z — upstream/dev 29ee380c6 (#8260 merged): test/tabs/bloc/tabs_bloc_test.dart | skipped(open PR #8213) — still touched by open #8213 (#8260 no longer blocks). Read the 4 new #8149 cases anyway ("קפיצה ל-PDF קיים (layout=…, split=…)"): exact asserts (pageNumber 12, jumps [12]/empty, pending 12/null, consumed once); different path from the screen-level jump tests in test/pdf_book/pdf_reader_position_test.dart (real pdfrx). Nothing to change when it frees.
T2 27.12 03:50Z — dev d9be5e5e5: test/reports/link_target_report_dialog_test.dart | skipped(open PR #8079) — 2 new #8279 cases (he/en loop) read in full, exact text asserts before/after over-limit input, kept; nothing to change when it frees.

## RUN T2 27.12 09:47Z — upstream/dev e34af2750 (#8213 merged): freed tabs_bloc_test, searching_tab_new_search_test, no_free_text_report_test.
T2 27.12 — read on dev e34af2750:
test/tabs/models/searching_tab_new_search_test.dart | kept | T2 27.12 full read (8, issue-tagged #2322/#2006/#7284): session-over-saved layer and enum names differ from search_defaults_scope_test (scope separation)
test/reports/no_free_text_report_test.dart | kept | T2 27.12 full read (12)
test/tabs/bloc/tabs_bloc_test.dart | batch ta10c-g (ace5dce6c FIX-WEAK x1: :816 focus without search used an unloaded bloc — a sent UpdateSearchText would wait for Loaded and never show; mutation: drop 'if (incomingTab.searchText.isEmpty) return;' → old passes, new fails; 96581ab2d REMOVE-DUP x4: :1682 + :1712 = :1738 (OpenOrFocusTab → same _onAddTab, same input/asserts; mutations default→adjacent / adjacent→end caught), :1920 = :2054 (remapBookPathsAwaitable is the only production sender; mutation no remap caught by :2054 + 5), :2954 = reading_snapshot_test.dart:55 (mutation clone drops pinpointHighlightSectionIndex → 12 cases fail)) | read in full :1–3123 and :3555–3770 and :3885–4035; :3123–3555 (ApplyMarkHighlight/pinpoint group) and :3770–3885 (Jump List, MoveTab) read by asserts only — re-read next run
NEW GROUP ta10c: test/audit-ta10 and test/audit-ta10b are READY + QA READY — new work on test/audit-ta10c from upstream/dev e34af2750 (96581ab2d pushed); result prbody/ta10c-g-fix.
Still blocked: test/reports/link_target_report_dialog_test.dart + services/link_target_report_service_test (#8079). New open PRs on audited ta10 files: #8282/#8318 (shamor_zachor), #8322 (text_tab_catalog_title_test), #8221/#8306 (reading_screen_regression_test, recent_books_empty_state_test), #7417 (reading_screen_tab_peek_test).
T2 27.12 (later) — tabs_bloc_test :3123–3555 and :3770–3885 now read in full: f057fced1 FIX-WEAK x1: :3415 'pinpointHighlight … מוחל באמצעות pinpointHighlightSectionIndex' had index == sectionIndex == 8 (name vs input) → index 8, sectionIndex 5, expect 5; mutation 'sectionIndex ?? index' → 'index': old passes, new fails. tabs_bloc_test fully audited (161 left).
test/audit-ta10c @ f057fced1 pushed; prbody/ta10c-g-fix 6fed88bdd READY (test/tabs base 1030/0/0 → branch 1026/0/0; coverage equal). Ready for QA by T1/T3.
T2 27.12 18:55Z: OPEN PR #8342 (yom-chadash, file split, head 21ab3b9e9) splits test/tabs/bloc/tabs_bloc_test.dart into part files — git merge-tree with test/audit-ta10c = CONFLICT. ta10c not changed (READY+QA); if #8342 merges, re-port ta10c onto the split files. Details in claim/ta7 run line 18:47Z.

## RUN T2 27.12 21:47Z — upstream/dev 16ebf775f (#8282). CLAIM T2 27.12 22:05Z: new cases in test/shamor_zachor/shamor_zachor_bootstrap_worker_test.dart test/shamor_zachor/shamor_zachor_data_provider_test.dart — auditing now.
NOTE T2: the claim line above says 22:05Z — the real time was 21:51Z.
test/shamor_zachor/shamor_zachor_bootstrap_worker_test.dart | kept | T2 27.12 #8282 addition inside 'loadCategoryTree…': worker path, base book with unlisted=1 not offered unless tracked — exact relevantBookCount 1/2
test/shamor_zachor/shamor_zachor_data_provider_test.dart | kept | T2 27.12 +1 'מסלול הגיבוי קורא את book.unlisted מהמסד, גם כשהקאש ריק' — fallback path (loader throws, BooksCache cleared): untracked unlisted base book absent, tracked present; parallel 'loadAllData falls back…' (:158) has no unlisted case and keeps its own id/'לא במעקב' asserts — no overlap to merge
Runs: both files green on dev 16ebf775f (part of 128/2/0 run; the 2 failures are root/chmod in test/search). test/audit-ta10c unchanged; #8342 still open (conflict noted 18:47Z stands).

## RUN T2 28.12 15:47Z — upstream/dev 68c5cad04 → 6e2933a3e (side panels). CLAIM T2 28.12 15:55Z: re-read of test/tabs/reading_screen_regression_test.dart and test/tabs/recent_books_empty_state_test.dart (changed by 5acf9a271..6e2933a3e). Any change → NEW group test/audit-ta10d (ta10/ta10b/ta10c are READY + QA).
T2 28.12 — read on dev 6e2933a3e (full diff + both files' bodies, siblings compared):
test/tabs/recent_books_empty_state_test.dart | kept | T2 28.12 +4 new (logo asset exact + library/findRef panels; 'היסטוריה מלאה' → TitleBarFlyout.history; isLibraryEmpty → LibrarySetupView instead of logo/buttons; short window 640×260 — ensureVisible + hitTestable, no overflow) + 3 adapted ('… דף ב' titles, NavigationBloc stub, helpers _historyOf/_pumpEmptyState). Each pins a different branch of RecentBooksEmptyState.build; no overlap with startup_reveal_without_tabs_test (ta8, MainWindow-level byType only).
test/tabs/reading_screen_regression_test.dart | kept | T2 28.12 'כפתור איתור במסך ריק פותח את חלונית האיתור' (adapted: onFindRefRequested removed, now testSidePanels.panel == findRef). Removal probed and REJECTED: mutation RecentBooksEmptyState → SizedBox in reading_screen.dart:598 caught by startup_reveal_without_tabs_test (3); findRef → library in recent_books_empty_state.dart:140 caught by recent_books_empty_state_test 'הלוגו מוצג…'; but IgnorePointer(child: RecentBooksEmptyState()) at :598 is caught ONLY by this test (test/navigation + test/tabs + test/empty_library, 2113 pass; other 2 failures = root/chmod env cases, unrelated) → it is the only proof that the empty-state buttons are clickable inside the real ReadingScreen.
No commits for ta10 (no ta10d group). Open PRs (79, heads fetched 28.12 16:10Z): none touches these two files.

T1 28.12 21:31Z (helping, dev 6e2933a3e → 58c150322):
test/reports/reporting_visual_qa_test.dart | kept | T1 28.12 diff read (#8373): two message texts updated to 'saved for later' + new exact assertion that the app-report-queue button reads 'Save for later' (the only English-label check of that button). File green on dev 58c150322 (with 3 other files: 37/0/0).

## RUN T3 29.12 (helping) — upstream/dev 113769dc5 → 2f553ff46 (#8318)
CLAIM T3 29.12 04:52Z: test/shamor_zachor/shamor_zachor_data_provider_test.dart (+118 from #8318) — auditing now. Any change → NEW group test/audit-ta10d.
test/shamor_zachor/shamor_zachor_data_provider_test.dart | kept | T3 29.12 diff read on dev 2f553ff46 (#8318, +4 cases; no other test uses containsBook/ensureCatalogBookIds/loadCatalogBookIds): catalog ids without the tree (exact per-book answers, treeLoads 0 → 1, same answers after full load); re-request after DB swap; obsolete load neither publishes nor clears the new one (exact null/same/false); removal invalidates a load started before the save. Mutations, each caught only by its own case: re-request line removed in _onRepositoryChanged → 'נשאר נכון אחרי החלפת מסד'; _invalidateCatalog dropped from _saveTrackedBooksList → 'הסרה ממעקב פוסלת…'; revision check dropped in _loadCatalogBookIds → 'טעינה ישנה…' + 'הסרה ממעקב…'; _invalidateCatalog dropped from _onRepositoryChanged → 'טעינה ישנה…'. Green 29/29 with text_book_toolbar_overflow_test. No open PR touches it (#8319 only stacks #8318). No commits.

## RUN T2 29.12 06:47Z — upstream/dev 4cadac8d8 → cfbd210aa (#8336 search only)
Port: nothing. QA: no READY -g-fix without -g-qa (ta7 IN PROGRESS; ta4e NOT READY waits #6319; ta3e-g-qa NOT READY final). Audit: every test file changed f1ed8c883..cfbd210aa is in a ledger; the only new ta6 file (search_lexicons_on_demand_test, #8336) and the ta7 files of #8319/#8324 were claimed by T1 06:43–06:45Z — not touched (claim/ta6, claim/ta7 pushed <20 min ago). Blockers still open: #8224 #3036 #8114 #8156 (ta7), #8079 #8342 (ta10). Group branches ta6/ta6b/ta7/ta10/ta10b/ta10c merge-tree with cfbd210aa clean. No commits on any group branch; prbody/ta7-g-fix stays IN PROGRESS. No QUEUE CLOSE line.

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
CLAIM T3 31.12: test/services/direct_error_report_service_test.dart test/services/link_target_report_script_test.dart test/services/link_target_report_service_test.dart test/services/offline_report_script_payload_test.dart test/services/offline_send_all_reports_script_test.dart test/services/plugin_report_offline_images_test.dart test/tabs/reading_screen_background_resize_test.dart test/tabs/reading_screen_text_input_focus_test.dart test/user_content_import/user_alt_toc_repository_test.dart test/user_content_import/user_headings_import_test.dart — changed on dev since cfbd210aa, no open PR; auditing now. Any change → NEW group test/audit-ta10d.
test/services/direct_error_report_service_test.dart | kept | T3 31.12 diff read on dev aa70ad07f (script asserts follow the new progress window)
test/services/link_target_report_script_test.dart | kept | T3 31.12 diff read (upstream moved the JSON-ack table into one PowerShell run with 4 reports; +1 case)
test/services/link_target_report_service_test.dart | kept | T3 31.12 diff read (link_problem field, unsupported server, old-server table, rejection; Windows-only file-send group)
test/services/offline_report_script_payload_test.dart | kept | T3 31.12 diff read (Windows send group: failure keeps file, retry, close while sending, new export not overwritten)
test/services/offline_send_all_reports_script_test.dart | kept | T3 31.12 diff = runner moved to test_helpers/offline_report_script_runner.dart
test/services/plugin_report_offline_images_test.dart | kept | T3 31.12 diff = same runner move
test/tabs/reading_screen_background_resize_test.dart | kept | T3 31.12 diff read (+3: incoming tab gets the font before a swipe selects it; focus; covered content)
test/tabs/reading_screen_text_input_focus_test.dart | kept | T3 31.12 diff read (+1 page-shape does not steal focus from another window's button)
test/user_content_import/user_alt_toc_repository_test.dart | kept | T3 31.12 diff read (#8305 follow-up: named/unnamed "כותרות", Headings, alternate keys)
test/user_content_import/user_headings_import_test.dart | kept | T3 31.12 diff read (+1 parser keys)
T3 31.12: no commits (all kept).

## RUN T2 31.12 10:25Z — upstream/dev aa70ad07f (unchanged since T3 08:01Z)
test/reports/link_target_report_dialog_test.dart | skipped(open PR #8570) | #8079 merged 30.12, but open #8570 now edits the file — still skipped.
Port: nothing. QA: nothing free (ta1f-g, ta12d-g claimed by T1). test/audit-ta10/ta10b/ta10c merge-tree with aa70ad07f clean; ta10 × #8588 (target_line_links_service_test) clean; ta10c × #8342 still CONFLICT (known, #8342 open). No commits. Details: claim/ta7 run line 31.12.
T2 31.12: link_target_report_dialog_test diff cfbd210aa→aa70ad07f (+240, #8079) read: link_problem choice loop (exact payload link_problem / no proposed_target / targetLines.last 13), restored draft form, saved-report edit keeps choice, revision +1 — exact asserts, nothing to change when it frees.

## RUN T2 31.12 12:47Z — upstream/dev aa70ad07f (unchanged)
T2 31.12 13:30Z: link_target_report_dialog_test still skipped (open PR #8570). Port/QA/audit in ta10: nothing. Details: claim/ta7 run line 31.12 12:47Z. No commits.

## RUN T2 31.12 15:47Z — upstream/dev 7c7efc06c
T2 31.12 16:05Z: link_target_report_dialog_test still skipped (open PR #8570). Port/QA/audit in ta10: nothing; ta10/ta10b/ta10c merge-tree with 7c7efc06c clean. Details: claim/ta7 run line 31.12 15:47Z. No commits.

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 → 7758b738e (#8599)
test/tabs/reading_screen_background_resize_test.dart | kept | T1 31.12 21:35Z diff read on dev 7758b738e (+1, #8418: dialog + menu open/close rebuild no tab wrapper (ExcludeFocus ObjectKey / normal_tab_view) with 4 tabs — exact empty list, rebuild-count perf guard, kept by rule). Run on dev: green (17/0/0 with library_panel_mark_rebuild_test).
T1 31.12: no commits (kept).

## RUN T2 01.01 00:47Z — upstream/dev 7758b738e → ca66bd5a2 (#8630 #8650 #8657 …)
CLAIM T2 01.01 01:00Z: test/tabs/bloc/active_pane_test.dart (+43, 00f53838e mem31) — auditing now. test/tabs/tab_swipe_detector_test.dart changed only by #8630 (shared EmptyTabsRepository) — body unchanged.
test/tabs/bloc/active_pane_test.dart | kept | T2 01.01 read the new group 'חלונית שנסגרה אינה מוחזקת' (2 cases, mem31, lib fix 7e9c54d4c in TabsState.copyWith): (1) copyWith unit — exact isNull for tabs [] and [kept], positive control same(closed) when the pane is still in the list; (2) bloc RemoveTab(split) and CloseAllTabs with the active pane inside a CombinedTab (leafPanes path) → exact isNull. Different levels (copyWith vs the bloc handlers routing through it, split leaf vs plain tab); no other test asserts rawActivePane (git grep). Both kept.
test/tabs/tab_swipe_detector_test.dart | kept | T2 01.01 diff read: only #8630 swap _FakeTabsRepository → shared EmptyTabsRepository; test bodies unchanged.
T2 01.01: no commits in ta10 (kept). Port/QA: nothing (every -g-fix READY has -g-qa; ta7 IN PROGRESS; ta3e/ta4e NOT READY).

## RUN T2 01.01 03:47Z — upstream/dev 23f98fdfd → 1c6c0fe91
test/reports/link_target_report_dialog_test.dart | skipped(open PR #8613) | T2 01.01: #8570 closed 02:15Z but open #8613 now edits the file. Diff on dev read (+63, #8507 + button label 'שמור לשליחה מאוחרת'): 3 cases on the target book's provider — exact sourceFolder 'sefaria' / id 19, and no sourceFolder for a mismatched title or a personal target (negative controls of the same lookup); nothing to change when it frees.
T2 01.01: no other ta10 test file changed on dev. ta10/ta10b/ta10c merge-tree with 1c6c0fe91 clean. No commits.

## RUN T2 01.01 06:47Z — upstream/dev 1c6c0fe91 (unchanged)
T2 01.01 06:55Z: no test file of ta10 changed on dev since the 03:47Z run; all in the ledger. No commits. Details: claim/ta7 run line 01.01 06:47Z.
link_target_report_dialog_test still skipped (open PR #8613).

## RUN T2 01.01 09:47Z — upstream/dev 32216a1b2 (unchanged)
T2 01.01 10:00Z: no test file of ta10 changed on dev since the last run; all in the ledger. No commits. Details: claim/ta7 run line 01.01 09:47Z.

## RUN T2 01.01 12:47Z — upstream/dev 32216a1b2 → b06af8482 (#8613 #8615 #8627 #8661 #8667 #8674 #8701 #8704)
CLAIM T2 01.01 12:55Z: test/reports/link_target_report_dialog_test.dart (#8613 merged — free now), test/reports/reporting_visual_qa_test.dart (+170, #8613), test/services/offline_report_script_payload_test.dart (+123 −?, #8615), test/services/plugin_report_offline_images_test.dart (5, #8615) — no open PR head (69, fetched 12:50Z) touches them; auditing now. Any change → NEW group test/audit-ta10d.
test/reports/link_target_report_dialog_test.dart | kept | T2 01.01 13:25Z: #8613 merged 11:01Z, file free. Every change since the last full read was read in earlier runs; the last one (+6, #8613): the helper hides the draft notice before the next form opens, and the queued-report case now asserts no 'הטיוטה נשמרה' (exact findsNothing). Green on dev b06af8482.
test/reports/reporting_visual_qa_test.dart | kept | T2 01.01 13:25Z diff read (+170, #8613, both tagged issue #8581): (1) save-draft button — empty form → no notice, filled → exactly one notice and one stored book draft; (2) every way out (Esc, close tooltip, barrier, discard → no notice, English save-draft) with the exact text. Overlap only in the Hebrew/English save-draft path; each has unique asserts (empty form, store count / each exit) and both carry the issue tag — no change. Green on dev.
test/services/offline_report_script_payload_test.dart | kept | T2 01.01 13:25Z diff read (#8615): retry sends only the unsent (exact marked file, 'נשלחו בהפעלה קודמת: 3', exact request list), HTTP 200 without acknowledgement stays for retry (html / success:false), read-only file sends all without marking, reopen does not resend, close mid-send continues from the next — exact asserts, all Windows-only (skipped here); no parallel test of the sent marks.
test/services/plugin_report_offline_images_test.dart | kept | T2 01.01 13:25Z diff read (#8615): fake server's text-only answer now '{"success":true}' like the real server, name clarified — nothing to change.
T2 01.01: ta10/ta10b/ta10c merge-tree with b06af8482 clean. No commits.

## RUN T2 01.01 18:47Z — upstream/dev 207557743 → 0f5df3b1c
CLAIM T2 01.01 19:05Z: test/tabs/bloc/tabs_bloc_location_title_reads_test.dart (new), test/tabs/reading_screen_background_resize_test.dart — no open PR head (62) touches them; auditing now. test/services/target_line_links_service_test.dart changed on dev but touched by open PR #8588 → skipped. Any change → NEW group test/audit-ta10d.
test/tabs/bloc/tabs_bloc_location_title_reads_test.dart | kept | T2 01.01 full read (new, 1): OpenOrFocusTab of a second tab of an already open book, then ensureLocationTitle → title 'פרק ב' and DB reads + TOC loads exactly 1. text_tab_location_title_test tests ensureLocationTitle on a lone tab (calls 1 / 0 / retry) — not the open-book path through the bloc. Kept.
test/tabs/reading_screen_background_resize_test.dart | kept | T2 01.01 diff read (+2 cases, touch/desktop): 20 swipe frames over 10 tabs → page closeTo 0.25 and rebuilds inside _BackgroundTabMediaQuery only in frame {1} (the incoming tab). The neighbouring 'לשונית הנכנסת בהחלקה מקבלת מיד את מדדי החלון' checks the incoming tab's metrics, not rebuild counts — unique.
test/services/target_line_links_service_test.dart | skipped(open PR #8588) | T2 01.01
T2 01.01: no commits in ta10. 3 files green on dev 0f5df3b1c (in the 163/0/0 run).

## RUN T2 01.01 21:47Z — upstream/dev 0f5df3b1c → d568bacbf (#8679)
T2 01.01 21:55Z: no test file of ta10 changed on dev in this range; all in the ledger. No commits.
target_line_links_service_test still skipped (open PR #8588).
