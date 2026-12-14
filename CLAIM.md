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
