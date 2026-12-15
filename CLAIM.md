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
