# claim ta12 (S3) — started 2026-12-14 20:14 UTC; re-run 2026-12-15 07:31 UTC (deep audit)

LEDGER (DEEP: every test body read and compared with siblings). batch ta12-2 = branch test/audit-plugins-services-ta12-2 (prbody/ta12-2-fix); batch ta12-3 = branch test/audit-plugins-services-ta12-3 (prbody/ta12-3-fix); batch ta12-4 = branch test/audit-plugins-services-ta12-4 (pushed, head 340478778; prbody/ta12-4-fix). Re-run 2026-12-15 12:27 UTC: all PARTIAL files completed and fully read.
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

COMPLETED in batch ta12-4 (every test body read, compared with siblings):
test/plugins/services/bundled_plugin_seed_service_test.dart | 1 weak fixed (95b3cb419) | batch ta12-4
test/plugins/services/plugin_apple_media_resume_test.dart | kept | batch ta12-4
test/plugins/services/plugin_condition_evaluator_test.dart | kept | batch ta12-4
test/plugins/services/plugin_correction_cookbook_flow_test.dart | kept (noop already on ta12-2) | batch ta12-4
test/plugins/services/plugin_extended_validator_test.dart | 1 dup removed (0bce3fa07) | batch ta12-4
test/plugins/services/plugin_file_download_service_test.dart | kept | batch ta12-4
test/plugins/services/plugin_fs_workspace_test.dart | 2 dup removed (e40fcaf89) | batch ta12-4
test/plugins/services/plugin_installer_service_test.dart | kept | batch ta12-4
test/plugins/services/plugin_keyboard_focus_test.dart | 1 weak fixed (cf415fbc1) | batch ta12-4
test/plugins/services/plugin_library_books_registry_test.dart | kept | batch ta12-4
test/plugins/services/plugin_manifest_validator_test.dart | kept (boilerplate refactor possible, skipped to avoid ta12-3 conflict) | batch ta12-4
test/plugins/services/plugin_packager_test.dart | kept | batch ta12-4
test/plugins/services/plugin_page_launcher_new_instance_test.dart | kept | batch ta12-4
test/plugins/services/plugin_report_service_test.dart | 1 weak fixed (0745dc55f) | batch ta12-4
test/plugins/services/plugin_runtime_dispatcher_test.dart | 5 noop removed (340478778) | batch ta12-4
Second-pass spot checks (no change): plugin_lazy_activation_service, plugin_extended_validator_startup (names + keepAlive block), plugin_crash_guard, plugin_download_handler.

## run T3 16.12 (start 2026-12-16T07:51:38Z) — auditing the remaining 46 files (plugin_network_optional_test.dart skipped: open PR)
test/plugins/services/plugin_network_optional_test.dart | skipped(open PR)
## T1 (16.12 08:02Z) takes these 12 files (the END of the remaining list) — T3 and others: skip them:
- test/plugins/services/plugin_suspend_confirmation_test.dart
- test/plugins/services/plugin_text_occurrence_service_test.dart
- test/plugins/services/plugin_text_reader_registry_test.dart
- test/plugins/services/plugin_toolbar_registry_test.dart
- test/plugins/services/plugin_when_condition_filtering_test.dart
- test/plugins/services/plugin_zstd_extraction_test.dart
- test/plugins/services/reader_location_tracker_pdf_page_test.dart
- test/plugins/services/reader_location_tracker_test.dart
- test/plugins/services/reader_section_content_tracker_test.dart
- test/plugins/services/reader_selection_service_test.dart
- test/plugins/services/text_source_map_engine_test.dart
- test/plugins/services/webview2_creation_diagnostics_test.dart
test/plugins/services/plugin_search_field_actions_registry_filter_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/reader_location_tracker_pdf_page_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/reader_location_tracker_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/text_source_map_engine_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_text_reader_registry_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_when_condition_filtering_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/installed_fonts_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_archive_extractor_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_asset_scheme_platform_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/bundled_plugin_upgrade_concurrency_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_installer_uninstall_concurrency_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_file_download_cancellation_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_text_occurrence_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_external_search_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/webview2_creation_diagnostics_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_divine_names_filter_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_remote_file_cache_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/reader_selection_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_book_correction_html_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_book_correction_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_dev_loader_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_download_service_lifecycle_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_toolbar_registry_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/context_menu_registry_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_fonts_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_search_field_session_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_runtime_dispatcher_lifecycle_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_zstd_extraction_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_suspend_confirmation_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/reader_section_content_tracker_test.dart | batch ta12-5 (חיזוק 2)
test/plugins/services/plugin_new_tab_page_service_test.dart | batch ta12-5 (הסרה לא בודקת 1)
test/plugins/services/plugin_highlight_registry_test.dart | batch ta12-5 (הסרת כפילות 1)
test/plugins/services/plugin_protocol_registration_service_test.dart | batch ta12-5 (הסרת כפילות 1)
test/plugins/services/plugin_event_divine_names_test.dart | batch ta12-5 (איחוד 2->1)
note: plugin_crash_guard, plugin_fs_service, plugin_file_server, plugin_extended_validator_startup, plugin_highlight_ink, plugin_section_text_map_service, plugin_webview_diagnostics, plugin_webview_runtime, plugin_download_handler, plugin_store_link_parser = already in claim/ta2 ledger (stay ta2's)
## T1: my batch key is ta12-21 (numbers 21+ are T1's; T3 keep using 5..20)

## T3 (16.12 ~08:10Z) — NOTE for T1 and coordinator: T3 started this ledger at 07:51Z (see 'run T3 16.12' above) and had ALREADY read all bodies of the 12 files T1 claimed at 08:00Z before that claim was seen. Results: 11 kept (lines above), and test/plugins/services/reader_section_content_tracker_test.dart is in T3 batch ta12-5 (branch test/audit-plugins-services-ta12-5, 2 weak tests strengthened). T1: please do not change reader_section_content_tracker_test.dart (conflicting PR); the other 11 have no T3 change. All other remaining ta12 files are audited by T3 below.
test/plugins/services/plugin_correction_session_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_lazy_activation_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_startup_contributions_service_test.dart | kept | T3 16.12 (all bodies read)
test/plugins/services/plugin_correction_recovery_test.dart | batch ta12-5 (הסרת כפילות 1)
T3 16.12: all 121 files of ta12 are now in a ledger (this one or claim/ta2) — ta12 audit COMPLETE.
## T1 (16.12, 08:35Z) — results for my 12 files
test/plugins/services/plugin_text_occurrence_service_test.dart | kept | T1 (full read)
test/plugins/services/plugin_text_reader_registry_test.dart | kept | T1 (full read)
test/plugins/services/plugin_toolbar_registry_test.dart | kept | T1 (full read)
test/plugins/services/plugin_when_condition_filtering_test.dart | kept | T1 (full read)
test/plugins/services/reader_location_tracker_pdf_page_test.dart | kept | T1 (full read)
test/plugins/services/reader_location_tracker_test.dart | kept | T1 (full read)
test/plugins/services/reader_selection_service_test.dart | kept | T1 (full read)
test/plugins/services/reader_section_content_tracker_test.dart | batch ta12-21 (FIX-WEAK forgetBook, 7925f71bb; forgetBook is dead code)
test/plugins/services/text_source_map_engine_test.dart | batch ta12-21 (REMOVE-DUP :56 vs text_source_map_service_test:28, efbf75d62)
test/plugins/services/webview2_creation_diagnostics_test.dart | batch ta12-21 (FIX-WEAK :103 hasLength(2), 60c067abf)
NOTE T1: batch ta12-21 → branch test/audit-plugins-services-ta12-21 @60c067abf, prbody/ta12-21-fix READY. Flaky on clean dev: webview2_creation_diagnostics_test 'record logged folder conflict adds a holders entry after it' (fails ~2/4 runs on base). test/plugins/services coverage on base is non-deterministic (~170 lines in lib/search, tantivy_data_provider).
RELEASED by T1 (not audited, free to take): test/plugins/services/plugin_suspend_confirmation_test.dart, test/plugins/services/plugin_zstd_extraction_test.dart
test/plugins/services/webview2_creation_diagnostics_test.dart | batch ta12-22 (T3 16.12: FIX-WEAK flaky :413 — waited one event but _record redacts in Isolate.run before queueing; fails 5/8 on dev, 8/8 pass on branch; 3fdae1dee, branch test/audit-plugins-services-flaky-ta12-22, prbody/ta12-22-fix READY; merge-tree clean vs ta12-21 / ta12-5)
test/plugins/services/reader_location_tracker_test.mocks.dart | kept | T3 16.12: generated Mockito mocks (no tests), used by reader_location_tracker_test.dart

## RUN T3 18.12 (freed file — its only listed PR #7301 is closed; read-only, nothing changed)
test/plugins/services/plugin_network_optional_test.dart | kept | T3 18.12 full read (6, issue #7283): manifest network.required default/false round-trip, validation error, offline catalogue keeps optional-network plugin, offline gate toggles, offline during allowlist load, localhost still allowed — exact decisions/prefixes. tools/tool_catalog_test.dart:135 covers only network vs no-network plugins, not required:false. All kept.

run T3 2026-12-19 07:30Z: 7 files new on dev (12f37c22c) not in ledger — auditing them; group branch test/audit-ta12.
T3 19.12 (group branch test/audit-ta12, base upstream/dev 12f37c22c). MISTAKE noted: these 7 files are in claim/ta2 (ta2-1/ta2-2, 14.12, "kept"/fixed) — my cross-check left claim/ta2 out. Re-audit already done for 6 before I noticed; findings are mutation-proven, so they stay on test/audit-ta12 (ta2 group is already QA READY, not disturbed); coordinator decides (see prbody/ta12-g-fix VERDICT). Stopped re-auditing at that point.
test/plugins/services/plugin_highlight_ink_test.dart | kept | T3 19.12 full read (6 tests; ink logic only here, renderer test only checks 'color: rgba' for line-marker)
test/plugins/services/plugin_webview_diagnostics_test.dart | kept | T3 19.12 full read (12)
test/plugins/services/plugin_section_text_map_service_test.dart | kept | T3 19.12 full read (9)
test/plugins/services/plugin_crash_guard_test.dart | batch ta12-23 (group) | 4 dup removed (06c88bd45), 1 strengthened (25f1c9096)
test/plugins/services/plugin_fs_service_test.dart | batch ta12-23 (group) | 1 strengthened (648eed704)
test/plugins/services/plugin_file_server_test.dart | batch ta12-23 (group) | 2 dup removed (e60104e10), 1 strengthened (9aafc254e)
test/plugins/services/plugin_extended_validator_startup_test.dart | skipped (ta2 ledger: kept, ta2-2) | not re-audited

Run summary T3 19.12 07:20–08:00Z: ta11/ta13 group results QA READY (nothing to do); ta14 all files in ledgers (no group branch needed — all batches went as PRs). ta12: 7 files new vs claim/ta12 → group branch test/audit-ta12 @ 9aafc254e (5 commits: crash_guard 4 dup removed + 1 strengthened, fs_service 1 strengthened, file_server 2 dup removed + 1 strengthened), plugins/services dev 2265/0/12 → branch 2259/0/12, coverage 0 lost; prbody/ta12-g-fix READY (needs independent QA qa-ta12-g; coordinator decision: those files were in claim/ta2). Global check on upstream/dev 12f37c22c: 3151 test-dir .dart files; every *_test.dart in some ledger; the 185 without a line are helpers/fixtures only. QA queue: only ta12-g (mine). ta10-g waits for coordinator (CLOSE ta10 / #3442).

## RUN T1 25.12 (helping T3 list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c)
CLAIM T1 25.12: test/plugins/services/plugin_trust_store_test.dart test/plugins/services/plugin_trust_token_test.dart test/plugins/services/plugin_trust_token_test_support.dart — auditing now
test/plugins/services/plugin_trust_token_test_support.dart | kept | helper used by 10 test files (protected).
test/plugins/services/plugin_trust_token_test.dart | kept | T1 25.12 full read (16 + 3 groups): site vector parity (key, sha, decode, byte-identical signing, pinned key differs, v1 rejected); rejection table (tampered payload, uid, key, version, missing/typed fields, length cap, base64 forms); sidecar read (BOM/CRLF; missing/large/blank). Distinct inputs per test.
test/plugins/services/plugin_trust_store_test.dart | kept | T1 25.12 full read (31 + 4 groups): recordInstall (sidecar/store tokens, sha/version/uid mismatch, stale iat, newest of both), forget keeps iat, applyOnlineCheck (revocation, stale cached answer, other archive, newer target, unusable/absent, absent→sidecar/cached/target/newer, concurrent version/replacement, unchecked untouched, legacy install), persistence (reload re-verifies, notifies, single injected verifier, unavailable settings, forged booleans, no install path, legacy/corrupt). Each a distinct branch; no duplicates.

## RUN T3 25.12 22:21Z — upstream/dev 52cd389b0. Files already in this ledger gained new test cases on dev after their audit (git diff 12f37c22c..dev); re-reading the new cases.
CLAIM T3 25.12 23:05Z: test/plugins/services/plugin_report_service_test.dart plugin_installer_service_test.dart bundled_plugin_seed_service_test.dart plugin_extended_validator_startup_test.dart plugin_update_check_service_test.dart plugin_archive_extractor_test.dart plugin_toolbar_registry_test.dart plugin_fs_service_test.dart (new tests since 19.12) — auditing now
test/plugins/services/plugin_report_service_test.dart | batch ta12b-1 | T3 25.12 read of the 29 new cases (images group + submitPendingReport changes): 1 strengthened bf4d6a9d6 ('שליחה חוזרת של אותו מזהה אינה כופלת בין שני הסוגים' submitted the image kind twice — never crossed kinds; now text then images; mutation _enqueueIfNeeded looks only in _kindFor(record): old passes, new fails, nothing else in the file fails). Kept: offline-script-with-images (:1209) vs services/plugin_report_offline_images_test:170 — the parallel runs the real script but skips without bash/curl/python3 → kept as unconditional guard; 'עריכה של דיווח שכבר נשלח' (only test of update→false on a missing row).
test/plugins/services/plugin_installer_service_test.dart | batch ta12b-1 | T3 25.12 read of the 9 new trust cases: 1 merge ce9b463a6 ('ביטול לפני הסיום אינו משנה דבר' → into 'אסימון לוואי נשמר רק בסיום' :276, latestIatOf assertion moved; mutation prepare records trust → kept test fails; mutation cancelInstall keeps pending (del :381) → nothing fails, not even the merged one). Rest kept.
test/plugins/services/bundled_plugin_seed_service_test.dart | batch ta12b-1 | T3 25.12 read of 5 new trust cases: 1 strengthened 4bea3d3eb ('בלי קובץ לוואי' artifactOf isNotNull → exact PluginArtifact; mutation installer :332 sha256.substring(1): old passes, new fails). Rest kept.
test/plugins/services/plugin_extended_validator_startup_test.dart | kept | T3 25.12 new bookUids/bookCategories group (4): version gate per category, empty filter keys, personal uid warning, unmet field warning — distinct.
test/plugins/services/plugin_update_check_service_test.dart | kept | T3 25.12 new (2): present map with tokens; record for an unrequested uid dropped.
test/plugins/services/plugin_archive_extractor_test.dart | kept | T3 25.12 new (2): snapshot sha + cleanup; broken archive leaves no copy.
test/plugins/services/plugin_toolbar_registry_test.dart | kept | T3 25.12 new (1): bookUids/bookCategories kept on update, cleared by empty list; rest are API renames.
test/plugins/services/plugin_fs_service_test.dart | kept | T3 25.12 changed (1): missing zip → error.not_found and no dest dir (already strengthened upstream).
Group branch: NEW test/audit-ta12b (test/audit-ta12 is merged #7809 — not touched).

## RUN T3 25.12 22:21Z–23:10Z summary
Method: files already in the ledger whose tests changed on dev after their audit (git diff 12f37c22c..upstream/dev, added test(/testWidgets(/group( lines) were re-read. ta12b-g: NEW test/audit-ta12b @ 4bea3d3eb (2 strengthened, 1 merge); test/plugins/services base 2367/0/12 → branch 2366/0/12; coverage 23390 → 23484, 0 lost (+94 timing-dependent search lines); prbody/ta12b-g-fix 25b192e03 READY — needs QA qa-ta12b-g (not T3). All on upstream/dev 52cd389b0; merge-tree clean with f4f843656. analyze/format clean; only test/.

T3 25.12 23:20Z — cases added on dev 14–18.12 after this file's ledger line (ledger-line commit time vs last test-adding dev commit before 12f37c22c), read on current dev: plugin_webview_permission_gate_test #6988 group (~11), plugin_new_tab_page_service_test 'פתיחה מהפלוס' group (6), plugin_event_divine_names_test (merged upstream), plugin_runtime_dispatcher_test (fixedPageChanged state event; self-implemented selectTargets tests already removed upstream), plugin_settings_access_policy_test, plugin_webview_failure_log_test #7339 — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T3 26.12 01:50Z — upstream/dev f742cba60. Full re-read (DEPTH RULE) of the files the 25.12 23:30Z correction marked scan-level only. Any change → NEW group branch test/audit-ta12c (ta12 merged #7809; ta12b READY+QA, not touched).
CLAIM T3 26.12 01:50Z: test/plugins/services/plugin_webview_permission_gate_test.dart plugin_new_tab_page_service_test.dart plugin_event_divine_names_test.dart plugin_runtime_dispatcher_test.dart plugin_settings_access_policy_test.dart plugin_webview_failure_log_test.dart (full re-read) — auditing now
T3 26.12 full re-read (every test body, siblings compared) — batch ta12-22 on NEW group branch test/audit-ta12c:
test/plugins/services/plugin_settings_access_policy_test.dart | kept (9 + table cases)
test/plugins/services/plugin_webview_failure_log_test.dart | kept (5)
test/plugins/services/plugin_webview_permission_gate_test.dart | kept (26)
test/plugins/services/plugin_new_tab_page_service_test.dart | kept (19)
test/plugins/services/plugin_event_divine_names_test.dart | kept (13)
test/plugins/services/plugin_runtime_dispatcher_test.dart | batch ta12-22 (1 dup removed 300adba8a: theme fallback to background = :808; 1 strengthened c4ec4c9a8: lazy-boot queue now asserts activation)
T3 26.12: group branch test/audit-ta12c @ c4ec4c9a8 (2 commits). test/plugins/services base f742cba60 2367/0/12 → branch 2366/0/12; coverage 23317 → 23327, 0 lost; analyze/format clean. prbody/ta12c-g-fix READY — needs QA qa-ta12c-g (not T3).

CLAIM T2 26.12 04:52Z (helping; T2 areas done except PR-blocked files): full read of the cases T3 added as "T3 25.12 new" (large file, diff read may be cut short per the 23:30Z correction): test/plugins/services/plugin_extended_validator_startup_test.dart — auditing now
test/plugins/services/plugin_extended_validator_startup_test.dart | kept | T2 26.12 full read of the bookUids/bookCategories group (7: per category valid/old-version/broken value, empty filter keys still version-gated in search only, personal uid warning, unmet field warning). The broken-value isNotEmpty is adequate: the valid twin differs only in the value and has no errors.
CLAIM T3 26.12 05:00Z: test/plugins/services/plugin_archive_extractor_test.dart test/plugins/services/plugin_update_check_service_test.dart (full read of the '(new tests since 19.12)' cases — the 25.12 lines were diff reads) — auditing now
T3 26.12 05:35Z — full read on dev f742cba60 of the two files whose 25.12 lines were diff reads (every test body, siblings compared, mutation per new case):
test/plugins/services/plugin_archive_extractor_test.dart | kept | T3 26.12 full read (7): snapshot success (sha = archive bytes, copy removed) and broken archive (copy removed on failure) — mutation 'delete only on success' → only the broken-archive test fails; 'never delete' → both. Note (not changed): extracting from archivePath instead of the snapshot copy is not detectable without racing a file change; caller plugin_installer_service:121 ignores the error type, so throwsA(anything) is enough.
test/plugins/services/plugin_update_check_service_test.dart | kept | T3 26.12 full read (11): unrequested uid filter (:110 dropped → only this test fails); tokens per record (trustToken/targetTrustToken → null: this test + plugin_updates_cubit_test store-trust tests; parse test alone covers non-string token / empty uid / present-without-update). Note (lib, not changed): fetchUpdates filters only `present`, not `updates`, by the requested ids.
T3 26.12: no commits (all kept).

## RUN T3 27.12 10:20Z — upstream/dev e34af2750 (#8213 merged). CLAIM T3 27.12 10:25Z: re-read of test/plugins/services/plugin_external_search_service_test.dart (changed by #8213). Changes → NEW group test/audit-ta12d.
T3 27.12 10:35Z — re-read on dev e34af2750 (#8213):
test/plugins/services/plugin_external_search_service_test.dart | kept | T3 27.12 diff re-read (import only)
No ta12 changes → no test/audit-ta12d.

## RUN T1 28.12 16:30Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e. Claim + result in one.
test/plugins/services/plugin_settings_access_policy_test.dart | kept | diff re-read (removed setting key keyLibraryViewMode dropped from the list)
No commits.

## RUN T3 28.12 16:20Z — upstream/dev 68c5cad04 → 6e2933a3e (side-panel refactor: library / find-ref / search as side panels). Changed tests of this area re-read in full on dev 6e2933a3e (changed test bodies + siblings); run on dev: 16 files of ta11–ta14 687 pass / 2 skip (macOS-only mac_menu_bar) / 0 fail. No branch commits.
test/plugins/services/plugin_settings_access_policy_test.dart | kept | T3 28.12 re-read — keyLibraryViewMode removed from the list (setting removed in lib)

## RUN T3 31.12 07:20Z — upstream/dev cfbd210aa → aa70ad07f (69 merges, incl. #8460 #8480 #8504 #8506 #8540 #8548 #8568). 40 open PRs (search API, heads fetched).
CLAIM T3 31.12 07:40Z: test/plugins/services/bundled_plugin_seed_service_test.dart test/plugins/services/bundled_plugin_upgrade_concurrency_test.dart test/plugins/services/plugin_dev_loader_service_test.dart test/plugins/services/plugin_installer_service_test.dart test/plugins/services/plugin_report_service_test.dart test/plugins/services/plugin_usage_entry_points_test.dart(new) test/plugins/services/plugin_usage_tracker_test.dart(new) test/plugins/services/unused_plugins_notifier_test.dart(new) — changed on dev since cfbd210aa, not touched by an open PR; auditing now. Any change → NEW group test/audit-ta12b-style key (next free letter).
test/plugins/services/plugin_usage_tracker_test.dart | changed | batch ta12-23 (new file, 37 cases read; 1 strengthened: 'הפעלה מחדש ... ושומרת את השימוש האחרון' isNotNull → exact day, mutation :221 lastUsed:_day survives 550 tests)
test/plugins/services/plugin_usage_entry_points_test.dart | kept | T3 31.12 read fully (new, 13 entry points each a different lib caller of recordUse/updateShownPages; 'כלי מובנה אינו נרשם' goes through openToolTabById, not a dup of the tracker case)
test/plugins/services/unused_plugins_notifier_test.dart | kept | T3 31.12 read fully (new, 19 cases; 'הרחבה שהושבתה או שנעשה בה שימוש' exercises only use, but the disable path has two independent guards (dueForNotice _available, isUnused enabled) — no single-line mutation separates it; noted, not changed)
test/plugins/services/bundled_plugin_seed_service_test.dart | kept | T3 31.12 diff = fake getPendingRemovals only
test/plugins/services/bundled_plugin_upgrade_concurrency_test.dart | kept | T3 31.12 +3 cases (upgrade after approval, background permission from another window, seed waits for removal, pin/hide don't cancel removal) + reworked queue case — all distinct
test/plugins/services/plugin_dev_loader_service_test.dart | kept | T3 31.12 +2 race cases (detached meanwhile / replaced by install)
test/plugins/services/plugin_installer_service_test.dart | kept | T3 31.12 diff = fake API adaptation (deletePlugin(approved), alertsClient)
test/plugins/services/plugin_report_service_test.dart | kept | T3 31.12 diff = 3 script asserts dropped with the lib change; test still checks CRLF, id, endpoint
T3 31.12: NEW group test/audit-ta12d @ 7cecc0fd3 (1 commit on upstream/dev aa70ad07f). test/plugins/services base 2460/0/12 = branch 2460/0/12; coverage 24562 = 24562, 0 lost; analyze/format clean. prbody/ta12d-g-fix READY c2973029f — needs QA qa-ta12d-g (not T3).

## T2 31.12 (helping) — upstream/dev aa70ad07f: test files on dev in no ledger
test/plugins/services/plugin_highlight_reveal_service_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/plugins/services/text_source_map_holy_names_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.

## RUN T1 31.12 15:45Z (helping; ta1/ta2/ta4/ta5 unchanged) — upstream/dev aa70ad07f → 7c7efc06c (#8612 #8618)
CLAIM T1 31.12 15:45Z (dev 7c7efc06c): test/plugins/services/plugin_installed_archive_prover_test.dart (new, +277, #8612) test/plugins/services/plugin_trust_store_test.dart (+64, #8612/#8618) — auditing now; no open PR (73, heads fetched 15:40Z) touches them. Any change → NEW group test/audit-ta12e.
test/plugins/services/plugin_installed_archive_prover_test.dart | batch ta12e-1 (FIX-WEAK x1 cae83f2c7: 'קישור סימבולי בתיקיית ההתקנה → אין סימון' — the link REPLACED js/app.js, so the file set differed from the archive even if links were silently skipped; `if (entity is Link) return null;` (plugin_installed_archive_prover.dart:140) was unguarded. Now a group of 2: link instead of an archive file + link next to all archive files (plus downloads hasLength(1)). Mutation :140 `return null` → `continue`: old 8/8 pass, new case fails (re-verified T1 18:30Z)) | other 7 kept (exact mark/URL/sha; changed/added/missing file → none + no re-download; wrong sha/failed download → retry verifies; 6 forged row fields → none, no download; manifest/folder replaced during download → none then verifies; restore after forget re-checks; offline stops the 2nd download)
test/plugins/services/plugin_trust_store_test.dart | kept | T1 31.12 diff read (+3 cases of applyOnlineCheck for unrecorded installs: returned with exact id/path/artifact then recordInstall marks; table no-mark / other version / no token → empty (3 distinct conditions); mismatch persisted across reload, other installPath → compared again). Rest of file audited 25.12.
T1 31.12 18:40Z: NEW group test/audit-ta12e @ cae83f2c7 (1 commit on upstream/dev 7c7efc06c). test/plugins/services base 2471/0/12 → branch 2472/0/12 (+1 = the new link case); coverage 24715 → 24708: the 7 lines (core/error_log_file.dart 265-267, reports/report_queue_flush.dart 33-37) are not executed by the changed file at all (0 lines in its own coverage, base and branch) — background timers of other files; prover 54 = 54, trust_store 196 = 196. analyze/format clean. 77 open PRs (heads fetched 18:33Z): none touches the 2 files. prbody/ta12e-g-fix READY — needs QA qa-ta12e-g (not T1).

## RUN T2 01.01 00:50Z (helping) — upstream/dev b4d907044 → ca66bd5a2
CLAIM T2 01.01 00:52Z: test/plugins/services/plugin_protocol_registration_service_test.dart (+156, #8650 Linux registration) — auditing now.
test/plugins/services/plugin_protocol_registration_service_test.dart | kept | T2 01.01 read the 5 new cases (#8650, lib ensureRegistered Linux path + hasLinuxAssociations) with the _FakeLinuxTools fake (each tool writes its real output file): unchanged 2nd run → runs isEmpty (after 1st run contains xdg-mime); xdg-mime failing → throws, next run containsAll both xdg-mime defaults; mimeapps.list deleted → xdg-mime again and no update-mime (exact); defaults table: handler first → true, second / in [Removed Associations] / 'otzaria.desktop.extra' → false; [MIME Cache] contains-not-first semantics (handler second + plugin line → true, without plugin → false). Integration cases vs unit table cover different mutations (first-vs-contains only by the table; skip conditions only by the runs cases). Older tests in the file cover Windows entries / desktop entry builders / #2777 — no overlap. All kept.
T2 01.01: no commits (kept).

## RUN T1 01.01 (helping) — upstream/dev b4d907044 → 1c6c0fe91
CLAIM T1 01.01 03:55Z: test/plugins/services/plugin_protocol_registration_service_test.dart test/plugins/services/reader_location_tracker_pdf_page_test.dart (changed) — auditing now.
test/plugins/services/plugin_protocol_registration_service_test.dart | kept | T1 01.01 diff read (#8595..: +5 cases with _FakeLinuxTools writing real files): unchanged re-registration runs no process (runs isEmpty); failed xdg-mime retried next start (both MIME types); deleted mimeapps.list re-registered without update-mime; hasLinuxAssociations defaults exact on 4 inputs (first handler, Removed Associations, prefix match); mime cache needs both types. No overlap with the existing desktop-entry/Windows cases.
test/plugins/services/reader_location_tracker_pdf_page_test.dart | kept | T1 01.01 diff = local _TabsRepository → shared EmptyTabsRepository (identical noSuchMethod body); assertions unchanged.
T1 01.01: ta12 done for dev 1c6c0fe91; no commits; green (34/1 skip with ta3/ta11 files).

## RUN T1 01.01 18:21Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:48Z (dev 8bd2d6a12): test/plugins/services/unused_plugins_notifier_test.dart — auditing now.
test/plugins/services/unused_plugins_notifier_test.dart | kept | T1 01.01 diff read (#8611): test name follows the new button text only.
T1 01.01: ta12 done for dev 8bd2d6a12; no commits.

## RUN T1 01.01 21:21Z (helping) — upstream/dev 0f5df3b1c → d568bacbf
CLAIM T1 01.01 21:26Z (dev d568bacbf): test/plugins/services/plugin_settings_access_policy_test.dart (#8679) — auditing now.

## RUN T1 02.01 00:21Z — upstream/dev d568bacbf (unchanged since the 21:21Z run)
CLAIM T1 02.01 00:27Z: resume the 21:21Z claim of the #8679 files (that run stopped without recording results; its one commit fb9439859 on test/audit-ta8h is re-verified now) — auditing now.
