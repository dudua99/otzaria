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
test/core/windowing/multiview/in_process_tab_drop_test.dart | open candidate | dups 862b/892/1003 (see notes) — pending mutation
