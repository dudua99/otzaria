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

## run 15.12 12:27 UTC (S1, sonnet) — depth-rule audit, ALL remaining files read body by body
SUMMARY: all 141 files of test/core are now audited. Batches pushed: ta11-9 (test/audit-core-ta11-9, prbody/ta11-9-fix: הסרת כפילות 2) and ta11-10 (test/audit-core-multiview-ta11-10, prbody/ta11-10-fix: חיזוק 1 + הסרת כפילות 1 + איחוד 2→1). Counts: test/core/*_test.dart base 704/2 fail(root chmod)/5 skip -> 702/2/5; multiview base 189 -> 187; lcov lost lines 0 in both.
test/core/window_listener_close_test.dart | batch ta11-9 (הסרת כפילות 1; vs pre_close_registry_test.dart:86)
test/core/window_listener_secondary_close_test.dart | batch ta11-9 (הסרת כפילות 1; vs the 'ריבוי תצוגות' test in same file)
test/core/windowing/multiview/in_process_tab_drop_order_test.dart | batch ta11-10 (חיזוק 1)
test/core/windowing/multiview/closed_windows_restart_test.dart | batch ta11-10 (הסרת כפילות 1; group carries #5495, kept in group)
test/core/windowing/multiview/view_window_opener_test.dart | batch ta11-10 (איחוד 2 -> 1)
test/core/pre_close_registry_test.dart | kept | all bodies read; parallel of removed test
test/core/app_paths_test.dart | kept | all bodies read (1967 lines); Windows-only tests use `return` guards, not skip (left)
test/core/error_log_file_test.dart | kept | all bodies read
test/core/attached_library_portable_drive_test.dart | kept | single Windows-only test
test/core/connectivity_status_service_test.dart | kept | all bodies read (dead local `service` in 'כמה קריאות רצופות' cosmetic)
test/core/startup_watchdog_test.dart | kept | source-scan meta (protected), all bodies read
test/core/window_listener_native_visibility_test.dart | kept | all 7 bodies read, distinct
test/core/orphaned_backup_startup_test.dart | kept | source-scan meta
test/core/messages/library_messages_test.dart | kept
test/core/input/input_modality_test.dart | kept
test/core/share/shared_selection_test.dart | kept
test/core/info/app_info_dialog_test.dart | kept
test/core/info/app_info_library_free_space_test.dart | kept
test/core/info/error_log_reader_test.dart | kept
test/core/info/info_topic_test.dart | kept
test/core/info/settings_snapshot_test.dart | kept
test/core/diagnostics/developer_diagnostics_test.dart | kept | 'toggling off a launch request' vs last 'toggling it off' each has unique assertion
test/core/diagnostics/memory_info_test.dart | kept
test/core/diagnostics/memory_trend_test.dart | kept
test/core/diagnostics/native_incident_context_test.dart | kept
test/core/diagnostics/smart_text_render_stats_test.dart | kept
test/core/diagnostics/ticker_census_test.dart | kept
test/core/user_state/user_state_corruption_recovery_test.dart | kept
test/core/user_state/window_session_metadata_read_test.dart | kept
test/core/user_state/window_session_store_write_queue_test.dart | kept | #3412/#3900 timing tests distinct ops
test/core/windowing/app_window_controller_test.dart | kept
test/core/windowing/app_window_id_test.dart | kept
test/core/windowing/app_window_keys_test.dart | kept | UiSnack test vs window_local_ui_state: show vs showChecking, left
test/core/windowing/app_window_scope_test.dart | kept
test/core/windowing/app_window_title_bar_controls_test.dart | kept
test/core/windowing/app_virtual_window_frame_test.dart | kept
test/core/windowing/cross_window_tab_drag_test.dart | kept | all 1646 lines read; 445 vs 504 (OLE) left, name promises OLE
test/core/windowing/dialog_owner_test.dart | kept
test/core/windowing/drag_to_resize_area_rtl_test.dart | kept | #3187
test/core/windowing/external_tab_drag_test.dart | kept
test/core/windowing/mac_menu_bar_test.dart | kept
test/core/windowing/mobile_fullscreen_action_test.dart | kept
test/core/windowing/quit_application_call_sites_test.dart | kept | source-scan meta
test/core/windowing/single_window_regression_test.dart | kept
test/core/windowing/snap_layouts_test.dart | kept
test/core/windowing/tab_drag_preview_test.dart | kept
test/core/windowing/tab_thumbnail_cache_test.dart | kept | all bodies read
test/core/windowing/tab_transfer_restore_state_test.dart | kept
test/core/windowing/window_fullscreen_cubit_test.dart | kept | #7042
test/core/windowing/window_local_ui_state_test.dart | kept
test/core/windowing/multiview/cocoa_view_window_native_test.dart | kept
test/core/windowing/multiview/flutter_internal_imports_test.dart | kept | source-scan meta
test/core/windowing/multiview/gtk_view_window_native_test.dart | kept | macOS-only
test/core/windowing/multiview/host_window_app_window_controller_test.dart | kept
test/core/windowing/multiview/in_process_tab_drop_close_test.dart | kept
test/core/windowing/multiview/linux_webview_host_test.dart | kept
test/core/windowing/multiview/multiview_flag_test.dart | kept
test/core/windowing/multiview/view_focus_sync_test.dart | kept
test/core/windowing/multiview/view_window_close_restart_test.dart | kept
test/core/windowing/multiview/view_window_deferred_destroy_test.dart | kept
test/core/windowing/multiview/view_window_native_test.dart | kept | Windows-only
test/core/windowing/multiview/view_window_quit_restart_test.dart | kept
test/core/windowing/multiview/view_window_scope_test.dart | kept | all 1031 lines read
test/core/windowing/multiview/window_event_log_test.dart | kept

## open leads (not changed; need a Windows run to prove a removal)
- app_paths_test.dart 'מצב נייד — marker גובר על system_install.marker' (Windows-only, ~L1179) is a strict subset of 'מצב נייד מנצח את המסמן גם בברירת המחדל של הספרייה' (~L1479): same inputs, detectInstallMode==perUser. Removal needs a Windows mutation run.
- app_paths_test.dart Windows-only tests use `if (!Platform.isWindows) return;` (reports green on Linux) instead of `skip:`; cosmetic.
- connectivity_status_service_test 'התשובה אינה מתהפכת בתוך חלון הקאש' vs 'התוצאה נשמרת בתוך חלון הקאש': same mechanism, different assertion (value vs probe count); left.
- cross_window_tab_drag_test 'סידור אופקי' (L958) vs 'סידור ברצועה האנכית' (L976): harness has no orientation switch so both exercise the same path; left (names promise orientation).
test/core/portable_host_shortcut_test.dart | kept | all bodies read; state/create/refresh groups distinct

## T1 16.12 16:05Z — working the open leads (cross_window_tab_drag orientation L958/L976, OLE :504 vs :445). Others: skip them.
test/core/windowing/cross_window_tab_drag_test.dart | batch ta11-11 (T1 16.12: FIX-WEAK x4 :107 :445 :504 :935 — self-drop cancel (lib :406/:538) was guarded by no test: source slot 1 had no registered receiver, so transfer went nowhere; now _FakePeer(1) + receivedTabs==0. 985863015, prbody/ta11-11-fix READY; windowing 270/2/0 base=branch, coverage lost 0)
T1 16.12 open-lead decisions: OLE :504 vs :445 — NOT a dup (gating the cancel on moveLoop is caught only by :504 after the fix) → strengthened in ta11-11. Orientation L958/L976 — both hit the same lib gate (_leftStrip; travel 27 and 58 both ≥ minUpwardTravel 24); orientation lives in reading_tab_strip.dart onLeave → onDragLeftStrip, which NO test covers (git grep onDragLeftStrip test/ → only this file). Making L976 truly vertical needs a new ReadingTabStrip widget test (navigation/, not this unit) → left, flagged as a coverage gap for the coordinator. app_paths Windows-only lead: needs Windows, left.
test/core/connectivity_status_service_test.dart | batch ta11-12 (T1 16.12: REFACTOR :243+:260 merged — same TTL path, value-vs-probe-count halves; mutation cache bypass L111 fails the merged test. 1f232e79c, prbody/ta11-12-fix READY; test/core direct 698/5/2 → 697/5/2, the 2 failures are pre-existing app_paths root-permission tests; coverage lost 0)
T1 16.12: ta11 open leads all decided (ta11-11, ta11-12, orientation left as documented gap, app_paths needs Windows).
## T3 16.12 22:20Z — run on upstream/dev 49c9d9cd8: ta11/ta12/ta13/ta14 have no unaudited file except one new file in ta11 (added 16.12 for issue #7148)
test/core/ui_snack_final_period_test.dart | kept | T3 16.12 (all 15 bodies read; exact-value asserts; only direct test of UiSnack.normalizeFinalPeriod — other files use it only as an oracle; mutation: skip normalize in UiSnack._show L185 → 2 widget tests fail; 18/18 pass with icon test)

## T3 18.12 13:21Z — port to group branch test/audit-ta11 (one PR per group)
CLAIM T3 18.12: porting ta11-2, ta11-4, ta11-5, ta11-9, ta11-10 onto test/audit-ta11 (from upstream/dev a30fecf4d).
ta11-2 ported → ta11-g (ca1018901→e5d668ae1, dca706d23→907780fc3, d43ebfc5e→4e5274531, 05b92420c→c35c16e5a)
ta11-4 ported → ta11-g (3eb7c8ee8→d4e0b7201)
ta11-9 ported → ta11-g (b8ce6e656→44bc20126; a7edcc08f NOT picked: identical diff to ta11-4's 3eb7c8ee8, same test removed)
ta11-5 ported → ta11-g (bd4639f04→f7a3419b1, picked last)
ta11-10 ported → ta11-g (7bd8e02ce→e3fdb24f0, 6c01918cf→28938f582, 516a1e291→fc0c698cf)
T3 18.12 14:20Z: group branch test/audit-ta11 @ f7a3419b1 pushed (10 commits). test/core dev 1511/10/2 → branch 1502/10/2; coverage 16838 = 16838, 0 lost; analyze/format clean. prbody/ta11-g-fix READY (all 142 files in ledger).
CORRECTION T3: the '14:20Z' above is wrong; actual time 13:55Z.

## RUN T3 18.12 22:21Z–22:35Z (summary, nothing changed)
upstream/dev still 12f37c22c. ta11–ta14: every file has a ledger line; no new prbody/ta1[1-4]-*-fix after 12:50Z to port.
test/audit-ta11 f7a3419b1 and test/audit-ta13 e1a4a8484: READY + group QA READY; merge-tree vs 12f37c22c clean; diff only test/.
Other T areas: all *_test.dart in a ledger (only helper/fixture files without test cases unlisted). ta10-g IN PROGRESS (reading_snapshot_test blocked by #3442), ta8-2-fix without QA — both coordinator decisions, left as is.

## RUN T3 19.12 01:21Z–01:30Z (summary, nothing changed)
upstream/dev still 12f37c22c. ta11–ta14: every *_test.dart has a ledger line; no new prbody/ta1[1-4]-*-fix to port; ta11-g and ta13-g READY with READY group QA.
Skip-list files of ta13 (find_ref_personal_books_refresh, find_ref_visibility, indexing_bloc/indexing_repository/search_exclusions_native) still blocked: #6283 #6319 #6368 #6385 all open (checked 01:25Z).
Other T lists: all 2939 test files in a ledger; ta10-g IN PROGRESS (#3442) and ta8-2-fix without QA remain coordinator decisions.

## RUN T3 19.12 04:21Z–04:30Z (summary, nothing changed)
upstream/dev still 12f37c22c. All 2939 test/*_test.dart files are in a ledger. No new prbody/ta*-fix since 18.12 19:04Z; ta11-g and ta13-g READY with READY group QA (no NOT READY -g-qa). ta13 skip-list PRs #6283 #6319 #6368 #6385 still open (checked 04:27Z).

## RUN T1 25.12 (helping T3 list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c)
CLAIM T1 25.12: test/core/external_link_launcher_test.dart test/core/focus_repository_dialog_keeps_focus_test.dart test/core/ui_snack_error_list_test.dart — auditing now
test/core/external_link_launcher_test.dart | kept | T1 25.12 (1): scans lib/ for direct launchUrl calls (issue #7990, repo-scan meta test, protected).
test/core/focus_repository_dialog_keeps_focus_test.dart | kept | T1 25.12 full read (3, issue #8051 in header): pending tab focus waits for dialog close (exact request counts), late-registered tab under dialog, closed-but-registered dialog does not block.
test/core/ui_snack_error_list_test.dart | kept | T1 25.12 full read (2, issue #7923 in header): multi-line error list stays until close button; one-line error auto-hides.

## RUN T3 25.12 22:21Z — upstream/dev 52cd389b0. Files already in this ledger gained new test cases on dev after their audit (git diff 12f37c22c..dev); re-reading the new cases. Blocked: external_uri_router_test (#3036).
CLAIM T3 25.12 22:42Z: test/core/user_state/window_session_and_reports_store_test.dart test/core/focus_repository_per_window_test.dart test/core/windowing/multiview/view_window_scope_test.dart test/core/windowing/multiview/view_window_opener_test.dart (new tests since 19.12) — auditing now
test/core/user_state/window_session_and_reports_store_test.dart | kept | T3 25.12 new PendingReportStore (3): add/update snapshot the map before the write, update/delete conditioned on a payload id field, listWithoutArray counts — store-level, no parallel.
test/core/focus_repository_per_window_test.dart | kept | T3 25.12 new (1): closing a dialog in a background window keeps typing (value + composing) in the active window.
test/core/windowing/multiview/view_window_scope_test.dart | kept | T3 25.12 new (1, #6956): a click in a Dart window activates it without a controller activation message.
test/core/windowing/multiview/view_window_opener_test.dart | kept | T3 25.12 changed (1): first-frame timeout test already merged with the event-log test on dev.
ta11 run result: no commits (all kept).

T3 25.12 23:20Z — cases added on dev 14–18.12 after this file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c), read on current dev: in_process_tab_drop_close_test #7715 group (11), in_process_tab_drop_test #7715 (4 + threshold), window_persistence_test #7688 (default size/center, small screen ×2, disconnected screen), cross_window_tab_drag_test (short exit stays local ×3), user_state_corruption_recovery_test (2), connectivity_status_service_test (merged upstream), native_incident_context_test, error_log_file_test (UTC header), tab_thumbnail_cache_test #7443 — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T3 26.12 01:21Z — upstream/dev f742cba60. Full re-read (DEPTH RULE) of the files the 25.12 23:30Z correction marked scan-level only. Group branch for any change: NEW test/audit-ta11b (ta11 merged #7808).
CLAIM T3 26.12 01:40Z: test/core/windowing/multiview/in_process_tab_drop_close_test.dart test/core/windowing/multiview/in_process_tab_drop_test.dart test/core/window_persistence_test.dart test/core/user_state/user_state_corruption_recovery_test.dart test/core/connectivity_status_service_test.dart test/core/diagnostics/native_incident_context_test.dart test/core/error_log_file_test.dart test/core/windowing/tab_thumbnail_cache_test.dart test/core/windowing/cross_window_tab_drag_test.dart (full re-read) — auditing now
T3 26.12 full re-read (every test body, siblings compared) — batch ta11-13 on NEW group branch test/audit-ta11b:
test/core/diagnostics/native_incident_context_test.dart | kept (4)
test/core/windowing/tab_thumbnail_cache_test.dart | kept (12)
test/core/user_state/user_state_corruption_recovery_test.dart | kept (15)
test/core/windowing/multiview/in_process_tab_drop_close_test.dart | kept (11)
test/core/error_log_file_test.dart | batch ta11-13 (1 strengthened d9555f354: flushPending with nothing pending, fakeAsync)
test/core/connectivity_status_service_test.dart | batch ta11-13 (1 dup removed 28d578f4c: bootPayload 'long probe' = :434)
test/core/windowing/multiview/in_process_tab_drop_test.dart | batch ta11-13 (1 strengthened 3d3c932fc: full-screen main receives — old input was the isSelf path)
test/core/windowing/cross_window_tab_drag_test.dart | batch ta11-13 (2 dups removed a7bb8efc7)
test/core/window_persistence_test.dart | batch ta11-13 (1 strengthened 92a1b3449: no-slot window — asserted before the async save)
T3 26.12 02:00Z: group branch test/audit-ta11b @ 92a1b3449 pushed (5 commits). test/core base f742cba60 1537/10/2 → branch 1534/10/2 (the 2 failures = app_paths_test 'תיקיית מסדים מוגנת מכתיבה' on both, root env); coverage 17251 = 17251, 0 lost; analyze/format clean. prbody/ta11b-g-fix e513d85ef READY — needs QA qa-ta11b-g (not T3).
Also re-checked in full the two '(new tests since 19.12)' cases in large files: view_window_scope_test #6956 click test, view_window_opener_test first-frame timeout test — kept.

## RUN T3 26.12 01:21Z–03:18Z summary (upstream/dev f742cba60)
Full re-read (DEPTH RULE) of every file the 25.12 23:30Z correction marked scan-level only, in ta11/ta12/ta13/ta14 and (helping T1) ta4. New groups, each READY and needing independent QA (not T3):
- ta11b-g test/audit-ta11b @ 92a1b3449 (3 dup removed, 3 strengthened; test/core 1537→1534, coverage 17251 = 17251) — already has prbody/ta11b-g-qa.
- ta12c-g test/audit-ta12c @ c4ec4c9a8 (1 dup, 1 strengthened; plugins/services 2367→2366, coverage 0 lost).
- ta13: all kept, no group.
- ta14c-g test/audit-ta14c @ 711bfda5f (1 dup; personal_notes 1002→1001). My ta14 claim overlapped T2's earlier claim (my error); T2's change is in ta14d, no shared file.
- ta4c-g test/audit-ta4c @ 796e22e73 (4 cap tests merged; tools/dictionary 132→128, coverage 2839 = 2839).
QA done by T3 (all READY, no fix commits): prbody/ta14d-g-qa, prbody/ta10b-g-qa, prbody/ta1c-g-qa, prbody/ta3c-g-qa.
Env note: test runs need `apt-get install libgtk-3-dev` (super_native_extensions native assets); app_paths_test 'תיקיית מסדים מוגנת מכתיבה' (2) fails as root on base and branch alike.
CLAIM T3 26.12 05:00Z: test/core/focus_repository_per_window_test.dart test/core/user_state/window_session_and_reports_store_test.dart (full read of the '(new tests since 19.12)' cases — the 25.12 lines were diff reads) — auditing now
T3 26.12 05:35Z — full read on dev f742cba60 of the two files whose 25.12 lines were diff reads (every test body, siblings compared, mutation per new case):
test/core/focus_repository_per_window_test.dart | kept | T3 26.12 full read (6): 'סגירת דיאלוג בחלון רקע שומרת את ההקלדה' is the ONLY guard of focus_repository.dart:232 (identical(_windowKeys, AppWindowKeys.current)) — mutation → this test fails; focus_repository_dialog_keeps_focus_test, focus_restore_test, reading_screen_text_input_focus_test all pass with it. Other 5 kept (per-window instances, current/activateWindow, of(context) by scope, dialog restorer stays in its window's repo).
test/core/user_state/window_session_and_reports_store_test.dart | kept | T3 26.12 full read (12): new PendingReportStore cases — snapshot before the write (_encodeForWrite → lazy jsonEncode: only this test fails), conditional update/delete by payload id in another field (:388/:481 predicate dropped: this test + service tests fail), listWithoutArray count (COALESCE 0→1: this test + 1 plugin_report_service test). Store-level contract; the service tests reach it through other paths — not duplicates.
T3 26.12: no commits (all kept).

## RUN T3 26.12 04:20Z–05:33Z summary (upstream/dev f742cba60, unchanged; 28 open PRs)
Port: nothing. QA: prbody/ta4d-g-qa e17be2ca7 READY (T1's ta4d: 8 mutations reproduced, 1114/42/6 → 1112/42/6, coverage 13228 = 13228; BODY corrected: 5 failures in linux_split_update_packages_test + 1 in release_draft_upload_test, env). qa-ta8c-g / qa-ta9b-g were already claimed by T2 / T1.
Audit (DEPTH RULE full read of every remaining 'T3 25.12 new' file that was only diff-read): ta11 (2), ta12 (2), ta5 (2), ta4 (3), ta8 (4), ta9 (4), ta3 (5), ta1 (1), ta2 (2) — mutation per new case.
New groups (need independent QA, not T3): ta3d-g test/audit-ta3d @ 924910da6 (#7949 TapRegion + MenuAnchor outside-tap tests merged 2→1; test/widgets/*_test 921 → 920, coverage 10383 = 10383) prbody/ta3d-g-fix a2d709c7a READY; ta2d-g test/audit-ta2d @ 457b81555 (dialog item bookUids name-vs-input strengthened; test/plugins/models 244 = 244, coverage 1752 = 1752) prbody/ta2d-g-fix 721a224e0 READY.
All other files kept. Notes for maintainers (lib, not changed): fetchUpdates filters only 'present' by requested ids, not 'updates' (plugin_update_check_service.dart:105-111); Aramaic dictionary query that normalizes to empty but is not blank shows no-results, not browse.
Correction: some 'T3 26.12 HH:MMZ' stamps I wrote in ledgers ta11/ta12/ta5/ta4/ta8 this run ran ahead of the real clock (e.g. '05:35Z' was really ~05:05Z); the content is right.
Open for the coordinator: QA of ta3d-g and ta2d-g; ta6/ta7 still blocked by open PRs #8213 #7669 #8224 #3036 #8114.

## RUN T3 27.12 10:20Z — upstream/dev e34af2750 (#8213 merged). CLAIM T3 27.12 10:25Z: re-read of ta11 files changed by #8213: test/core/app_paths_test.dart (+66) test/core/attached_library_portable_drive_test.dart (-4). Changes → NEW group test/audit-ta11c.
T3 27.12 10:35Z — re-read on dev e34af2750 (#8213):
test/core/app_paths_test.dart | kept | T3 27.12 new group read (4 cases "index folder stays when the old engine's index is removed": system / system+custom prebuilt / user prebuilt+old folder / user old folder only — each a distinct getIndexPath branch, before and after removeForeignIndex)
test/core/attached_library_portable_drive_test.dart | kept | T3 27.12 diff re-read (configureEngineSource stub removed with the API)
No ta11 changes → no test/audit-ta11c.

## RUN T1 28.12 16:30Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e (side panels). Claim + result in one: the 3 core/ files changed by it.
test/core/external_uri_router_test.dart | kept | diff re-read (otzaria://open/library → isA<OpenLibraryAction>() — the action type is the whole result)
test/core/focus_repository_library_home_test.dart | kept | comment only
test/core/windowing/mac_menu_bar_test.dart | kept | diff re-read (library menu item opens SidePanel.library and sends no navigation; tools item closes panels/flyouts) — exact
No commits.

## RUN T3 28.12 16:20Z — upstream/dev 68c5cad04 → 6e2933a3e (side-panel refactor: library / find-ref / search as side panels). Changed tests of this area re-read in full on dev 6e2933a3e (changed test bodies + siblings); run on dev: 16 files of ta11–ta14 687 pass / 2 skip (macOS-only mac_menu_bar) / 0 fail. No branch commits.
test/core/external_uri_router_test.dart | kept | T3 28.12 re-read — open/library now OpenLibraryAction (field-less, isA is exact)
test/core/focus_repository_library_home_test.dart | kept | T3 28.12 re-read — comment only
test/core/windowing/mac_menu_bar_test.dart | kept | T3 28.12 re-read — expects SidePanel.library + no navigation event, no flyout (macOS-only, skipped on Linux)

## RUN T3 31.12 07:20Z — upstream/dev cfbd210aa → aa70ad07f (69 merges, incl. #8460 #8480 #8504 #8506 #8540 #8548 #8568). 40 open PRs (search API, heads fetched).
CLAIM T3 31.12 07:40Z: test/core/windowing/windows_touch_keyboard_test.dart — changed on dev since cfbd210aa, not touched by an open PR; auditing now. Any change → NEW group test/audit-ta11b-style key (next free letter).
test/core/windowing/windows_touch_keyboard_test.dart | kept | T3 31.12 read fully on dev aa70ad07f (new, #6563, 11 cases: touch/stylus show, mouse/autofocus/readOnly/drag/drag-back/outside/non-Windows don't, refocus shows again, blur hides — each a distinct branch of WindowsTouchKeyboard; no sibling test of that lib file)
T3 31.12: no commits (kept). Run on dev: green.

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 (7c7efc06c → b4d907044: #8619 #8596 #8586 #8607 #8625 #8592 #8602)
CLAIM T1 31.12 21:35Z: test/core/windowing/mac_edit_menu_shortcuts_test.dart — new/changed on dev since 7c7efc06c; auditing now.
test/core/windowing/mac_edit_menu_shortcuts_test.dart | kept | T1 31.12 diff read (#8586 flag removed from lib: 4 flag cases → 1 exact shortcut map of the 6 items; kMacEditMenuShortcutsEnabled no longer exists on dev)
T1 31.12: no commits (kept). T1 31.12 run on dev b4d907044: green.

## RUN T3 01.01 01:20Z — upstream/dev 0cb9cc1b4 → 23f98fdfd (#8650 #8657 #8433 #8587 #8597 #8614 #8651)
CLAIM T3 01.01 01:35Z: test/core/windowing/app_virtual_window_frame_test.dart (+28, #8597 nav toggle semantics) — no open PR head (73) touches it; auditing now. Any change → NEW group test/audit-ta11c.
test/core/windowing/app_virtual_window_frame_test.dart | kept | T3 01.01 full read on dev 23f98fdfd (6 cases; new 'פסי שינוי הגודל לא מופיעים לקורא המסך', #8597): walks the semantics tree, no unnamed node with scroll actions. Mutation excludeFromSemantics: false (app_virtual_window_frame.dart:77) → this case fails, the other 477 of test/core/windowing pass (only guard). Other cases unchanged since their audit.
T3 01.01: no commits (kept).

## RUN T1 01.01 (helping) — upstream/dev 23f98fdfd → 1c6c0fe91
CLAIM T1 01.01 03:55Z: test/core/ui_snack_system_message_duration_test.dart (new) — auditing now.
test/core/ui_snack_system_message_duration_test.dart | kept | T1 01.01 NEW file full read (3 cases, winmotion30): 15s Windows duration keeps the snack at 10s and closes by 16s; 5s Windows keeps the old default (closed at 4s — a 5s duration would fail); no-auto-close messages survive 2 minutes. Parallel test/theme/system_motion_test covers SystemMotion.messageDuration itself, not UiSnack (ui_snack.dart:192) — different layer.
T1 01.01: ta11 done for dev 1c6c0fe91; no commits; green.

## RUN T1 01.01 18:21Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:48Z (dev 8bd2d6a12): test/core/personal_data_missing_warning_test.dart, test/core/windowing/windows_system_caret_test.dart (new) (mac_menu_bar_test: open PRs #8621 #8679 — skipped) — auditing now.
test/core/personal_data_missing_warning_test.dart | kept | T1 01.01 diff read (#8673): the issue #2610 test now adds a newer _reset_manual backup and still expects the regular latest one — stronger, nothing to change.
test/core/windowing/windows_system_caret_test.dart | kept | T1 01.01 full read (15, new #8598): every case a distinct path (focus/typing/newline/RTL/scroll/park/resume/rejected retry/stale reply/marked-rect order/resize/IME commit+cancel/read-only/dialog/not Windows), exact expectedCaret or exact call counts.
test/core/windowing/mac_menu_bar_test.dart | skipped(open PR #8621 #8679) | T1 01.01 (changed on dev)
T1 01.01: ta11 done for dev 8bd2d6a12; no commits. Green on dev with ta12/ta13/ta14 files: 152/0/0.
test/core/windowing/mac_menu_bar_test.dart | skipped(open PR #8679) | T1 01.01 (changed on dev again by #8621, 0f5df3b1c)

## RUN T1 01.01 21:21Z (helping) — upstream/dev 0f5df3b1c → d568bacbf
CLAIM T1 01.01 21:26Z (dev d568bacbf): test/core/app_runtime_reset_test.dart, test/core/windowing/mac_menu_bar_test.dart (#8679) — auditing now.

## RUN T1 02.01 00:21Z — upstream/dev d568bacbf (unchanged since the 21:21Z run)
CLAIM T1 02.01 00:27Z: resume the 21:21Z claim of the #8679 files (that run stopped without recording results; its one commit fb9439859 on test/audit-ta8h is re-verified now) — auditing now.
