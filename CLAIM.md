# claim ta2 (S2) — started 2026-12-14 11:50 UTC
LEDGER
test/plugins/services/plugin_highlight_ink_test.dart | batch ta2-1 (fixed)
test/plugins/services/plugin_section_text_map_service_test.dart | batch ta2-1 (fixed)
test/plugins/services/plugin_download_handler_test.dart | kept | batch ta2-1
test/plugins/services/plugin_webview_diagnostics_test.dart | kept | batch ta2-1
test/plugins/services/plugin_webview_runtime_test.dart | kept | batch ta2-1
test/plugins/services/plugin_fs_service_test.dart | kept | batch ta2-1
test/plugins/services/plugin_crash_guard_test.dart | kept | batch ta2-1
test/plugins/declarative/declarative_selection_action_test.dart | kept | batch ta2-1
test/plugins/bridge/plugin_bridge_calendar_test.dart | batch ta2-2 (fixed)
test/plugins/bridge/plugin_bridge_links_api_test.dart | kept | batch ta2-2
test/plugins/bridge/plugin_bridge_reader_tabs_api_test.dart | kept | batch ta2-2
test/plugins/bridge/plugin_save_target_test.dart | kept | batch ta2-2
test/plugins/bridge/plugin_jewish_date_payload_builder_test.dart | kept | batch ta2-2
test/plugins/bridge/plugin_bridge_correction_sessions_test.dart | kept | batch ta2-2
test/plugins/database/plugin_database_bootstrap_test.dart | kept | batch ta2-2
test/plugins/services/plugin_file_server_test.dart | kept | batch ta2-2
test/plugins/services/plugin_store_link_parser_test.dart | kept | batch ta2-2
test/plugins/view/plugin_install_screen_test.dart | kept | batch ta2-2
test/plugins/view/plugin_background_host_test.dart | kept | batch ta2-2
test/plugins/view/plugin_search_field_selection_test.dart | kept | batch ta2-2
test/plugins/plugin_drop_guard_script_test.dart | kept | batch ta2-2
test/plugins/plugin_webrtc_block_script_test.dart | kept | batch ta2-2
test/plugins/plugin_linkify_script_test.dart | kept | batch ta2-2
test/plugins/linux_webview_dependency_test.dart | kept | batch ta2-2
test/plugins/services/plugin_extended_validator_startup_test.dart | kept | batch ta2-2
test/plugins/bloc/plugin_system_bloc_correction_drafts_test.dart | kept | batch ta2-2
NOTE: run 2 (15:10-): env needs apt libgtk-3-dev for tests to build; heuristic scan of all plugins/ (no-expect, isNotNull/findsWidgets, duplicate names) found only 1 weak test; area quality is high.  remaining ~295 files not yet audited (only scan-level pass: no-expect / duplicate-name / isNotNull heuristics).
test/plugins/bloc/plugin_system_bloc_notifications_cold_start_test.dart | kept | batch ta2-3
test/plugins/bloc/plugin_system_bloc_reset_notifications_cold_start_test.dart | kept | batch ta2-3
test/plugins/utils/fluent_icon_resolver_freshness_test.dart | kept | batch ta2-3
test/plugins/view/plugin_error_views_state_test.dart | kept | batch ta2-3
test/plugins/view/safe_mode_controls_test.dart | kept | batch ta2-3
test/plugins/view/plugin_boot_fonts_isolate_test.dart | kept | batch ta2-3
test/plugins/view/plugin_load_generation_test.dart | kept | batch ta2-3
test/plugins/view/plugin_reference_resolver_wiring_test.dart | kept | batch ta2-3
test/plugins/view/plugin_download_sdk_script_test.dart | kept | batch ta2-3
test/plugins/view/plugin_semantic_sdk_script_test.dart | kept | batch ta2-3
test/plugins/models/plugin_rpc_response_test.dart | kept | batch ta2-3
test/plugins/models/plugin_install_user_initiated_test.dart | kept | batch ta2-3
test/plugins/declarative/declarative_toolbar_template_compiler_test.dart | kept | batch ta2-3
test/plugins/bloc/plugin_system_bloc_bulk_reload_test.dart | kept | batch ta2-3
test/plugins/bloc/plugin_system_bloc_declarative_signature_test.dart | kept | batch ta2-3
test/plugins/bloc/plugin_updates_cubit_test.dart | kept | batch ta2-3
test/plugins/bloc/plugin_system_bloc_hidden_test.dart | kept | batch ta2-3
test/plugins/models/plugin_network_allowlist_branch_sync_test.dart | kept | batch ta2-3
test/plugins/models/plugin_install_decision_test.dart | kept | batch ta2-3
NOTE: run 3 (20:15 UTC 14.12): fresh env (Flutter 3.50.1, libgtk-3-dev). Read the files above in full + automated scan over all 164 remaining non-services files (tests without expect/verify, tautologies, isNotNull/isA-only, duplicate names across files): no no-op or duplicate found; weak-assertion hits (isA/isNotNull) were all accompanied by value assertions. No batch branch pushed. ~145 files still only scan-level audited.
NOTE: run 4 (15.12 07:31Z, worker S2): 7 sub-readers read every test body of all 147 non-services files left (list: plugins/ minus ledger minus open-PR files); candidates verified by mutation before any change.
test/plugins/utils/plugin_icon_resolver_test.dart | batch ta2-4 (fixed)
test/plugins/models/plugin_book_identity_test.dart | batch ta2-5 (fixed)
test/plugins/models/plugin_network_allowlist_test.dart | batch ta2-5 (fixed)
test/plugins/storage/plugin_system_database_install_test.dart | batch ta2-6 (fixed)
test/plugins/storage/plugin_system_database_reorder_test.dart | batch ta2-6 (fixed)
test/plugins/bridge/plugin_bridge_adapter_test.dart | batch ta2-7 (fixed)
test/plugins/bridge/plugin_bridge_book_details_api_test.dart | batch ta2-7 (fixed)
test/plugins/bridge/plugin_bridge_permission_table_test.dart | batch ta2-7 (fixed)
test/plugins/declarative/declarative_program_compiler_test.dart | batch ta2-8 (fixed)
test/plugins/declarative/declarative_plugin_host_service_test.dart | batch ta2-8 (fixed)
test/plugins/view/webview_environment_holder_test.dart | batch ta2-9 (fixed)
test/plugins/view/plugin_tab_page_entrypoint_test.dart | batch ta2-9 (fixed)
test/plugins/view/widgets/plugin_drop_zone_test.dart | batch ta2-9 (fixed)
test/plugins/view/plugin_search_field_actions_test.dart | batch ta2-9 (fixed)
test/plugins/bridge/plugin_bridge_remote_file_test.dart | batch ta2-10 (fixed)
test/plugins/bridge/plugin_bridge_ui_message_tap_test.dart | batch ta2-10 (fixed)
test/plugins/bridge/plugin_extract_zstd_test.dart | batch ta2-10 (fixed)
test/plugins/bridge/plugin_bridge_ui_print_test.dart | batch ta2-10 (fixed)
test/plugins/bridge/plugin_search_api_test.dart | batch ta2-11 (fixed)
test/plugins/storage/plugin_system_database_migration_test.dart | batch ta2-12 (fixed)
