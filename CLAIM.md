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
NOTE: run 5 (15.12 12:27Z, worker S2): 8 sub-readers read every test body of the 126 remaining non-services files (full-body read, siblings by imports); candidates verified by mutation by me. Branch test/audit-plugins-models-utils-ta2-13 (2 commits), prbody/ta2-13-fix. Rejected after mutation: installed_plugin_test:160, handler_test:1455, set_fullscreen:204. Unverified low-confidence candidates left: plugin_method_versions_test:12/27, spec_freshness:287, registry_repository_test:161/387, webview_data_folder_writable_test:72, print_file_screen_test:420.
test/plugins/bloc/plugin_system_bloc_dev_rescan_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_download_lifecycle_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_duplicate_name_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_groups_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_install_local_results_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_install_permissions_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_local_downgrade_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_new_tab_page_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_permission_revoke_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_process_duties_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_reload_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_remote_close_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_reorder_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_reset_data_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_safe_mode_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_store_app_version_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_bloc_uninstall_notifications_test.dart | kept | batch ta2-13
test/plugins/bloc/plugin_system_state_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_attached_databases_api_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_adapter_method_drift_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_adapter_theme_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_android_export_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_book_correction_api_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_doc_folders_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_handler_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_notes_api_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_notification_id_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_print_file_screen_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_reader_copy_selection_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_reader_fixed_page_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_reader_print_range_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_safer_mode_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_search_field_actions_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_set_fullscreen_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_set_tab_info_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_set_unsaved_changes_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_workspace_api_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_download_progress_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_reader_copy_options_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_reference_resolver_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_semantic_api_test.dart | kept | batch ta2-13
test/plugins/bridge/reader_book_identity_bridge_test.dart | kept | batch ta2-13
test/plugins/database/plugin_database_service_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_host_action_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_library_book_access_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_local_service_notifications_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_program_executor_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_program_repository_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_settings_storage_commands_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_storage_writer_test.dart | kept | batch ta2-13
test/plugins/declarative/declarative_toolbar_binding_service_test.dart | kept | batch ta2-13
test/plugins/design_guide/design_gallery_contract_test.dart | kept | batch ta2-13
test/plugins/design_guide/design_guide_snippets_test.dart | kept | batch ta2-13
test/plugins/design_guide/design_guide_tokens_test.dart | kept | batch ta2-13
test/plugins/integration/plugin_correction_end_to_end_test.dart | kept | batch ta2-13
test/plugins/models/installed_plugin_offline_mode_test.dart | batch ta2-13 (fixed)
test/plugins/models/installed_plugin_test.dart | kept | batch ta2-13
test/plugins/models/plugin_api_catalog_test.dart | kept | batch ta2-13
test/plugins/models/plugin_manifest_multi_instance_test.dart | kept | batch ta2-13
test/plugins/models/plugin_manifest_test.dart | kept | batch ta2-13
test/plugins/models/plugin_network_permission_mode_test.dart | kept | batch ta2-13
test/plugins/models/plugin_permission_labels_test.dart | kept | batch ta2-13
test/plugins/models/plugin_search_dialog_item_test.dart | kept | batch ta2-13
test/plugins/models/plugin_search_field_action_test.dart | kept | batch ta2-13
test/plugins/models/plugin_startup_contributions_test.dart | kept | batch ta2-13
test/plugins/models/plugin_valid_permissions_test.dart | kept | batch ta2-13
test/plugins/models/plugin_when_condition_test.dart | kept | batch ta2-13
test/plugins/plugin_api_reference_format_test.dart | kept | batch ta2-13
test/plugins/plugin_method_versions_test.dart | batch ta2-14 (fixed)
test/plugins/plugin_spec_freshness_test.dart | kept | batch ta2-13
test/plugins/repository/plugin_registry_repository_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_correction_draft_store_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_system_database_clear_data_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_system_database_installed_cache_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_system_database_kv_bulk_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_system_database_kv_write_test.dart | kept | batch ta2-13
test/plugins/storage/plugin_system_database_off_ui_test.dart | kept | batch ta2-13
test/plugins/utils/fluent_icon_resolver_contract_test.dart | kept | batch ta2-13
test/plugins/utils/highlight_click_resolver_test.dart | kept | batch ta2-13
test/plugins/utils/platform_brightness_listener_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_context_menu_entries_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_contribution_instance_routing_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_dev_tools_mode_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_executable_files_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_fullscreen_event_forwarder_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_icon_compatibility_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_icon_resolver_usage_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_safe_mode_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_toolbar_actions_test.dart | kept | batch ta2-13
test/plugins/utils/plugin_version_utils_test.dart | kept | batch ta2-13
test/plugins/utils/reader_location_identity_test.dart | kept | batch ta2-13
test/plugins/utils/reader_location_resolver_test.dart | batch ta2-13 (fixed)
test/plugins/utils/reader_plugin_toolbar_actions_test.dart | kept | batch ta2-13
test/plugins/view/plugin_actions_test.dart | kept | batch ta2-13
test/plugins/view/plugin_background_host_eviction_test.dart | kept | batch ta2-13
test/plugins/view/plugin_boot_app_version_test.dart | kept | batch ta2-13
test/plugins/view/plugin_confirmation_dialog_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_composition_provenance_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_controller_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_editing_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_hide_marks_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_highlight_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_keyboard_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_no_jump_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_paragraph_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_projection_test.dart | kept | batch ta2-13
test/plugins/view/plugin_correction_session_banner_test.dart | kept | batch ta2-13
test/plugins/view/plugin_creation_failure_routing_test.dart | kept | batch ta2-13
test/plugins/view/plugin_dev_server_load_test.dart | kept | batch ta2-13
test/plugins/view/plugin_group_dialog_test.dart | kept | batch ta2-13
test/plugins/view/plugin_highlight_frame_overlay_test.dart | kept | batch ta2-13
test/plugins/view/plugin_host_shortcut_script_test.dart | kept | batch ta2-13
test/plugins/view/plugin_install_screen_layout_test.dart | kept | batch ta2-13
test/plugins/view/plugin_install_screen_pop_result_test.dart | kept | batch ta2-13
test/plugins/view/plugin_settings_screen_empty_permissions_test.dart | kept | batch ta2-13
test/plugins/view/plugin_tab_horizontal_scroll_test.dart | kept | batch ta2-13
test/plugins/view/plugin_tab_webview_settings_test.dart | kept | batch ta2-13
test/plugins/view/plugin_text_reader_navigation_test.dart | kept | batch ta2-13
test/plugins/view/plugin_update_chip_test.dart | kept | batch ta2-13
test/plugins/view/plugin_webview2_missing_view_test.dart | kept | batch ta2-13
test/plugins/view/plugin_webview_failed_view_test.dart | kept | batch ta2-13
test/plugins/view/plugin_webview_file_server_gate_test.dart | kept | batch ta2-13
test/plugins/view/plugin_webview_multiview_test.dart | kept | batch ta2-13
test/plugins/view/webview_android_prewarm_test.dart | kept | batch ta2-13
test/plugins/view/webview_data_folder_writable_test.dart | kept | batch ta2-13
test/plugins/view/widgets/plugin_webview_focus_restorer_test.dart | kept | batch ta2-13
test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart | skipped(open PR)
test/plugins/bridge/plugin_semantic_bridge_test.dart | skipped(open PR)
test/plugins/storage/plugin_system_database_groups_test.dart | skipped(open PR)
NOTE: ta2-14 pushed (plugin_method_versions dup removal, verified by 2 mutations). Remaining unverified low-confidence candidates: spec_freshness:287, registry_repository_test:161/387, webview_data_folder_writable_test:72. Rejected by mutation: installed_plugin_test:160, handler_test:1455, set_fullscreen:204.
NOTE: 16.12 run (T1, 07:50Z): the remaining low-confidence candidates were read in full and decided — all KEEP, no batch:
- plugin_spec_freshness_test.dart:287 'כל method בקטלוג מוכר במפרט' — guards the generator's logic (catalog vs apiMethods+undocumented); 'מעודכן מול קבועי האפליקציה' only compares the committed spec to the generator, so it would not catch a generator that drops methods after regeneration. KEEP.
- plugin_registry_repository_test.dart:161 'every plugin reads as disabled' — safe-mode reads with the decision already resolved (2 plugins); :92 covers the pending-decision path. Different input. KEEP. :387 empty list — real edge case (max of empty). KEEP.
- webview_data_folder_writable_test.dart:72 'override של בדיקות עוקף את הדיסק' — inside the 'issue #1031' group → protected. KEEP.
- plugin_bridge_print_file_screen_test.dart:420 — the line `expect(await _pumpUntil(tester, () => true), isTrue)` is tautological, but the test's real assertion (preview finishes with a live PdfViewer behind) is sound; no mutation can show the old passes / new fails. KEEP.
ta2: all files audited, no open candidates.

## T1 16.12 17:10Z — open lead (not changed; needs a decision or a larger harness change)
- test/plugins/view/plugin_background_host_test.dart :590 'אין תוספים כלל', :597 'תוסף ללא הצהרת run_on_startup', :606 'הצהרה על run_on_startup בלי הרשאה מוענקת' — all assert initializeCalls==0, but the host never activates on load for ANY input: activation only comes through PluginLazyActivationService (syncPlugin + onBroadcast, see the positive :703), and the gates the names describe (permission L295 / trigger L299 in plugin_startup_contributions_service.dart) live in PluginStartupContributionsService, which this harness never wires. Proof: deleting the L295 permission gate leaves all host tests green; plugin_startup_contributions_service_test.dart :430, :607 'lazy activation requires the app.run_on_startup permission' and the app.startup twin fail. Per the name-vs-input rule this is FIX-WEAK (wire the contributions service into the host harness so the gate is exercised), not a removal; not done this run (harness change too large for the time left).
UPDATE T1 16.12 17:12Z: lead resolved for :606 → batch ta2-15 (FIX-WEAK; contributions service wired via forTesting + tester.runAsync, event fired; mutation L295 gate removed → Expected 0 Actual 1). 4c8466961 + format commit 34dc8c3cb, prbody/ta2-15-fix READY; plugins/view 630/4/0 base=branch. :590/:597 kept (no separate lib gate).
test/plugins/view/plugin_background_host_test.dart | batch ta2-15
## T3 16.12 22:20Z (helping, T1 list) — new file on upstream/dev 49c9d9cd8
test/plugins/bridge/plugin_icon_api_test.dart | kept | T3 16.12 (3 bodies read; only test of resolvePluginIcons; mutations caught: Light font package override removed → 'Fluent Light' test fails; color dropped from cache key → 'resolve both libraries' fails)
NOTE T3: all other test/plugins (non-services) files are in this ledger or claim/ta12.
## T1 17.12 00:21Z — new files on upstream/dev 03ad28b55 (issue #7338 fix)
test/plugins/bloc/plugin_system_bloc_db_read_failure_test.dart | kept | T1 17.12 (3 bodies read; siblings: tools_management_panel_test, plugin_registry_repository_test — none drives LoadPlugins into SqliteException. Mutation: always emit PluginSystemError in the SqliteException branch (drop the 'state is! PluginSystemLoaded' guard) → 'כשל קריאה ברענון אינו מרוקן רשימה' fails, only it. Note: that test waits a fixed 50ms instead of awaiting the handler — false-green only under extreme load, not flaky-failing; left as is.)
test/plugins/storage/plugin_system_database_read_failure_test.dart | kept | T1 17.12 (3 bodies read; test1 = log-once + file untouched, test2 = resultCode 11 + main connection dropped/reopened, test3 = retry stays on the original db path; shared tail 'restore → 2 plugins' but each has unique assertions. Mutation: drop '_reopenPath = _dbPath' → only test3 fails.)

Run summary T1 17.12 09:21–09:35Z: QA ta13-23 READY (prbody/ta13-23-qa, branch unchanged 2f8df97c3). Ledger check vs upstream/dev e0293da15: ta1–ta14 + dependencies/external_catalog — 0 unaudited test files (open-PR files excluded). Nothing left to audit.

Run summary T1 17.12 12:21–12:35Z: QA queue empty (ta13-22-fix is NOT READY — coordinator decision on open PR #6283; ta13-2/ta6-4/ta6-5 -qa NOT READY = coordinator decisions, no concrete fix request). upstream/dev unchanged (e0293da15): 0 unaudited test files in ta1–ta14 (open-PR files excluded). Nothing left to audit.

Run summary T1 17.12 15:21–15:30Z: QA queue empty (only NOT READY coordinator decisions: ta13-22-fix, ta13-2/ta6-4/ta6-5 -qa). upstream/dev unchanged (e0293da15): 2914 test files vs all ledgers + open-PR list → 0 unaudited. Nothing left to audit.

Run summary T1 17.12 18:21–18:30Z: QA queue empty (only NOT READY coordinator decisions: ta13-22-fix, ta13-2/ta6-4/ta6-5 -qa). upstream/dev unchanged (e0293da15): 2914 test files vs all ledgers + open-PR list → 0 unaudited. Nothing left to audit.

Run summary T1 17.12 21:21–21:35Z: QA queue empty (only NOT READY coordinator decisions: ta13-22-fix, ta13-2/ta6-4/ta6-5 -qa). upstream/dev moved to 48208cfd8 (13 test files changed since e0293da15, all already in ledgers; no new test file): 2914 test files vs all ledgers + open-PR list → 0 unaudited. Nothing left to audit.

## T3 17.12 22:55Z — new file on upstream/dev 796a8aa69 (T1's area; T1 last pushed 21:24Z)
test/plugins/view/plugin_runtime_permission_prompt_test.dart | kept | T3 17.12 (all 6 bodies read; exact bool results + dialog text. Distinct paths of askPluginRuntimePermission: null context, safer-mode block, context unmounted before "אשר", אשר/לא עכשיו, barrier dismiss (null). Mutation `approved == true` → `!= false` → only the dismiss test fails (so it is not a dup of "לא עכשיו"). plugin_tab_page_entrypoint_test 'אישור אחרי הסתרת טאב' covers the hidden-tab isCurrent gate in plugin_tab_page.dart, a different path. 6/6 on dev.)

Run summary T1 18.12 00:21–01:20Z: QA ta4-26 → prbody/ta4-26-qa READY (3 mutations reproduced, calendar widgets 148→146, coverage identical); QA ta7-21 → prbody/ta7-21-qa READY (68 open PRs checked: none touches pdf_book_screen_test; 4 mutations caught by remaining tests; pdf_book 1275→1259, coverage identical). ta10-20 QA claimed by T2 (00:48Z) → left to T2. ta5: last new file test/utils/file/hebrew_dated_file_name_test.dart audited, kept. upstream/dev 5af2c4187: 17 test files outside all ledgers — 15 on the skip list with their PR still open (3442 6368 6385 6554 6840 6969 7085), 2 new text_book files claimed by T2 (01:16Z). Nothing left for T1. Env note: Linux native-asset build needs apt libgtk-3-dev.

Run summary T1 18.12 03:21–03:42Z: QA queue empty (only NOT READY coordinator decisions: ta13-22-fix, ta13-2/ta6-4/ta6-5 -qa). upstream/dev 926007d86: 6 new test files outside all ledgers, all audited by T1 (none of T1's own areas): ta7 book_common/report_menu_entry_test → batch ta7-22 (1 dup removed; branch test/audit-book-common-report-menu-ta7-22 951899000, prbody/ta7-22-fix READY, needs QA by T2/T3); ta13 indexing_resource_mode_listener_test kept; ta14 app_report_draft_in_delivery_test + app_report_send_operation_test kept; ta3 app_popup_submenu_hover_test + rtl_text_field_mixed_line_end_tap_test kept. Remaining 7 files outside ledgers are on the skip list with PRs #3442 #6368 #6969 #7085 still open. Nothing left for T1.

Run summary T1 18.12 06:21–06:30Z: QA queue empty (only NOT READY coordinator decision ta13-22-fix; all other -fix have READY -qa). upstream/dev 1ac6201a7: 2934 test files vs all ledgers + open-PR list → 0 unaudited (7 outside ledgers are on the skip list, PRs #3442 #6368 #6969 #7085 still open). Nothing left for T1.

Run summary T1 18.12 09:21–09:35Z: QA queue empty (only NOT READY coordinator decision ta13-22-fix; ta13-2/ta6-4/ta6-5 -qa NOT READY = coordinator decisions, no fix request). upstream/dev unchanged 1ac6201a7: 2934 test files vs all ledgers + open-PR list → 0 unaudited (7 outside ledgers are on the skip list; each still has an open PR: #3442 #6554 #6368 #6385 #7085 #6969). Nothing left for T1.

Run summary T1 18.12 12:21–13:08Z: QA queue empty (ta13-22-fix NOT READY = coordinator decision). T1 areas ta2/ta4/ta5: 0 unaudited. Skip list is STALE: checked all 70 open upstream PR heads — 35 PRs on notes/testaudit-openprs.txt are closed, and open PR #7669 (not on the list) edits book_common/utils/link_anchor_markers_test, printing/commentary_print_markers_test, text_book/.../selected_text_copy_test, simple_text_viewer_menu_entries_test (also #7762), widgets/smart_text/anchor_marker_display_contract_test. Freed files audited this run: ta14 personal_notes_draft_navigation_test kept; ta3 smart_text inline_markup_parity/raised_markers/smart_text_link_anchor_style kept; ta1 batch ta1-15 (text_book/view/widgets, 8 dup removals + 1 merge; prbody/ta1-15-fix READY, already QA READY); ta8 batch ta8-2 (navigation/custom_title_bar_test, 1 dup removal + 1 merge; prbody/ta8-2-fix READY, needs QA by T2/T3); ta7 link_anchor_markers_test + commentary_print_markers_test read fully but skipped (open PR #7669) — dup candidates recorded in claim/ta7. upstream/dev a30fecf4d: 2935 test files, 7 outside ledgers, all on skip list with PRs still open (#3442 #6554 #6368 #6385 #7085 #6969). Nothing left for T1.

## RUN T1 18.12 15:21Z (one PR per group)
ported → ta2-g: ta2-4 (f35e53dec → 221eb7e38), ta2-5 (bf314449b 5b7c7f7eb → f48851b2c 533be0273), ta2-6 (b38087394 0ef7d5016 → ef1139b23 b3b62b2a9) on test/audit-ta2 (base upstream/dev 1f3cddd86). plugins/utils+models+storage 548/0/0 base and branch.
Group verified: test/audit-ta2 b3b62b2a9, coverage 0 lines lost, analyze/format clean, no open upstream PR (55 checked) touches its files → prbody/ta2-g-fix READY (needs group QA: qa-ta2-g).

T2 18.12 18:52Z: CLAIM — T2 audits the freed file test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart (no open PR touches it; cloud-notes notes/testaudit-openprs-fresh.txt). Read-only unless a change is clearly needed. Others: skip.
test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart | kept | T2 18.12 full read (40 + 1 multi-expect), freed file (read-only, dev 12f37c22c): highlight capabilities per surface (combined/pageShape/fixedPage/pdf/none), fixed-page selection anchoring (single/multi-line/protected limit), page-shape layout get/set/reject, scrollToSection (bridge layer; service layer in plugins/services/plugin_reader_actions_test:77), setActiveCommentators, bookmarks workspace scoping, gematria/dictionary params, history workspace filter + index remap. ':302 … מעוגנת בשורת הספר' has renderedRange isNotNull, but its exact renderedSelectedText check catches a shifted range (mutation renderedStartUtf16: start - 1 in plugin_bridge_adapter.dart getSelection → fails ' ב' vs 'ב') → not weak. 40/0 on dev.

## RUN T1 25.12 (ledger restored from archive/deleted-branches-2026-12-23; 8 new dev files, upstream/dev 8e3de824c)
CLAIM T1 25.12: test/plugins/design_guide/design_guide_support.dart test/plugins/models/plugin_book_filter_test.dart test/plugins/models/plugin_store_trust_test.dart test/plugins/plugin_docs_book_filters_test.dart test/plugins/utils/plugin_filter_book_resolver_test.dart test/plugins/view/plugin_blocked_website_test.dart test/plugins/view/plugin_install_screen_fixed_size_test.dart test/plugins/view/plugin_trust_dot_test.dart — auditing now
test/plugins/design_guide/design_guide_support.dart | kept | helper used by design_gallery_contract_test, design_guide_snippets_test, design_guide_tokens_test (protected).
test/plugins/models/plugin_book_filter_test.dart | kept | T1 25.12 full read (12 + 3 groups): parse (empty/normalize+round trip/malformed table/unsupported field), allows (category prefix vs name prefix, uid id vs uid, AND, lazy resolution count), search scope (all inside, facet dimensions, catalog id, type/source unknown). Distinct branches; sibling plugin_filter_book_resolver_test tests the resolver, not the filter.
test/plugins/models/plugin_store_trust_test.dart | kept | T1 25.12 full read (5 + 2 groups): mark verified/aiUnverified/none, PluginArtifact.fromJson valid + malformed table.
test/plugins/plugin_docs_book_filters_test.dart | kept | T1 25.12 (1): scans docs/plugin-sdk examples (repo-scan meta test, protected).
test/plugins/utils/plugin_filter_book_resolver_test.dart | kept | T1 25.12 full read (8): catalog category for linked book (+ personal same id), title-only unique/ambiguous/pdf, moved shelf after refresh, foreign id, official rename map, text+pdf shared id (+payload), folder named like an id, payload without book. ':88 uid isNot(anyOf(...))' is backed by the exact categoryPath isNull on the same input → not weak.
test/plugins/view/plugin_blocked_website_test.dart | kept | T1 25.12 full read (7 incl. loops): interceptPluginRequest 204+notify main frame / 403 silent for false/null / allowed passes; pluginNavigationPolicy CANCEL notify only main frame / ALLOW.
test/plugins/view/plugin_install_screen_fixed_size_test.dart | kept | T1 25.12 full read (4, issue #7943 in header): fixed button/surface rects for 0/1/5/8 permissions (install+update), long description scrolls, low window fits.
test/plugins/view/plugin_trust_dot_test.dart | kept | T1 25.12 full read (3): verified color (not tertiary) + tooltip + semantics, ai error color + labels, none → no dot.

## RUN T3 25.12 16:40Z (helping T1 list; upstream/dev 426c57099 — moved from 8e3de824c, PR #8180)
CLAIM T3 25.12: test/plugins/models/plugin_permission_groups_test.dart (new) test/plugins/models/plugin_permission_labels_test.dart (changed) test/plugins/view/plugin_install_screen_test.dart (changed) — auditing now
test/plugins/models/plugin_permission_groups_test.dart | kept | T3 25.12 full read (8): each valid permission in exactly one group (enforcement), order independent of manifest order (#8178), components+background first / unknown sorted last, parent: manifest-only permissions depend on startup contributions, runtime ones have none, legacy run_on_startup has none, unrequested parent does not lock, chain returns the first to approve. Distinct branches of pluginPermissionParent / missingPluginPermissionParent.
test/plugins/models/plugin_permission_labels_test.dart | kept | T3 25.12: dev changes = label wording (תפריט ההקשר) + its ordering test removed (now in plugin_permission_groups_test); file otherwise audited in ta2-13.
test/plugins/view/plugin_install_screen_test.dart | batch ta2b-1 | T3 25.12: new #8178 tests read (group headers order, dependent permission locked until parent approved) — kept; :502 "off-by-default first" merged into :531 (no such rule in lib today; order is by group); mutation background after general in the enum: old :531 passes, merged fails. Commit fcd738fec on NEW group branch test/audit-ta2b (ta2 merged #7805).

## RUN T3 25.12 summary
NEW group test/audit-ta2b @ fcd738fec (1 merge). Verified: test/plugins/view+models base 920/0/4 → branch 919/0/4; coverage 14108=14108; analyze/format clean. prbody/ta2b-g-fix e6bda3187 READY — needs QA qa-ta2b-g (not T3). Every test/plugins (non-services) .dart on dev 426c57099 is in this ledger. (Run start was 16:23Z, not 16:40Z as in the claim line.)

## QA T2 25.12 17:10Z
qa-ta2b-g READY → prbody/ta2b-g-qa 5c564df55 (merge :502→:531 verified; mutation background-after-general reproduced; counts 920/0/4 → 919/0/4 reproduce; coverage 0 lost; #8180 merged, no open PR touches the file).

## RUN T2 25.12 17:18Z (helping ta2; T3 last pushed 16:42Z)
CLAIM T2 25.12 17:18Z: test/plugins/storage/plugin_system_database_groups_test.dart (skipped only because of notes/testaudit-openprs.txt #6368 #6385 — both closed; no open PR touches it)
test/plugins/storage/plugin_system_database_groups_test.dart | kept | T2 25.12 full read (32): migration idempotent, trimmed/dedup round trip, anchors on create/move (+hidden/disabled), edit appends only additions, one group per plugin, repeated drop no reorder, timestamps/KV untouched by update, upgrade/visibility/reset keep membership, delete releases members, upgrade prepared before grouping, install/upgrade userOrder, uninstall keeps empty group, name validation atomic, stale snapshot/deleted group, rollback on member failure, serialized rapid moves, worker reads + external commits, two blocs share state, locked write/reorder keep UI responsive (perf guards), enqueue order, storage-move lock, restore scope/merge/failed restores, legacy migration, tool section independence/moves/no mixing/restore/order. Bloc-level groups tests (plugin_system_bloc_groups_test) are another layer.
CLAIM T2 25.12 19:00Z: test/plugins/view/plugin_correction_no_jump_test.dart (changed on dev b0529b764 16:09Z) — auditing now
test/plugins/view/plugin_correction_no_jump_test.dart | kept | T2 25.12 19:05Z: dev b0529b764 added 3 cases, read fully vs the file and the other plugin_correction_* tests: 'שורת $tag נשארת במקומה ובסגנונה בעריכה' (p/h1–h6 × 3 fonts × windows/android: baseline origin <0.5px + color/size/weight/fontVariations equal — only test of heading style in the editor; wrap tests :158/:193 check height only), 'כותרת ארוכה נשברת לשורות…' (editor height + headingSpacing = reader height; :158 has no heading spacing), 'כותרת שתוקנה נשארת במקומה' (after the first correction the height lock is released (:448) so only the editor spacing keeps it). Lib: plugin_correction_paragraph.dart:562 AppFonts.headingSpacing. No parallel; all kept.

## RUN T3 25.12 23:10Z (helping T1 list) — upstream/dev f4f843656. Files already in this ledger whose tests changed on dev after their audit (git diff 12f37c22c..dev) and that have no ledger line since 20.12 — re-reading the new cases.
CLAIM T3 25.12 23:10Z: test/plugins/bloc/plugin_updates_cubit_test.dart test/plugins/view/plugin_tab_page_entrypoint_test.dart test/plugins/models/plugin_search_field_action_test.dart test/plugins/view/plugin_search_field_actions_test.dart test/plugins/utils/reader_plugin_toolbar_actions_test.dart test/plugins/models/plugin_search_dialog_item_test.dart test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart — auditing now
test/plugins/bloc/plugin_updates_cubit_test.dart | kept | T3 25.12 read of the new 'אמון החנות' group (17): cubit→trust-store scenarios (valid token, booleans without token, foreign zip, saved mark on network failure, absent loses mark, stale cached token, sidecar install without check, legacy install, version-bound, development plugin, target token, replaced version answer, late load, new plugin skips TTL, same-version replacement, retry wait). Overlap with plugin_trust_store_test is layer-wise (store logic vs cubit wiring/state) — no same-layer duplicate.
test/plugins/view/plugin_tab_page_entrypoint_test.dart | kept | T3 25.12 new (4, #6965): blocked-site notice once in the tab's window, WPE nameless iframe no notice, real load failure after block shows error, sub-frame 403 no notice.
test/plugins/models/plugin_search_field_action_test.dart | kept | T3 25.12 new 'מסנני ספר' group (4): no filter, blocked-field table, never-shown button rejected, no mix with providerBooksFilter.
test/plugins/view/plugin_search_field_actions_test.dart | kept | T3 25.12 new (2): filter checked against the field's place (table), session button budget after category change.
test/plugins/utils/reader_plugin_toolbar_actions_test.dart | kept | T3 25.12 new (2): open toolbar updates on new catalog, split view per-pane uid/category; rest are API renames.
test/plugins/models/plugin_search_dialog_item_test.dart | kept | T3 25.12 new (1): bookCategories vs search scope + mode, bookTypes/bookSources rejected.
test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart | kept | T3 25.12 new (1): last-position bookmark hidden from list/remove API; rest is formatting.
Result: no commits for ta2 (all kept).

CLAIM T3 25.12 23:18Z: cases added on dev 14–18.12 after the file's ledger line: test/plugins/storage/plugin_system_database_install_test.dart test/plugins/models/plugin_install_decision_test.dart test/plugins/declarative/declarative_program_compiler_test.dart test/plugins/storage/plugin_system_database_migration_test.dart — auditing now
T3 25.12 23:19Z — 14–18.12 cases read on current dev: plugin_system_database_install_test (prompted grant only for current install, new-tab owner rollback on write failure, #6988 group), plugin_install_decision_test #6988 (3), declarative_program_compiler_test and plugin_system_database_migration_test (earlier audit refactors, merged) — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T1 26.12 01:52Z (upstream/dev f742cba60)
CLAIM T1 26.12 01:52Z: full re-read (T3 23:30Z correction: scan-level) of test/plugins/storage/plugin_system_database_install_test.dart test/plugins/models/plugin_install_decision_test.dart test/plugins/declarative/declarative_program_compiler_test.dart test/plugins/storage/plugin_system_database_migration_test.dart — auditing now
test/plugins/storage/plugin_system_database_install_test.dart | kept | batch ta2-16 (full re-read T1 26.12)
test/plugins/models/plugin_install_decision_test.dart | kept | batch ta2-16 (full re-read T1 26.12)
test/plugins/declarative/declarative_program_compiler_test.dart | kept | batch ta2-16 (full re-read T1 26.12)
test/plugins/storage/plugin_system_database_migration_test.dart | batch ta2-16 (full re-read T1 26.12; 1 dup removed 8b3ed9632 → test/audit-ta2c)
T1 26.12: group test/audit-ta2c @ 8b3ed9632; test/plugins/storage 136/0/0 → 135/0/0, coverage 2542 = 2542; prbody/ta2c-g-fix READY d03229887 — needs QA qa-ta2c-g (not T1). All T3 scan-level files of ta2 now read in full.

CLAIM T2 26.12 04:52Z (helping; T2 areas done except PR-blocked files): full read of the cases T3 added as "T3 25.12 new" (large file, diff read may be cut short per the 23:30Z correction): test/plugins/view/plugin_tab_page_entrypoint_test.dart — auditing now
test/plugins/view/plugin_tab_page_entrypoint_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c (#6965 group on current dev: real load failure after a 204 block shows the error; blocked sub-frame fetch → 403, no notice, WebView stays) — exact status codes and screens.
CLAIM T2 26.12 05:02Z (helping): full read of the cases T3 added as "T3 25.12 new" (150+ added lines, diff read): test/plugins/utils/reader_plugin_toolbar_actions_test.dart — auditing now
test/plugins/utils/reader_plugin_toolbar_actions_test.dart | kept | T2 26.12 full read of every case (11): catalog update re-filters an open toolbar (exact counts 1→2→1), click payload ×2 placements (#6263, exact ids/index/ref), type/source literals vs identity parity, split panes ×7 orders and bookUids/bookCategories per pane (exact (primary, overflow) counts).
CLAIM T2 26.12 05:06Z (helping): full read of the cases T3 added as "T3 25.12 new" (80-150 added lines, diff read): test/plugins/view/plugin_search_field_actions_test.dart — auditing now
test/plugins/view/plugin_search_field_actions_test.dart | kept | T2 26.12 full read of the 2 cases added since 12f37c22c (bookCategories checked against each field place ×5; session button kept in the budget after a category change, removed when the session ends).
CLAIM T3 26.12 05:23Z (helping): test/plugins/models/plugin_search_dialog_item_test.dart test/plugins/models/plugin_search_field_action_test.dart (full read of the 'T3 25.12 new' cases — diff read) — auditing now
T3 26.12 05:32Z — full read on dev f742cba60 (every test body of the new cases; siblings plugin_book_filter_test / validator tests compared):
test/plugins/models/plugin_search_field_action_test.dart | kept | T3 26.12 full read of 'מסנני ספר' (4): never-shown button (:280 condition off → only it fails), providerBooksFilter rejects book filters (supported → all fields: only it fails), blocked-field table, no filter.
test/plugins/models/plugin_search_dialog_item_test.dart | batch ta2-17 (FIX-WEAK x1 457b81555: name promised bookUids, input had only bookCategories; mutation plugin_search_dialog_item.dart:223 supported → categories only: old passes, new fails) | rest kept
T3 26.12: NEW group test/audit-ta2d @ 457b81555 (ta2 merged #7805, ta2b/ta2c READY+QA, untouched); test/plugins/models base 244/0/0 = branch 244/0/0; coverage 1752 = 1752; prbody/ta2d-g-fix 721a224e0 READY — needs QA qa-ta2d-g (not T3).

## RUN T3 27.12 11:02Z (helping; ta11–ta14 done) — upstream/dev e34af2750 (#8213 merged). CLAIM T3 27.12 11:02Z: re-read of ta2 files changed by #8213: test/plugins/bridge/plugin_bridge_adapter_test.dart test/plugins/bridge/plugin_search_api_test.dart test/plugins/bridge/plugin_search_line_regex_engine_test.dart test/plugins/bridge/plugin_semantic_api_test.dart test/plugins/bridge/plugin_semantic_bridge_test.dart test/plugins/view/plugin_correction_highlight_test.dart. Changes → NEW group test/audit-ta2e.
T3 27.12 11:10Z — re-read on dev e34af2750 (#8213), all kept, no commits:
test/plugins/bridge/plugin_search_line_regex_engine_test.dart | kept | T3 27.12 full read (NEW, 4: chunks ≤50 then total/bookCounts, next page offset, >100,000 → truncated, cancel mid-scan)
test/plugins/bridge/plugin_bridge_adapter_test.dart test/plugins/bridge/plugin_search_api_test.dart test/plugins/bridge/plugin_semantic_api_test.dart test/plugins/bridge/plugin_semantic_bridge_test.dart test/plugins/view/plugin_correction_highlight_test.dart | kept | T3 27.12 diff re-read (engine types moved to app models; imports only)

## RUN T1 27.12 18:21Z — upstream/dev 2eb9b4caa → a865de22b (archived engine repositories removed)
test/plugins/bridge/plugin_semantic_bridge_test.dart | kept | T1 27.12 diff re-read on dev a865de22b (2 passage-graph cases removed upstream with the passage download; no new case)

## RUN T1 28.12 15:21Z — upstream/dev 68c5cad04 → 6e2933a3e (5acf9a271 library/find-ref/search as side panels, b0845628c, 6e2933a3e)
test/plugins/models/plugin_permission_labels_test.dart | kept | T1 28.12 diff re-read (expected label text 'בספרייה' instead of 'במסך הספרייה' — exact list assert unchanged)
(test/plugins/services/plugin_settings_access_policy_test.dart is ta12.)

## RUN T1 29.12 09:21Z — upstream/dev 6e2933a3e.. → 1305517a6 (#8364 hidden books in plugins)
CLAIM T1 29.12 09:45Z (dev 1305517a6): test/plugins/bridge/plugin_bridge_adapter_test.dart test/plugins/bridge/plugin_bridge_links_api_test.dart test/plugins/view/plugin_reference_resolver_wiring_test.dart (changed, #8364) — auditing now. Any change → NEW group test/audit-ta2e.

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
test/plugins/bridge/plugin_bridge_adapter_test.dart | kept | T3 31.12 #8364 diff read (hidden-books group + identity case); now also touched by open PRs #8337 #8072 #3036
test/plugins/bridge/plugin_bridge_links_api_test.dart | kept | T3 31.12 #8364 diff read (hidden commentator group, 2 cases)
CLAIM T3 31.12 07:55Z: changed on dev cfbd210aa → aa70ad07f, not touched by an open PR: test/plugins/bloc/plugin_system_bloc_new_tab_page_test.dart test/plugins/bloc/plugin_system_bloc_uninstall_race_test.dart test/plugins/bridge/plugin_bridge_reader_tabs_api_test.dart test/plugins/bridge/plugin_bridge_ui_message_tap_test.dart test/plugins/bridge/plugin_reply_size_log_test.dart test/plugins/bridge/plugin_section_unloaded_line_test.dart test/plugins/repository/plugin_registry_repository_test.dart test/plugins/view/unused_plugins_dialog_test.dart — auditing now. Any change → NEW group test/audit-ta2f.
test/plugins/bloc/plugin_system_bloc_new_tab_page_test.dart | kept | T3 31.12 diff read on dev aa70ad07f (+1 blocTest: removal and pin in another window reload this window's list)
test/plugins/bloc/plugin_system_bloc_uninstall_race_test.dart | kept | T3 31.12 read fully (new; the writer×stage matrix asserts through survivedWhole(), which itself expects all-or-nothing; interrupted-removal group distinct)
test/plugins/bridge/plugin_bridge_reader_tabs_api_test.dart | kept | T3 31.12 diff read (navigation.goTo tool: short/full id + isTrue, whole catalogue, invalid ids — overlapping short-name case kept for the full-id and return-value assertions)
test/plugins/bridge/plugin_bridge_ui_message_tap_test.dart | kept | T3 31.12 diff read (+1: message shown ≠ use, tap = use)
test/plugins/bridge/plugin_reply_size_log_test.dart | kept | T3 31.12 read fully (new, #8537; 'תשובה רגילה אינה נרשמת' 1000 chars also guards the threshold size, not a dup of the encoding test's small values)
test/plugins/bridge/plugin_section_unloaded_line_test.dart | kept | T3 31.12 read fully (new, issue #8390)
test/plugins/repository/plugin_registry_repository_test.dart | kept | T3 31.12 diff = fake updatePluginEnabled
test/plugins/view/unused_plugins_dialog_test.dart | kept | T3 31.12 read fully (new, 9 cases incl. a11y guideline)
T3 31.12: no commits (all kept).
T3 31.12 check of test/audit-ta2e @ aa1d0c445 (T1 29.12, plugin_reference_resolver_wiring_test): mutation plugin_webview_host.dart:322 without `respectHidden: true,` → old assertion and test/plugins/view + test/plugins/bridge pass (the one bridge failure 'כשל באמצע הכתיבה אינו פוגע בקובץ הקיים' fails on clean dev too when run as root), new assertion fails. test/plugins/view base 1305517a6 722/0/4 = branch 722/0/4; analyze/format clean; merge-tree clean with aa70ad07f. No prbody/ta2e-g-fix yet.

## T2 31.12 (helping) — upstream/dev aa70ad07f: test files on dev in no ledger
test/plugins/bridge/plugin_bridge_notes_ownership_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/plugins/bridge/plugin_highlight_book_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.

## RUN T1 31.12 — upstream/dev aa70ad07f
test/plugins/view/plugin_reference_resolver_wiring_test.dart | changed | batch ta2-? → test/audit-ta2e aa1d0c445 (T1 29.12): strengthened 'מופע התוסף הקדמי ומופע הרקע משתמש ב-resolver המשותף' (respectHidden: true wiring; mutation plugin_webview_host.dart:322 → old passes, new fails). Other 2 cases read: kept.
T1 31.12: test/plugins/view on aa70ad07f without/with the change 731/0/4 = 731/0/4; coverage 13986 → 13994, 0 lost; analyze/format clean; 54 open PRs do not touch the file. prbody/ta2e-g-fix READY 29a3a2b86 — needs QA qa-ta2e-g (not T1).

## RUN T1 31.12 21:21Z — upstream/dev 7c7efc06c → b4d907044 (#8619 #8596 #8586 #8607 #8625 #8592 #8602)
test/plugins/view/plugin_host_shortcut_script_test.dart | kept | T1 31.12 diff read (+group issue #8555, 4 cases: single-key / Shift+key shortcuts typed in input/textarea/contenteditable fire nothing and are not prevented — every forwarded setting key, exact empty list; outside a field a bare key, F4 in a field and Ctrl+Tab still forwarded, exact call list. Distinct from #1336 (Ctrl+K edit keys stay) — bare-key-in-field path only here. isNotNull on out = node guard before out!)
T1 31.12: no commits (kept). Port: nothing (3a done; ta1/ta2/ta4/ta5 merged). QA: every READY -g-fix has a -g-qa (ta12e-g-qa by T2 19:05Z); ta4e NOT READY waits #6319; ta7 IN PROGRESS (T2). T1 31.12 run on dev b4d907044: green (182/0/0 for all 17 changed test files of this dev range).

## RUN T2 01.01 00:56Z (helping) — upstream/dev b4d907044 → ca66bd5a2
test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake repository now mixes in the shared test helper (#8650 writes moved to the worker isolate) (InlineBookmarkRemoval); bodies unchanged.

## RUN T1 01.01 — upstream/dev ca66bd5a2 → 1c6c0fe91
test/plugins/view/plugin_group_dialog_test.dart | skipped(open PR #8611) | T1 01.01 changed on dev (#8595) but open PR #8611 edits it.
T1 01.01: ta2 nothing else changed; ta5 (test/utils) unchanged ca66bd5a2 → 1c6c0fe91.
test/plugins/bloc/plugin_system_bloc_uninstall_notifications_test.dart | skipped(open PR #8072) | T3 01.01 (changed on dev by #8686)

## RUN T1 01.01 18:21Z — upstream/dev b4e720777 → 8bd2d6a12 (#8611 #8598 #8578 #8673 #8678)
CLAIM T1 01.01 18:36Z (dev 8bd2d6a12): test/plugins/view/plugin_group_dialog_test.dart, test/plugins/view/unused_plugins_dialog_test.dart (plugin_bridge_reader_tools_api_test: open PRs #8271 #8337 — skipped) — auditing now.
test/plugins/view/plugin_group_dialog_test.dart | kept | T1 01.01 diff read (#8611): tooltip text 'מוסתר מהממשק' only.
test/plugins/view/unused_plugins_dialog_test.dart | kept | T1 01.01 diff read (#8611): wording now by count only; the table keeps three verified sets with one expected title on purpose (proves verification no longer matters) — not a dup.
test/plugins/bridge/plugin_bridge_reader_tools_api_test.dart | skipped(open PR #8271 #8337) | T1 01.01 (changed on dev by #8611)
T1 01.01: ta2 done for dev 8bd2d6a12; no commits (unused_plugins_notifier_test is plugins/services → ta12).
