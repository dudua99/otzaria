# claim ta12 (S3) — started 2026-12-14 20:14 UTC; re-run 2026-12-15 07:31 UTC (deep audit)

LEDGER (DEEP: every test body read and compared with siblings). batch ta12-2 = branch test/audit-plugins-services-ta12-2 (prbody/ta12-2-fix); batch ta12-3 = branch test/audit-plugins-services-ta12-3 (prbody/ta12-3-fix); batch ta12-4 = branch test/audit-plugins-services-ta12-4 (in progress).
test/plugins/services/bundled_plugin_ids_test.dart | kept | batch ta12-2
test/plugins/services/plugin_android_file_export_test.dart | kept | batch ta12-2
test/plugins/services/plugin_asset_scheme_test.dart | kept | batch ta12-2
test/plugins/services/plugin_book_content_gate_test.dart | kept | batch ta12-2
test/plugins/services/plugin_content_security_policy_test.dart | kept | batch ta12-2
test/plugins/services/plugin_deep_link_policy_test.dart | fully read; 1 weak test strengthened (7f80b4b) — counts as audited | batch ta12-2
test/plugins/services/plugin_design_rules_test.dart | kept | batch ta12-2
test/plugins/services/plugin_dev_watch_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_discard_diagnostics_test.dart | kept | batch ta12-2
test/plugins/services/plugin_discard_policy_test.dart | kept | batch ta12-2
test/plugins/services/plugin_download_handler_test.dart | kept | batch ta12-2
test/plugins/services/plugin_download_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_extended_validator_strip_test.dart | kept | batch ta12-2
test/plugins/services/plugin_external_editions_registry_test.dart | kept | batch ta12-2
test/plugins/services/plugin_file_drop_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_headless_test.dart | kept | batch ta12-2
test/plugins/services/plugin_highlight_anchor_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_highlight_renderer_test.dart | kept | batch ta12-2
test/plugins/services/plugin_host_shortcuts_test.dart | kept | batch ta12-2
test/plugins/services/plugin_ignore_test.dart | fully read; batch ta12-3: 1 dup removed (e6186b1) | batch ta12-2
test/plugins/services/plugin_in_book_search_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_install_results_log_test.dart | kept | batch ta12-2
test/plugins/services/plugin_installer_uninstall_test.dart | kept | batch ta12-2
test/plugins/services/plugin_network_access_resolver_test.dart | kept | batch ta12-2
test/plugins/services/plugin_network_fetch_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_network_gate_test.dart | kept | batch ta12-2
test/plugins/services/plugin_network_policy_test.dart | kept | batch ta12-2
test/plugins/services/plugin_new_tab_page_registry_test.dart | kept | batch ta12-2
test/plugins/services/plugin_note_location_test.dart | kept | batch ta12-2
test/plugins/services/plugin_packager_cli_test.dart | kept | batch ta12-2
test/plugins/services/plugin_page_launcher_test.dart | kept | batch ta12-2
test/plugins/services/plugin_path_safety_folder_test.dart | fully read; batch ta12-3: 7 weak isNotNull -> reason message (6fcf23e) | batch ta12-2
test/plugins/services/plugin_process_recovery_test.dart | kept | batch ta12-2
test/plugins/services/plugin_reader_actions_test.dart | kept | batch ta12-2
test/plugins/services/plugin_ref_line_resolver_test.dart | kept | batch ta12-2
test/plugins/services/plugin_restore_state_store_test.dart | kept | batch ta12-2
test/plugins/services/plugin_runtime_dispatcher_regression_test.dart | kept | batch ta12-2
test/plugins/services/plugin_runtime_state_test.dart | kept | batch ta12-2
test/plugins/services/plugin_settings_access_policy_test.dart | kept | batch ta12-2
test/plugins/services/plugin_shortcut_registry_test.dart | kept | batch ta12-2
test/plugins/services/plugin_shortcut_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_store_link_parser_test.dart | kept | batch ta12-2
test/plugins/services/plugin_tab_info_test.dart | kept | batch ta12-2
test/plugins/services/plugin_text_normalization_service_test.dart | fully read; batch ta12-3: 1 dup removed (bb33a36) | batch ta12-2
test/plugins/services/plugin_ui_origin_routing_test.dart | kept | batch ta12-2
test/plugins/services/plugin_unsaved_changes_registry_test.dart | kept | batch ta12-2
test/plugins/services/plugin_update_check_service_test.dart | kept | batch ta12-2
test/plugins/services/plugin_user_folder_grants_test.dart | kept | batch ta12-2
test/plugins/services/plugin_user_folder_test.dart | kept | batch ta12-2
test/plugins/services/plugin_webview_failure_log_test.dart | kept | batch ta12-2
test/plugins/services/plugin_webview_focus_test.dart | kept | batch ta12-2
test/plugins/services/plugin_webview_permission_gate_test.dart | kept (read 1-263) | batch ta12-2
test/plugins/services/plugin_webview_rdp_hwnd_test.dart | kept | batch ta12-2
test/plugins/services/plugin_webview_runtime_test.dart | kept | batch ta12-2
test/plugins/services/plugin_webview_settings_updater_test.dart | kept | batch ta12-2
test/plugins/services/reader_section_sync_gate_test.dart | kept | batch ta12-2
test/plugins/services/startup_crash_counter_test.dart | kept | batch ta12-2
test/plugins/services/text_source_map_service_test.dart | kept | batch ta12-2
test/plugins/services/webview_backend_observation_test.dart | kept | batch ta12-2
test/plugins/services/windows_arch_info_test.dart | kept | batch ta12-2

PARTIAL / NEEDS COMPLETION (files touched or partly read in the deep run — remaining tests NOT yet audited):
test/plugins/services/bundled_plugin_seed_service_test.dart | partial | read 100-345
test/plugins/services/plugin_apple_media_resume_test.dart | partial | read 195-345
test/plugins/services/plugin_condition_evaluator_test.dart | partial | read 60-110,352-436
test/plugins/services/plugin_correction_cookbook_flow_test.dart | partial | changed in ta12-2: 1 noop removed in ta12-2; read 290-545 + helpers
test/plugins/services/plugin_extended_validator_test.dart | partial | changed in ta12-2: 3 dup removed + 1 weak fixed in ta12-2; read only lines 1-77, 765-1035 + names — remaining tests unread
test/plugins/services/plugin_file_download_service_test.dart | partial | changed in ta12-2: 2 weak fixed in ta12-2; read lines 1-800 + names
test/plugins/services/plugin_fs_workspace_test.dart | partial | read 1-200,340-392 + names
test/plugins/services/plugin_installer_service_test.dart | partial | changed in ta12-2: refactor 4 in ta12-2; read 100-335
test/plugins/services/plugin_keyboard_focus_test.dart | partial | read 100-420
test/plugins/services/plugin_library_books_registry_test.dart | partial | read 425-690 only
test/plugins/services/plugin_manifest_validator_test.dart | partial | batch ta12-3: 1 weak (background missing message); read lines 250-292 only
test/plugins/services/plugin_packager_test.dart | partial | changed in ta12-2: 1 weak fixed in ta12-2; partly read
test/plugins/services/plugin_page_launcher_new_instance_test.dart | partial | changed in ta12-2: 1 dup removed in ta12-2; most of file read
test/plugins/services/plugin_report_service_test.dart | partial | batch ta12-3: 2 weak (messages); read 138-164, 233-270 only
test/plugins/services/plugin_runtime_dispatcher_test.dart | partial | read 860-1030 only
test/plugins/services/plugin_search_field_session_service_test.dart | partial | ta12-4 (branch in /home/user/scratch): 3 weak (c9e9721); read lines 40-385
test/plugins/services/plugin_text_occurrence_service_test.dart | partial | read ~65%
test/plugins/services/plugin_text_reader_registry_test.dart | partial | batch ta12-3: 1 weak (546e8f4)+format commit (183340f); read lines 1-140 + isNotNull spots only
test/plugins/services/plugin_toolbar_registry_test.dart | partial | read 1-80,133-230
test/plugins/services/reader_section_content_tracker_test.dart | partial | batch ta12-3: 1 weak (hash exact value); read lines 1-125 only
test/plugins/services/reader_selection_service_test.dart | partial | changed in ta12-2: 1 dup removed in ta12-2; read 1-335
test/plugins/services/webview2_creation_diagnostics_test.dart | partial | batch ta12-3: flaky test fixed (cb62ea7); file partly read (205-260, 395-440)

SCAN-LEVEL ONLY (batch ta12-1, first run: heuristic + sampled read — NOT audited under the DEPTH RULE; re-audit pending). skipped(open PR) line is final.
test/plugins/services/bundled_plugin_upgrade_concurrency_test.dart | scan-level | batch ta12-1
test/plugins/services/context_menu_registry_test.dart | fixed(merged upstream) | batch ta12-1
test/plugins/services/installed_fonts_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_archive_extractor_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_asset_scheme_platform_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_book_correction_html_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_book_correction_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_correction_recovery_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_correction_session_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_dev_loader_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_divine_names_filter_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_download_service_lifecycle_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_event_divine_names_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_external_search_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_file_download_cancellation_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_fonts_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_highlight_registry_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_installer_uninstall_concurrency_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_lazy_activation_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_network_optional_test.dart | skipped(open PR)
test/plugins/services/plugin_new_tab_page_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_protocol_registration_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_remote_file_cache_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_runtime_dispatcher_lifecycle_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_search_field_actions_registry_filter_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_startup_contributions_service_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_suspend_confirmation_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_when_condition_filtering_test.dart | scan-level | batch ta12-1
test/plugins/services/plugin_zstd_extraction_test.dart | scan-level | batch ta12-1
test/plugins/services/reader_location_tracker_pdf_page_test.dart | scan-level | batch ta12-1
test/plugins/services/reader_location_tracker_test.dart | scan-level | batch ta12-1
test/plugins/services/text_source_map_engine_test.dart | scan-level | batch ta12-1

NOTE: files already listed in claim/ta2 were skipped (plugin_highlight_ink, plugin_section_text_map_service, plugin_download_handler, plugin_webview_diagnostics, plugin_webview_runtime, plugin_fs_service, plugin_crash_guard, plugin_file_server, plugin_store_link_parser, plugin_extended_validator_startup) — they belong to ta2; where this run read them anyway the notes are informational only.
