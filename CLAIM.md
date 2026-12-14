# claim ta8 (worker S8, sonnet)
start: 2026-12-14 11:50 UTC
base: upstream/dev; flutter 3.50.1 (/opt/fl/flutter), pub get OK

## NOTES
- Run 1 was short: heuristic scans over the whole area (no-assert bodies, isNotNull/findsWidgets, same-name tests, single-weak-expect tests) found NO REMOVE/FIX candidates with proof; all hits were helper-asserted or distinct code paths (e.g. shortcut_validator.dart:310 vs :390 feed different registries into hasConflict; reading_tab_strip_test:514 vs :909 horizontal vs vertical host).
- Pending lead (needs mutation proof before FIX-WEAK): test/settings/reading_settings_commentary_font_test.dart:205 only finds the label text, not the slider.
- Same-name pair #5146 (reading_tabs_side_panel_test / custom_title_bar_test) both are in openprs list -> skipped.
- Open-PR files for ta8 (skip): app_scope/external_activation_service_test, navigation/{custom_title_bar,faded_tab_title,main_window_attached_book_reveal,reading_tabs_side_panel,tab_tooltip_of}_test, navigation/small_screens/small_screens_chrome_navigation_test, settings/engine/settings_repository_all_keys_test, settings/panels/{hidden_books_panel,semantic_data_panel_folder_actions,semantic_data_panel_paths}_test, settings/services/{backup_service,category_commentators_service,per_book_commentary_open}_test, settings/services/custom_folders/custom_folders_panel_test, settings/tabs/search_exclusions_visual_test, settings/text_column_width_screen_default_test, settings/text_settings_scope_test, workspaces/{workspace_delete_cleanup,workspace_switcher_dialog}_test

## LEDGER
test/app_scope/process_duties_test.dart | kept | batch ta8-0
test/app_scope/scope_providers_test.dart | kept | batch ta8-0
test/app_scope/app_scope_settings_sync_test.dart | kept | batch ta8-0
test/app_scope/window_scope_params_test.dart | kept | batch ta8-0
test/app_scope/external_activation_service_test.dart | skipped(open PR)
test/workspaces/workspace_metadata_test.dart | kept | batch ta8-0
test/workspaces/workspace_split_tabs_test.dart | kept | batch ta8-0
test/shortcuts/shortcut_validator_test.dart | kept | batch ta8-0
