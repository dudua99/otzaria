# claim ta11 (S1) — test/core/
start: 2026-12-14 20:14 UTC
setup: Flutter 3.50.1 (+ apt libgtk-3-dev needed for the super_native_extensions Rust build), upstream/dev
note: ta5 ledger lists no test/core files.

## LEDGER
test/core/external_uri_router_test.dart | batch ta11-1 (הסרת כפילות 6; prbody/ta11-1-fix, branch test/audit-core-ta11-1)
test/core/orphaned_backup_startup_test.dart | kept | source-scan meta test (protected)
test/core/windowing/multiview/window_event_log_test.dart | kept
test/core/windowing/app_window_id_test.dart | kept
test/core/windowing/external_tab_drag_test.dart | kept
test/core/messages/library_messages_test.dart | kept
test/core/window_listener_native_visibility_test.dart | kept | each test distinct scenario
test/core/windowing/mobile_fullscreen_action_test.dart | kept | each test distinct condition

## NOTES
- Skimmed (not yet ledgered): app_paths_test, window_listener_secondary_close_test, settings_snapshot_test — scenarios distinct, no dup found at name level. Suite quality is high; yield low.
- Same-named tests in external_uri_router_test (case-insensitivity) are per-action groups — not duplicates.
- Remaining: all other test/core files.

## run 15.12 07:31 UTC (S1, sonnet) — depth-rule audit, bodies read
test/core/portable_paths_test.dart | kept | all bodies read; distinct (#6081/#2479)
test/core/portable_plugin_paths_test.dart | kept | all bodies read; vs portable_plugin_drive_letter_6735 distinct scenarios
test/core/portable_plugin_drive_letter_6735_test.dart | kept
test/core/download_network_policy_test.dart | kept | read; vs download_network_redirect / download_service_policy distinct
test/core/download_network_redirect_test.dart | kept
test/core/download_service_policy_test.dart | kept
test/core/download_http_client_test.dart | kept
test/core/external_activation_channel_test.dart | kept
test/core/external_activation_queue_test.dart | kept
test/core/external_uri_router_mirror_test.dart | kept | vs external_uri_router_test: mirror action only here
test/core/http_client_registry_test.dart | kept
test/core/internet_connectivity_test.dart | kept
test/core/update_source_reachability_test.dart | kept
test/core/update_check_frequency_test.dart | kept
test/core/connectivity_status_service_test.dart | kept | read (cosmetic dead local in one test; not worth a commit)
test/core/ui_snack_tap_test.dart | kept
test/core/ui_snack_ownership_test.dart | kept
test/core/ui_snack_action_window_test.dart | kept
test/core/window_listener_close_test.dart | open candidate | test 3 'callback שנכשל אינו מונע מהאחרים' == pre_close_registry_test.dart:86 (pending batch)
test/core/window_listener_hide_on_exit_test.dart | kept | source-scan meta (protected)
test/core/window_listener_restore_from_minimize_test.dart | kept
test/core/window_listener_focus_keyboard_test.dart | kept
test/core/focus_repository_library_home_test.dart | kept
test/core/focus_repository_per_window_test.dart | kept
test/core/focus_restore_test.dart | kept
test/core/windowing/pdf_tab_transfer_test.dart | batch ta11-2 (הסרת כפילות 1 + חיזוק 1; prbody/ta11-2-fix, test/audit-core-windowing-ta11-2)
test/core/windowing/payload_roundtrip_test.dart | batch ta11-2 (חיזוק 4)
test/core/windowing/mac_edit_menu_test.dart | batch ta11-2 (הסרת כפילות 2)
test/core/windowing/mac_edit_menu_shortcuts_test.dart | kept | parallel of removed test
test/core/windowing/mac_edit_menu_english_labels_test.dart | kept | parallel of removed test
test/core/windowing/multiview/in_process_tab_drop_test.dart | batch ta11-3 (הסרת כפילות 3; prbody/ta11-3-fix, test/audit-core-multiview-ta11-3)
test/core/info/app_info_cli_test.dart | batch ta11-5 (הסרת כפילות 2; prbody/ta11-5-fix, test/audit-core-info-ta11-5)
test/core/info/app_info_report_test.dart | kept | parallel of removed tests
test/core/diagnostics/process_tree_sampler_test.dart | batch ta11-6 (איחוד 2; prbody/ta11-6-fix, test/audit-core-diagnostics-ta11-6)
test/core/diagnostics/process_tree_coverage_test.dart | batch ta11-6 (הסרת כפילות 2)
test/core/sentry_event_filter_test.dart | kept
test/core/sentry_startup_order_test.dart | kept | source-scan meta (protected)
test/core/main_error_logging_test.dart | kept
test/core/otzaria_capabilities_test.dart | kept
test/core/cli_command_test.dart | kept | enforcement vs windows/runner/main.cpp (protected)
test/core/test_profile_isolation_test.dart | kept | #1790
test/core/installer_offline_mode_test.dart | kept | #6996
test/core/single_instance_lock_test.dart | kept
test/core/netfree_ca_assets_test.dart | kept | asset enforcement
test/core/netfree_certificates_load_test.dart | kept
test/core/job_object_status_test.dart | kept
test/core/personal_data_missing_warning_test.dart | kept | #2610
test/core/data_root_writability_warning_test.dart | kept
test/core/sequential_dialog_queue_test.dart | kept
test/core/auto_backup_startup_order_test.dart | kept | source-scan meta (protected)
test/core/plugin_safe_mode_startup_order_test.dart | kept | source-scan meta (protected)
test/core/webview_prewarm_startup_order_test.dart | kept | source-scan meta (protected)
test/core/splash_screen_test.dart | kept
test/core/app_runtime_reset_test.dart | kept
test/core/attached_libraries_uri_test.dart | kept
test/core/windowing/window_title_sync_test.dart | kept
test/core/windowing/dock_progress_test.dart | kept
test/core/windowing/new_window_placement_test.dart | kept | opener tests exercise wiring, not the same function
test/core/windowing/runner_window_channel_test.dart | kept
test/core/windowing/window_caption_hit_test_test.dart | kept | dismissible vs non-dismissible variants differ
test/core/window_persistence_test.dart | batch ta11-7 (חיזוק 1; prbody/ta11-7-fix, test/audit-core-ta11-7)
test/core/window_persistence_metadata_test.dart | kept | compared with window_persistence_test (different subject)
test/core/info/os_version_test.dart | batch ta11-8 (הסרת כפילות 1; prbody/ta11-8-fix, test/audit-core-info-ta11-8)
test/core/info/app_install_timeline_test.dart | kept | 50 vs 63 each have a unique assertion
test/core/user_state/user_state_startup_test.dart | kept
test/core/user_state/workspace_mutation_restore_state_test.dart | kept
test/core/user_state/user_state_list_store_test.dart | kept | big-list tests distinct (store vs repo layer)
test/core/user_state/window_session_and_reports_store_test.dart | kept | PendingReportStore tests distinct
test/core/diagnostics/frame_stats_overlay_test.dart | kept | formatFrameStats family distinct
test/core/windowing/multiview/multi_view_host_test.dart | kept | registry.open cap guard not covered by opener test (mutation reasoning)
test/core/windowing/dock_progress_test.dart | kept

## scan-level only (NOT audited per depth rule — re-read bodies next run)
Names read for all tests + pairwise body-similarity scan (difflib >= 0.8 inside files, >= 0.7 across files, all 1445 core tests; every pair above threshold was examined, results above) for:
test/core/app_paths_test.dart (partially read: install-mode + index groups), test/core/connectivity_status_service_test.dart (1/3 bodies),
test/core/error_log_file_test.dart (first half bodies), test/core/last_request_recorder_test.dart, test/core/pre_close_registry_test.dart, test/core/startup_timeline_test.dart,
test/core/sqlite_memory_release_test.dart, test/core/foreground_work_test.dart, test/core/startup_watchdog_test.dart (source-scan meta, protected),
test/core/window_listener_secondary_close_test.dart, test/core/window_listener_native_visibility_test.dart, test/core/portable_host_shortcut_test.dart,
test/core/attached_library_portable_drive_test.dart, test/core/external_uri_router_test.dart (batch ta11-1 earlier),
test/core/windowing/{app_window_controller,app_window_keys,app_window_scope,app_window_title_bar_controls,app_virtual_window_frame,snap_layouts,tab_drag_preview,tab_thumbnail_cache,tab_transfer_restore_state,window_local_ui_state,window_fullscreen_cubit,mobile_fullscreen_action(kept),dialog_owner,single_window_regression,drag_to_resize_area_rtl,quit_application_call_sites,cross_window_tab_drag,mac_menu_bar}_test.dart,
test/core/windowing/multiview/{closed_windows_restart,view_window_close_restart,view_window_quit_restart,view_window_deferred_destroy,view_window_scope,view_window_opener,in_process_tab_drop_order,in_process_tab_drop_close,host_window_app_window_controller,gtk_view_window_native,view_window_native,cocoa_view_window_native,linux_webview_host,multiview_flag,view_focus_sync,flutter_internal_imports}_test.dart,
test/core/info/{app_info_dialog,app_info_library_free_space,error_log_reader,info_topic,personal_folders_info,settings_snapshot,system_account_info}_test.dart,
test/core/diagnostics/{developer_diagnostics,memory_info,memory_trend,smart_text_render_stats,ticker_census,native_incident_context}_test.dart,
test/core/user_state/{user_state_corruption_recovery,window_session_metadata_read,window_session_store_write_queue}_test.dart,
test/core/share/*, test/core/input/*, test/core/windowing/{app_window_id,external_tab_drag(kept earlier)}
## notes for next run
- Open lead (not done): in_process? cross_window_tab_drag_test.dart:504 'שחרור OLE מעל חלון המקור מבוטל' == :445 (isSelf precedes moveLoop in lib) — left alone (name promises OLE).
- view_window_opener_test.dart:617 and :659 share the same first-frame-timeout setup with different assertions: merge candidate (REFACTOR), not done.
- app_install_timeline_test 50/63 could merge (add installedAt assertion to 63).
- test/core/share/, test/core/input/, test/core/messages: not opened this run except kept ones.

## run 15.12 (S1) — late additions (bodies read)
test/core/info/personal_folders_info_test.dart | kept | scanFolder vs collect layers distinct
test/core/info/system_account_info_test.dart | kept
test/core/share/shared_selection_test.dart | kept
test/core/share/shared_selection_guard_test.dart | kept | text-count vs segmentCount distinct
test/core/windowing/mobile_fullscreen_action_test.dart | kept
test/core/windowing/multiview/closed_windows_restart_test.dart | kept | partially read (first 9 bodies)
test/core/windowing/multiview/view_window_scope_test.dart | kept | partially read (last 3 bodies); the rest names + similarity only
test/core/windowing/tab_thumbnail_cache_test.dart | kept | partially read (first 5 bodies)
(the 'scan-level only' list above still applies to everything else)
SUMMARY 15.12 run (S1): batches ta11-2..ta11-8 pushed (ta11-1 was the earlier run): 12 duplicate tests removed (3+3+1+2+2+1) and 6 weak tests strengthened (+2 tests enriched by merge); each has prbody/ta11-<b>-fix = READY. Coverage lcov diff = 0 lost lines in every batch; base/branch counts differ only by the removed tests.
add: last_request_recorder_test, startup_timeline_test, foreground_work_test bodies read -> kept.

test/core/last_request_recorder_test.dart | kept
test/core/startup_timeline_test.dart | kept
test/core/foreground_work_test.dart | kept
test/core/sqlite_memory_release_test.dart | kept | read (observer tests distinct, fake-clock strong)
