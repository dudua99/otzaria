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
