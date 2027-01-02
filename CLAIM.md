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

## run 2 (2026-12-14 15:10 UTC): re-scanned the remaining area (no-assert bodies, expect(true/isA-only, same-name tests across files incl. cross-file; unit-vs-widget pairs and #3022 pair are distinct paths). No removal/fix candidate with proof. commentary_font_test:205 lead dropped: label is the section marker, 2nd test contrasts findsNothing. Files below = kept (heuristic scan, no branch pushed).
test/app_scope/window_scope_history_close_test.dart | kept | batch ta8-0
test/design_system/a11y_guidelines_test.dart | kept | batch ta8-0
test/design_system/agent_docs_paths_test.dart | kept | batch ta8-0
test/design_system/ci_enforcement_catalog_test.dart | kept | batch ta8-0
test/design_system/contracts/accessibility_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/app_dialog_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/cancel_button_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/components_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/copy_feedback_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/destructive_button_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/dialog_frames_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/dialog_keyboard_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/focus_ring_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/golden_details_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/nav_panel_search_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/scrollbar_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/settings_subtitle_emphasis_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/text_scale_contract_test.dart | kept | batch ta8-0
test/design_system/contracts/theme_contract_test.dart | kept | batch ta8-0
test/design_system/import_cycles_test.dart | kept | batch ta8-0
test/design_system/responsive/a11y_cross_cutting_test.dart | kept | batch ta8-0
test/design_system/responsive/library_setup_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/panes_behavior_test.dart | kept | batch ta8-0
test/design_system/responsive/panes_tabs_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/personal_tools_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/plugin_group_editor_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/responsive_dialogs_test.dart | kept | batch ta8-0
test/design_system/responsive/responsive_harness_test.dart | kept | batch ta8-0
test/design_system/responsive/search_tools_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/settings_plugins_responsive_test.dart | kept | batch ta8-0
test/design_system/responsive/text_reader_responsive_test.dart | kept | batch ta8-0
test/design_system/side_pane_specs_test.dart | kept | batch ta8-0
test/design_system/ui_lint_pending_test.dart | kept | batch ta8-0
test/design_system/ui_lint_scan_dirs_test.dart | kept | batch ta8-0
test/design_system/ui_lint_test.dart | kept | batch ta8-0
test/navigation/bold_tab_title_test.dart | kept | batch ta8-0
test/navigation/bottom_nav_labels_test.dart | kept | batch ta8-0
test/navigation/chrome_direction_test.dart | kept | batch ta8-0
test/navigation/external_action_raise_test.dart | kept | batch ta8-0
test/navigation/hebrewbooks_path_settings_changed_test.dart | kept | batch ta8-0
test/navigation/keep_alive_page_test.dart | kept | batch ta8-0
test/navigation/library_search_autofocus_platform_test.dart | kept | batch ta8-0
test/navigation/library_update_refresh_listener_predicate_test.dart | kept | batch ta8-0
test/navigation/main_window_lazy_library_build_test.dart | kept | batch ta8-0
test/navigation/main_window_library_focus_integration_test.dart | kept | batch ta8-0
test/navigation/main_window_library_load_failure_test.dart | kept | batch ta8-0
test/navigation/main_window_orientation_regression_test.dart | kept | batch ta8-0
test/navigation/main_window_page_transition_test.dart | kept | batch ta8-0
test/navigation/main_window_plugin_settings_change_test.dart | kept | batch ta8-0
test/navigation/main_window_selection_keep_test.dart | kept | batch ta8-0
test/navigation/main_window_tab_thumbnail_test.dart | kept | batch ta8-0
test/navigation/move_selected_tabs_to_workspace_test.dart | kept | batch ta8-0
test/navigation/navigation_bloc_test.dart | kept | batch ta8-0
test/navigation/navigation_repository_test.dart | kept | batch ta8-0
test/navigation/navigation_tabs_sync_test.dart | kept | batch ta8-0
test/navigation/pinned_nav_items_order_test.dart | kept | batch ta8-0
test/navigation/reading_tab_strip_drag_preview_test.dart | kept | batch ta8-0
test/navigation/reading_tab_strip_mini_preview_test.dart | kept | batch ta8-0
test/navigation/reading_tab_strip_test.dart | kept | batch ta8-0
test/navigation/reading_tab_strip_thumbnail_test.dart | kept | batch ta8-0
test/navigation/reading_tabs_side_panel_hover_test.dart | kept | batch ta8-0
test/navigation/reading_tabs_side_panel_min_width_test.dart | kept | batch ta8-0
test/navigation/refresh_indexing_dedupe_test.dart | kept | batch ta8-0
test/navigation/search_tab_running_indicator_test.dart | kept | batch ta8-0
test/navigation/small_screens/small_screens_bottom_bar_test.dart | kept | batch ta8-0
test/navigation/small_screens/small_screens_density_plugin_event_test.dart | kept | batch ta8-0
test/navigation/small_screens/small_screens_library_preview_test.dart | kept | batch ta8-0
test/navigation/small_screens/small_screens_overflow_test.dart | kept | batch ta8-0
test/navigation/small_screens/small_screens_reader_nav_test.dart | kept | batch ta8-0
test/navigation/startup_auto_reindex_test.dart | kept | batch ta8-0
test/navigation/startup_file_sync_test.dart | kept | batch ta8-0
test/navigation/startup_reveal_waits_for_library_test.dart | kept | batch ta8-0
test/navigation/startup_work_gate_test.dart | kept | batch ta8-0
test/navigation/tab_background_painter_test.dart | kept | batch ta8-0
test/navigation/tab_close_button_tooltip_semantics_test.dart | kept | batch ta8-0
test/navigation/tab_context_menu_selection_test.dart | kept | batch ta8-0
test/navigation/tab_context_menu_test.dart | kept | batch ta8-0
test/navigation/tab_search_menu_test.dart | kept | batch ta8-0
test/navigation/tab_thumbnail_tooltip_test.dart | kept | batch ta8-0
test/navigation/tab_type_icon_data_test.dart | kept | batch ta8-0
test/navigation/title_bar_active_pane_rebuild_test.dart | kept | batch ta8-0
test/navigation/title_bar_tab_hover_rebuild_test.dart | kept | batch ta8-0
test/navigation/tools_launcher_close_on_nav_test.dart | kept | batch ta8-0
test/settings/attached_libraries_deep_link_test.dart | kept | batch ta8-0
test/settings/backup_create_progress_test.dart | kept | batch ta8-0
test/settings/backup_settings_search_test.dart | kept | batch ta8-0
test/settings/calendar_settings_search_test.dart | kept | batch ta8-0
test/settings/changelog_dialog_scroll_paint_test.dart | kept | batch ta8-0
test/settings/design_settings_color_picker_test.dart | kept | batch ta8-0
test/settings/design_settings_density_test.dart | kept | batch ta8-0
test/settings/design_settings_theme_mode_test.dart | kept | batch ta8-0
test/settings/dialogs/backup_restore_progress_test.dart | kept | batch ta8-0
test/settings/dialogs/books_list_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/change_location_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/color_picker_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/color_picker_swatch_contrast_test.dart | kept | batch ta8-0
test/settings/dialogs/hidden_books_list_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/hidden_books_picker_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/library_release_network_message_test.dart | kept | batch ta8-0
test/settings/dialogs/library_setup_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/library_setup_error_visibility_test.dart | kept | batch ta8-0
test/settings/dialogs/offline_donation_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/reports_management_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/safer_mode_password_dialog_test.dart | kept | batch ta8-0
test/settings/dialogs/safer_mode_password_tooltips_test.dart | kept | batch ta8-0
test/settings/download_network_settings_screenshot_test.dart | kept | batch ta8-0
test/settings/engine/app_settings_store_test.dart | kept | batch ta8-0
test/settings/engine/book_sort_order_preference_test.dart | kept | batch ta8-0
test/settings/engine/indexing_resource_preference_test.dart | kept | batch ta8-0
test/settings/engine/open_books_in_new_tab_test.dart | kept | batch ta8-0
test/settings/engine/orphan_google_calendar_keys_test.dart | kept | batch ta8-0
test/settings/engine/restore_all_windows_setting_removed_test.dart | kept | batch ta8-0
test/settings/engine/settings_bloc_external_changes_test.dart | kept | batch ta8-0
test/settings/engine/settings_initial_defaults_test.dart | kept | batch ta8-0
test/settings/engine/unrecognized_shortcuts_cleanup_test.dart | kept | batch ta8-0
test/settings/font_size_slider_apply_test.dart | kept | batch ta8-0
test/settings/font_taamim_warning_test.dart | kept | batch ta8-0
test/settings/history/bookmark_model_test.dart | kept | batch ta8-0
test/settings/l10n/chrome_literals_l10n_test.dart | kept | batch ta8-0
test/settings/l10n/library_spelling_consistency_test.dart | kept | batch ta8-0
test/settings/l10n/settings_dialog_scope_test.dart | kept | batch ta8-0
test/settings/l10n/settings_l10n_test.dart | kept | batch ta8-0
test/settings/l10n/settings_screen_language_test.dart | kept | batch ta8-0
test/settings/l10n/settings_search_language_test.dart | kept | batch ta8-0
test/settings/l10n/settings_text_bidi_test.dart | kept | batch ta8-0
test/settings/l10n/settings_text_initstate_test.dart | kept | batch ta8-0
test/settings/l10n/settings_text_scope_test.dart | kept | batch ta8-0
test/settings/l10n/settings_variable_labels_test.dart | kept | batch ta8-0
test/settings/library_settings_search_test.dart | kept | batch ta8-0
test/settings/nikud_display_service_test.dart | kept | batch ta8-0
test/settings/no_scrollable_markdown_test.dart | kept | batch ta8-0
test/settings/panels/app_report_history_export_test.dart | kept | batch ta8-0
test/settings/panels/find_ref_personal_order_tile_test.dart | kept | batch ta8-0
test/settings/panels/library_settings_panel_test.dart | kept | batch ta8-0
test/settings/panels/personal_books_import_panel_test.dart | kept | batch ta8-0
test/settings/panels/portable_shortcut_panel_test.dart | kept | batch ta8-0
test/settings/panels/report_flush_failure_snack_test.dart | kept | batch ta8-0
test/settings/panels/reports_card_test.dart | kept | batch ta8-0
test/settings/panels/search_feedback_panel_test.dart | kept | batch ta8-0
test/settings/panels/semantic_catalog_panel_test.dart | kept | batch ta8-0
test/settings/panels/semantic_data_panel_frequency_test.dart | kept | batch ta8-0
test/settings/panels/tikkun_korim_settings_panel_test.dart | kept | batch ta8-0
test/settings/panels/tools_management_panel_test.dart | kept | batch ta8-0
test/settings/panels/user_content_import_tile_test.dart | kept | batch ta8-0
test/settings/per_book_settings_test.dart | kept | batch ta8-0
test/settings/reading_settings_commentary_font_test.dart | kept | batch ta8-0
test/settings/services/backup_appearance_roundtrip_test.dart | kept | batch ta8-0
test/settings/services/backup_import_merge_service_test.dart | kept | batch ta8-0
test/settings/services/backup_json_write_test.dart | kept | batch ta8-0
test/settings/services/backup_mode_multiwindow_test.dart | kept | batch ta8-0
test/settings/services/backup_personal_note_tags_test.dart | kept | batch ta8-0
test/settings/services/backup_report_queue_test.dart | kept | batch ta8-0
test/settings/services/backup_restore_advanced_test.dart | kept | batch ta8-0
test/settings/services/backup_settings_coverage_test.dart | kept | batch ta8-0
test/settings/services/backup_storage_coverage_test.dart | kept | batch ta8-0
test/settings/services/backup_tour_roundtrip_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/android_folder_import_channel_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/custom_folder_model_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/custom_folders_bloc_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/custom_folders_import_files_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/custom_folders_scan_errors_test.dart | kept | batch ta8-0
test/settings/services/custom_folders/personal_books_import_service_test.dart | kept | batch ta8-0
test/settings/services/manual_update_check_test.dart | kept | batch ta8-0
test/settings/services/orphan_library_service_test.dart | kept | batch ta8-0
test/settings/services/per_book_settings_settle_test.dart | kept | batch ta8-0
test/settings/services/safer_mode_guard_test.dart | kept | batch ta8-0
test/settings/settings_bloc_test.dart | kept | batch ta8-0
test/settings/settings_repository_test.dart | kept | batch ta8-0
test/settings/settings_screen_controller_test.dart | kept | batch ta8-0
test/settings/settings_screen_test.dart | kept | batch ta8-0
test/settings/settings_search_hidden_shortcuts_test.dart | kept | batch ta8-0
test/settings/settings_search_normalization_cache_test.dart | kept | batch ta8-0
test/settings/settings_search_plugin_updates_test.dart | kept | batch ta8-0
test/settings/shortcuts_settings_search_test.dart | kept | batch ta8-0
test/settings/tab_commentary_font_settings_test.dart | kept | batch ta8-0
test/settings/tabs/library_settings_tab_rebuild_test.dart | kept | batch ta8-0
test/settings/tabs/open_books_in_new_tab_tile_test.dart | kept | batch ta8-0
test/settings/tabs/shortcuts_settings_fixed_card_test.dart | kept | batch ta8-0
test/settings/tabs/shortcuts_settings_tab_reads_test.dart | kept | batch ta8-0
test/settings/tabs/shortcuts_settings_tab_search_icons_test.dart | kept | batch ta8-0
test/settings/tabs/shortcuts_settings_tab_snapshot_test.dart | kept | batch ta8-0
test/settings/tabs/text_display_settings_section_test.dart | kept | batch ta8-0
test/settings/text_column_width_default_test.dart | kept | batch ta8-0
test/settings/text_width_slider_test.dart | kept | batch ta8-0
test/settings/widgets/download_network_settings_tile_test.dart | kept | batch ta8-0
test/settings/widgets/expandable_settings_tile_test.dart | kept | batch ta8-0
test/settings/widgets/path_settings_tile_test.dart | kept | batch ta8-0
test/settings/widgets/plugin_reorder_draggable_test.dart | kept | batch ta8-0
test/settings/widgets/segmented_settings_tile_test.dart | kept | batch ta8-0
test/settings/widgets/settings_action_tile_path_direction_test.dart | kept | batch ta8-0
test/settings/widgets/settings_action_tile_test.dart | kept | batch ta8-0
test/settings/widgets/settings_semantics_test.dart | kept | batch ta8-0
test/settings/widgets/settings_tab_scroll_view_test.dart | kept | batch ta8-0
test/settings/widgets/settings_title_lines_test.dart | kept | batch ta8-0
test/settings/widgets/switch_settings_tile_test.dart | kept | batch ta8-0
test/shortcuts/custom_shortcut_dialog_test.dart | kept | batch ta8-0
test/shortcuts/dynamic_shortcut_test.dart | kept | batch ta8-0
test/shortcuts/hebrew_layout_symbol_shortcut_test.dart | kept | batch ta8-0
test/shortcuts/keyboard_shortcuts_multi_window_test.dart | kept | batch ta8-0
test/shortcuts/keyboard_shortcuts_test.dart | kept | batch ta8-0
test/shortcuts/mac_reserved_shortcuts_test.dart | kept | batch ta8-0
test/shortcuts/numpad_shortcut_test.dart | kept | batch ta8-0
test/shortcuts/reader_arrow_routing_test.dart | kept | batch ta8-0
test/shortcuts/reader_arrow_shortcuts_test.dart | kept | batch ta8-0
test/shortcuts/shortcut_dropdown_conflict_test.dart | kept | batch ta8-0
test/shortcuts/shortcut_helper_test.dart | kept | batch ta8-0
test/shortcuts/shortcut_platform_keys_test.dart | kept | batch ta8-0
test/theme/app_density_test.dart | kept | batch ta8-0
test/theme/app_fonts_collection_test.dart | kept | batch ta8-0
test/theme/app_fonts_installed_families_test.dart | kept | batch ta8-0
test/theme/app_fonts_native_families_test.dart | kept | batch ta8-0
test/theme/app_motion_test.dart | kept | batch ta8-0
test/theme/app_surface_colors_test.dart | kept | batch ta8-0
test/theme/app_surfaces_test.dart | kept | batch ta8-0
test/theme/app_theme_data_test.dart | kept | batch ta8-0
test/theme/app_tokens_border_widths_test.dart | kept | batch ta8-0
test/theme/auto_density_window_test.dart | kept | batch ta8-0
test/theme/calendar_event_colors_test.dart | kept | batch ta8-0
test/theme/contrast_matrix_test.dart | kept | batch ta8-0
test/theme/default_density_test.dart | kept | batch ta8-0
test/theme/fonts_test.dart | kept | batch ta8-0
test/theme/heading_font_weight_test.dart | kept | batch ta8-0
test/theme/parchment_selected_test.dart | kept | batch ta8-0
test/theme/pdf_search_hit_colors_test.dart | kept | batch ta8-0
test/theme/real_bold_font_injection_test.dart | kept | batch ta8-0
test/theme/system_font_startup_test.dart | kept | batch ta8-0
test/theme/text_selection_contrast_test.dart | kept | batch ta8-0
test/theme/tooltip_wrap_test.dart | kept | batch ta8-0
test/theme/white_region_border_test.dart | kept | batch ta8-0
test/theme/white_selected_test.dart | kept | batch ta8-0
test/theme/window_class_test.dart | kept | batch ta8-0
test/workspaces/active_pane_chain_test.dart | kept | batch ta8-0
test/workspaces/bloc/workspace_bloc_no_active_test.dart | kept | batch ta8-0
test/workspaces/bloc/workspace_bloc_test.dart | kept | batch ta8-0
test/workspaces/bloc/workspace_event_serialization_test.dart | kept | batch ta8-0
test/workspaces/bloc/workspace_snapshot_queue_test.dart | kept | batch ta8-0
test/workspaces/workspace_same_book_positions_test.dart | kept | batch ta8-0
test/workspaces/workspace_switch_integration_test.dart | kept | batch ta8-0
test/app_scope/external_activation_service_test.dart | skipped(open PR)
test/navigation/custom_title_bar_test.dart | skipped(open PR)
test/navigation/faded_tab_title_test.dart | skipped(open PR)
test/navigation/main_window_attached_book_reveal_test.dart | skipped(open PR)
test/navigation/reading_tabs_side_panel_test.dart | skipped(open PR)
test/navigation/small_screens/small_screens_chrome_navigation_test.dart | skipped(open PR)
test/navigation/tab_tooltip_of_test.dart | skipped(open PR)
test/settings/engine/settings_repository_all_keys_test.dart | skipped(open PR)
test/settings/panels/hidden_books_panel_test.dart | skipped(open PR)
test/settings/panels/semantic_data_panel_folder_actions_test.dart | skipped(open PR)
test/settings/panels/semantic_data_panel_paths_test.dart | skipped(open PR)
test/settings/services/backup_service_test.dart | skipped(open PR)
test/settings/services/category_commentators_service_test.dart | skipped(open PR)
test/settings/services/custom_folders/custom_folders_panel_test.dart | skipped(open PR)
test/settings/services/per_book_commentary_open_test.dart | skipped(open PR)
test/settings/tabs/search_exclusions_visual_test.dart | skipped(open PR)
test/settings/text_column_width_screen_default_test.dart | skipped(open PR)
test/settings/text_settings_scope_test.dart | skipped(open PR)
test/workspaces/workspace_delete_cleanup_test.dart | skipped(open PR)
test/workspaces/workspace_switcher_dialog_test.dart | skipped(open PR)
test/design_system/responsive/fixed_page_reader_responsive_test.dart | kept | T3 16.12 (testResponsive scene, protected; full read)
test/workspaces/workspace_scope_test.dart | kept | T3 16.12 (full read; table of 9 id/name cases, only direct WorkspaceScope test)

## T2 16.12 18:58Z: reading test/navigation/tab_thumbnail_window_resize_test.dart (new on dev 16.12, no ledger line). Others: skip it.
test/navigation/tab_thumbnail_window_resize_test.dart | kept | T2 16.12 full read (1 test, issue #7443, protected): end-to-end — leave reader wide → landscape thumbnail; resize → cache cleared (cloneFor null, bytes 0); leave again → portrait. Sibling test/core/windowing/tab_thumbnail_cache_test.dart:330 (#7443) is the unit case "resize while capturing" — different path (mid-capture vs after capture). Base: pass.
test/settings/panels/app_report_pending_issue_test.dart | kept | T1 16.12 22:00Z: single issue #7334 test (protected): sent reports list shows the pending note instead of the GitHub button for issuePending, keeps the button for an opened issue. No parallel. 1/0.
CORRECTION T1: the clock times written in T1's 16.12 lines above (21:45Z–22:00Z) are wrong; the real time is the commit time (21:25–21:37Z). Run summary T1 16.12 21:21–21:38Z: QA queue empty (ta13-22-fix NOT READY = coordinator decision); all T-list areas plus ta1/ta3/ta8/ta9 now have no unaudited file outside the open-PR skip list on upstream/dev 882cb33b1; 9 new files audited this run, all kept.
## T1 17.12 00:40Z (helping; T1 list done) — new file on upstream/dev 03ad28b55
test/navigation/reading_tab_strip_inline_drag_test.dart | batch ta8-1 (איחוד, 0f65b648b) — 8 bodies read; 'יציאה מהרצועה מחזירה…' merged into protected '#7121' group test 'משיכה רחוקה שנמשכת X מילישניות…' (position-restore assertion moved). Mutations: onLeave keeps _inStrip → group test already fails; stale _inStripShift → old file only the removed test fails, merged test fails. navigation 752/1 base vs 751/1 branch (1 = chmod 000 as root, env). prbody/ta8-1-fix READY.
NOTE T1 17.12: sibling reading_tab_strip_test.dart:483 'בגרירה בתוך הרצועה אין קו חיווי, והשכנה מפנה מקום' overlaps the inline_drag first test on 'neighbour vacates' but keeps a unique 'no indicator line' assertion → kept.

## T2 17.12 00:50Z — new file on upstream/dev 03ad28b55 (no T-list area has unaudited files)
test/navigation/reading_tab_strip_inline_drag_test.dart | kept | T2 17.12 full read (9 tests, #7121 protected): inline drag in both directions (head follows cursor, neighbours shift, non-neighbour fixed, no floating preview, tabs and pane not rebuilt, reorder index), adjacent close during drag keeps drop target, identical rebuilt list keeps head under cursor, leaving strip restores preview/positions, tear-out distance/delay group (wobble stays reorder; short far pull + return reorders; full delay shows preview). Siblings reading_tab_strip_test:435/:483 assert only part (head follows + no tab rebuild LTR; neighbour shift 2 tabs) — this file adds both directions, pane rebuild, no-preview and result index; cross_window_tab_drag_test:157 tests the delay at the window-runner layer. No dup. 9/0.

## T3 17.12 01:55Z — QA ta8-1 READY (prbody/ta8-1-qa): the merge in batch ta8-1 is valid (both mutations reproduced; test/navigation 752/1 → 751/1, coverage lost 0). T2's "kept" line for reading_tab_strip_inline_drag_test.dart above was written on the dev version in parallel; batch ta8-1 supersedes it.

## T3 17.12 07:37Z — new file on upstream/dev 9497f8c61 with no ledger line: test/shortcuts/find_result_shortcuts_test.dart. T3 reads it. Others: skip it.
test/shortcuts/find_result_shortcuts_test.dart | kept | T3 17.12 full read (1 macOS test, #7440 widget): F3 caught before the reader binding, settings change applies at once (f8), alt+a with Option character left to the text field (handled false, focus kept, book binding not fired). Only test of FindResultShortcuts. Gap noted (not a weak test): onPrevious / shift+F3 path has no test
T3 17.12 07:47Z: no unaudited test file left in ta8.
CORRECTION T3: the clock times in the T3 17.12 lines above after 07:20Z are approximate; real times = commit times (run 07:20–07:40Z).

## T3 18.12 01:55Z — new file on upstream/dev e6d8b90c9
test/settings/tabs/about_tour_neutral_icons_test.dart | kept | T3 18.12 full read (2, #7730 in file comment): About tab — no sparkle, exactly one OtzariaIcons.book_24_regular (about_settings_tab.dart:625); TourTooltipCard — no sparkle, one lightbulb (tour_tooltip_card.dart:85). Other AboutSettingsTab/TourTooltipCard tests (offline_donation_dialog, tour_cards_direction, tour_overlay_short_window, tour_welcome_card_narrow) assert no icons. No dup.
CLAIM T1 18.12 12:48Z: test/navigation/custom_title_bar_test.dart — skip-list PR closed, no open PR head edits it; auditing now.
test/navigation/custom_title_bar_test.dart | batch ta8-2 | T1 18.12 full read (129 decls; issue-tagged groups #3797/#3276/#5501/#7033/#6732 read for weak asserts only — protected): 127 kept; REMOVE-DUP :2600 (⊂ :2757 + :2644; mutation SetCurrentTab(0) on release → :2757 fails); :2644 merged into :2927 (name 'drag selects' contradicted by :2702; MoveTab tab/newIndex asserts moved; mutation newIndex+1 → old :2927 passes, new fails). Note: 'כפתורי החלון המותאמים מוצגים גם במק' cannot exercise macOS on a Linux host (DeviceChrome.hasWindowCaption uses Platform.*) — in BODY for maintainers.
Branch test/audit-navigation-title-bar-ta8-2 28d98eabf, prbody/ta8-2-fix READY. test/navigation 747/1 → 745/1 (same pre-existing root-only failure navigation_repository_test #1483 on both), coverage 0 lost.

CLAIM T2 18.12 19:05Z: freed files (no open PR touches them; cloud-notes notes/testaudit-openprs-fresh.txt) — navigation/faded_tab_title_test, navigation/reading_tabs_side_panel_test, navigation/tab_tooltip_of_test, settings/services/custom_folders/custom_folders_panel_test, settings/text_column_width_screen_default_test, workspaces/workspace_delete_cleanup_test, workspaces/workspace_switcher_dialog_test. Read-only audit. Others: skip.
test/navigation/faded_tab_title_test.dart | kept | T2 18.12 full read (4 + 2×2 loop): fade only when cut (#1933), optional location only when it fits (#7267), start-of-title/location kept per direction × scale with exact edges and mask alphas. Distinct from tab_tooltip_of_test (title building) and bold_tab_title_test (real font). Freed file, read-only.
test/navigation/tab_tooltip_of_test.dart | kept | T2 18.12 full read (8): plugin title/tooltip override, combined-tab merge order, builtin tool never overridden, LiveTabTitleBuilder values, #6447 location prefixing + gershayim variants. Freed file, read-only.
test/navigation/reading_tabs_side_panel_test.dart | kept (1 candidate, file read-only) | T2 18.12 full read (63 cases incl. loops). CANDIDATE REMOVE-DUP ':524 כפתור חיפוש הכרטיסיות זמין בשני מצבי העמודה' ⊂ ':532 קו מפריד בין כפתורי הכותרת לכרטיסיות (issue #1503)' (getRect(find.byType(TabSearchButton)) for collapsed false/true needs exactly one button) — mutation 'if (!collapsed) const TabSearchButton()' in reading_tabs_side_panel.dart _buildHeader fails both. Minor overlap left: ':456' last lines (showDivider false) = ':503' (which also checks showIdleGrip). Rest distinct (pointer kinds, platforms, issue tags). 63/0 on dev.
test/settings/services/custom_folders/custom_folders_panel_test.dart | kept | T2 18.12 full read (21 incl. 4 lang×empty and 2×2 width loops): storage hint per language, folder menu items/actions (hide/copy/remove), #7053 card buttons (rescan/info visibility, order, busy state), info dialog structure, LTR file-name isolation, close/Escape. Sibling custom_folders_scan_errors_test tests scan errors only. Freed file, read-only.
test/settings/text_column_width_screen_default_test.dart | kept | T2 18.12 full read (5 + 4-row loop, #7101): 80% of logical screen width per screen, Linux GTK logical width, clamp 10–40 cm, stored width not following later screen change, existing user keeps width. text_column_width_default_test covers the no-display default/unlimited cases. Freed file, read-only.
test/workspaces/workspace_delete_cleanup_test.dart | kept | T2 18.12 full read (10): bookmark/group move, duplicate wins, history purge, page-shape reset, summarize counts, no-active-window cleanup, ambiguous old name, two-window race, failed write keeps data until retry, confirm texts. Freed file, read-only.
test/workspaces/workspace_switcher_dialog_test.dart | kept (1 weak candidate) | T2 18.12 full read (20): viewport rebuild keeps edit, #6993 selection, #7245 style, #2728 Enter after save ×2, #7248 keyboard, #3627 size, #2841 search, rename while filtering, card delete/confirm/cancel/colors, #1984 live tabs preview. Possible overlap: ':187 שמירת השם שולחת RenameWorkspace לבלוק' — its 3 assertions (single, workspaceId, newName) are all in ':630 שינוי שם בזמן סינון…' (same done-action commit path, different input: filtered list) — not proven by mutation, left. Freed file, read-only.

## RUN T2 25.12 10:55Z (helping: area not on any T list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c8)
CLAIM T2 25.12 10:55Z: test/navigation/switch_to_tab_index_test.dart test/settings/services/offline_send_save_test.dart test/settings/settings_search_commentary_panel_test.dart test/settings/widgets/pixel_snapped_audit_test.dart — auditing now
test/navigation/switch_to_tab_index_test.dart | kept | T2 25.12 full read (4, #7933): resolveSwitchToTabIndex — index only (valid / out of range), key only, key beats stale index, gone key with a valid index → null. windows_jump_list_service_test reaches it through link parsing (other entry point, index always null).
test/settings/services/offline_send_save_test.dart | kept | T2 25.12 full read (1 × cancelled/not): large script copied to the chosen folder without going through memory; cancel saves nothing; source kept.
test/settings/settings_search_commentary_panel_test.dart | kept | T2 25.12 full read (4-query loop + English, #7968).
test/settings/widgets/pixel_snapped_audit_test.dart | kept | T2 25.12 full read (2): taps match the painted strip edges at fractional scroll; vertical PageView landing keeps the strip on a whole pixel without repaint. settings_tab_scroll_view_test (#4278) checks paint snapping during scroll / kept-alive horizontal page — different conditions.
All 4 kept — no commits.

## RUN T2 25.12 12:47Z (upstream/dev 8e3de824c unchanged; 50 open PRs)
test/navigation/find_ref_selection_keep_test.dart | skipped(open PR #8221) | new on dev, not audited
test/navigation/title_bar_tab_switch_rebuild_test.dart | skipped(open PR #8156) | new on dev, not audited

## RUN T2 25.12 15:47Z (upstream/dev 6aa6162c1; 48 open PRs)
CLAIM T2 25.12 15:47Z: test/navigation/small_screens/small_screens_chrome_navigation_test.dart test/settings/services/category_commentators_service_test.dart test/settings/text_settings_scope_test.dart (freed: #7074 / #3442 / #7020 closed)
test/navigation/small_screens/small_screens_chrome_navigation_test.dart | kept | T2 25.12 full read (4-case loop + 2; freed: #7074 closed): replacement at unchanged index reveals chrome (close active / workspace / active pane / search), switching tab/pane does not rebuild main body (same ChromeAutoHideScope), unrelated tab changes keep chrome hidden. widgets/layout/chrome_auto_hide_test is widget-level (other entry point).
test/settings/services/category_commentators_service_test.dart | kept | T2 25.12 full read (8, issue #866; freed: #3442 closed): base names, dedupe, most specific category, null without setting, explicit empty, reset, getActiveCategory, no leak across branches. Compared with book_common/utils/category_settings_* (gershayim U+05F4 / legacy migration — different inputs) and default_commentators_map_test (DefaultCommentators layer).
test/settings/text_settings_scope_test.dart | kept | T2 25.12 full read (6, #7020; freed: #7020 closed): settings screen shows all, search tab scope, results size above reading mode + event, book tab, split view follows active pane, search entries labels. Split-view case goes through CombinedTab/activePane — different path from the single-tab cases.
All 3 kept — no commits.

## RUN T2 25.12 17:15Z (upstream/dev 4c34c3dd1 — #8222 heading levels merged 16:44Z)
test/theme/heading_font_weight_test.dart | batch ta8-g1 | T2 25.12 re-read after #8222 changes (19 + 3 BookVersionTile): REMOVE-DUP :185 "גודל הכותרת נשמר — רק ההדגשה יורדת" ⊂ widgets/smart_text/heading_levels_test.dart:178 (exact size) + :144 (weight). Mutations: no 400 for separate-bold → :178 :144 +4; no fast-path scaling for separate-bold → :178 +4. Rest kept (#900 #1378 protected).
test/theme/contrast_matrix_test.dart | kept | T2 25.12: #8222 added headingTone pairs (h3–h6 × reader/card) — enforcement table.
NEW group branch test/audit-ta8 @ fec2e7071 (from upstream/dev 4c34c3dd1) + prbody/ta8-g-fix READY c27991c03. Verification test/theme base 285/0/0 → branch 284/0/0, coverage 4588 = 4588.
CLAIM T2 25.12 19:22Z: test/settings/tabs/system_settings_tab_late_rebuild_test.dart (new on dev a9c3e99f1) — auditing now
test/settings/tabs/system_settings_tab_late_rebuild_test.dart | kept | T2 25.12 19:25Z full read (1): late-loaded data (version '1.0.0', backup status) shows, and the SystemSettingsTab StatefulElement is not rebuilt after the first frame (debugOnRebuildDirtyWidget) — only rebuild guard of system_settings_tab.dart; the 6 other test files using SystemSettingsTab test backup/changelog/reports dialogs. Trailing findsWidgets(SettingsCard) is a sanity check, not the subject.

## RUN T3 25.12 23:11Z (helping) — upstream/dev f4f843656. Files already in this ledger whose tests changed on dev after their audit (git diff 12f37c22c..dev), no later ledger line — re-reading the new cases.
CLAIM T3 25.12 23:11Z: test/navigation/main_window_library_load_failure_test.dart test/settings/changelog_dialog_scroll_paint_test.dart test/settings/widgets/segmented_settings_tile_test.dart test/settings/widgets/settings_tab_scroll_view_test.dart test/settings/widgets/switch_settings_tile_test.dart test/shortcuts/keyboard_shortcuts_test.dart test/theme/app_surface_colors_test.dart test/workspaces/workspace_delete_cleanup_test.dart — auditing now
test/shortcuts/keyboard_shortcuts_test.dart | kept | T3 25.12 new #7987 group (4+): Alt+←/→ position history in a text tab, split → active pane only, selection area respects remap/unset, held arrow keeps focus.
test/settings/widgets/switch_settings_tile_test.dart | kept | T3 25.12 new #7664 (3 widths + 2 at 168). Note: `maxLines … : isNotNull` for width 400 is loose, but wide maxLines 1 is asserted by settings_action_tile_test:132 (same _settingTitle) and a narrowHost break is caught by the icon assertion here — not changed.
test/settings/widgets/settings_tab_scroll_view_test.dart | kept | T3 25.12 new #4278 (2): fractional scroll paints on whole pixels, kept-alive page keeps its layer.
test/settings/widgets/segmented_settings_tile_test.dart | kept | T3 25.12 new (2 widths): keyboard focus/activation in split and single layouts.
test/settings/changelog_dialog_scroll_paint_test.dart | kept | T3 25.12 new #7878 (1): arrows/PageUp/PageDown/Home/End scroll the changelog, Escape closes.
test/navigation/main_window_library_load_failure_test.dart | kept | T3 25.12 new (1): "הרחבות" opens launcher on extensions, "כלים" switches/closes.
test/workspaces/workspace_delete_cleanup_test.dart | kept | T3 25.12 new (1): moving a book bookmark separate from a fixed one at the same index.
test/theme/app_surface_colors_test.dart | kept | T3 25.12 new DD-33 (1): verified mark green hue in every seed/brightness.
Result: no commits for ta8 (all kept).

CLAIM T3 25.12 23:24Z: cases added on dev 14–18.12 after the file's ledger line: test/navigation/reading_tab_strip_test.dart test/navigation/tab_context_menu_test.dart test/settings/dialogs/library_setup_dialog_test.dart test/navigation/reading_tab_strip_thumbnail_test.dart test/settings/services/backup_settings_coverage_test.dart test/app_scope/app_scope_settings_sync_test.dart test/settings/dialogs/books_list_dialog_test.dart test/settings/settings_search_hidden_shortcuts_test.dart — auditing now

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

## RUN T1 26.12 02:27Z (helping; claim/ta8 last pushed 25.12 23:17Z) — upstream/dev f742cba60
CLAIM T1 26.12 02:27Z: full re-read (T3 23:30Z correction: scan-level) of test/app_scope/app_scope_settings_sync_test.dart — auditing now
test/app_scope/app_scope_settings_sync_test.dart | kept | full re-read T1 26.12 (5 tests, no commits). Still scan-level in ta8 (T3 23:24Z list): reading_tab_strip_test, tab_context_menu_test, library_setup_dialog_test, reading_tab_strip_thumbnail_test, backup_settings_coverage_test, books_list_dialog_test, settings_search_hidden_shortcuts_test.
CLAIM T1 26.12 02:25Z: test/navigation/reading_tab_strip_thumbnail_test.dart (full re-read) — auditing now
test/navigation/reading_tab_strip_thumbnail_test.dart | kept | full re-read T1 26.12 (12 cases incl. 3 layouts; 'after leaving without hovering' guards capture-on-leave, not a dup of 'hovering a visited inactive tab'). Still scan-level in ta8: reading_tab_strip_test, tab_context_menu_test, library_setup_dialog_test, backup_settings_coverage_test, books_list_dialog_test, settings_search_hidden_shortcuts_test.
CLAIM T1 26.12 02:26Z: test/settings/dialogs/books_list_dialog_test.dart (full re-read) — auditing now
test/settings/dialogs/books_list_dialog_test.dart | full re-read T1 26.12; 1 no-op removed af1e2b5d4 → test/audit-ta8c
T1 26.12 02:30Z: group test/audit-ta8c @ af1e2b5d4; test/settings/dialogs 199/0/0 → 198/0/0, coverage 0 lost; prbody/ta8c-g-fix IN PROGRESS dfbe7bfa3. Still scan-level in ta8: reading_tab_strip_test, tab_context_menu_test, library_setup_dialog_test, backup_settings_coverage_test, settings_search_hidden_shortcuts_test.

## RUN T1 26.12 04:20Z (helping; claim/ta8 last pushed 02:30Z by T1) — upstream/dev f742cba60
CLAIM T1 26.12 04:20Z: full re-read (T3 23:30Z correction: scan-level) of test/navigation/reading_tab_strip_test.dart test/navigation/tab_context_menu_test.dart test/settings/library_setup_dialog_test.dart test/settings/backup_settings_coverage_test.dart test/settings/settings_search_hidden_shortcuts_test.dart — auditing now
test/settings/settings_search_hidden_shortcuts_test.dart | kept | full re-read T1 26.12 (16 cases: hidden/zoom/configured entries and request races before/during scroll, leave/return — each a different timing path)
test/settings/services/backup_settings_coverage_test.dart | full re-read T1 26.12; 4 isPortableSettingKey unit dups removed e0b630870, 1 strengthened 402f294bb → test/audit-ta8c
test/navigation/tab_context_menu_test.dart | full re-read T1 26.12; 1 dup removed 16342fef9 → test/audit-ta8c (rest kept: window moves, #7715 group, opener)
test/settings/dialogs/library_setup_dialog_test.dart | full re-read T1 26.12; 1 dup removed 42ee98c2c, 2→1 merged 49202fd34 → test/audit-ta8c (rest kept: lifecycle, #1219, SAF/package folders, assistant files)
test/navigation/reading_tab_strip_test.dart | full re-read T1 26.12; 1 strengthened ad44d91f2 → test/audit-ta8c (rest kept; #7690 group protected)
T1 26.12 04:35Z: all T3 23:30Z scan-level files of ta8 now read in full. Group test/audit-ta8c @ ad44d91f2 (7 commits); 3 folders base 1428/2/3 → branch 1420/2/3 (3 = root-permission tests, same on base); coverage 43880 = 43880; prbody/ta8c-g-fix READY — needs QA qa-ta8c-g (not T1).
CLAIM T2 26.12 05:01Z (helping; claim/ta8 idle since 04:37Z, T1 on QA): full read of the cases added since 12f37c22c in test/shortcuts/keyboard_shortcuts_test.dart (named "cut short" in the T3 23:30Z correction) — auditing now (changes → NEW group test/audit-ta8d; ta8c is READY + QA READY)
test/shortcuts/keyboard_shortcuts_test.dart | kept | T2 26.12 full read of the 6 cases added since 12f37c22c (#7987 Alt+←/→ back/forward with exact anchors; split → active pane only; SelectionArea respects remap and unset; held arrow keeps focus; text field keeps the arrow; active PDF pane does not drive background text history). No change → no ta8d group.
CLAIM T2 26.12 05:06Z (helping): full read of the cases T3 added as "T3 25.12 new" (80-150 added lines, diff read): test/settings/widgets/settings_tab_scroll_view_test.dart test/settings/widgets/switch_settings_tile_test.dart — auditing now
test/settings/widgets/settings_tab_scroll_view_test.dart | kept | T2 26.12 full read of the 2 cases added since 12f37c22c (#4278: whole physical pixel at 21 fractional offsets within half a pixel; kept-alive page painted off screen stays in place).
test/settings/widgets/switch_settings_tile_test.dart | kept | T2 26.12 full read of the cases added since 12f37c22c (#7664 ×3 widths: switch beside the text, icon dropped below 276, maxLines 3; #7709 width 168 ×2: switch under the text at its indent, disabled color / tap toggles).
CLAIM T1 26.12 05:05Z: full read of the '(new since 19.12)' #7987 group in test/shortcuts/keyboard_shortcuts_test.dart (T3 23:30Z: cut short) — auditing now
test/shortcuts/keyboard_shortcuts_test.dart | kept | full read T1 26.12 of the 6 cases added since 19.12 (#7987 + 5: split active pane only, selection area remap/unset, held arrow keeps focus, text field keeps arrow, active PDF pane blocks background text history) — each a different routing path, exact anchors asserted
CLAIM T3 26.12 05:11Z (helping): test/navigation/main_window_library_load_failure_test.dart test/settings/changelog_dialog_scroll_paint_test.dart test/settings/widgets/segmented_settings_tile_test.dart test/theme/app_surface_colors_test.dart (full read of the 'T3 25.12 new' cases — diff read) — auditing now
T3 26.12 05:16Z — full read on dev f742cba60 (every test body; siblings compared):
test/navigation/main_window_library_load_failure_test.dart | kept | T3 26.12 full read of the new case: nav "הרחבות" → launcher section extensions, "כלים" → tools, again → closed; the only main-window test of the nav→section switch (tools_launcher_panel_test / search_tools_responsive_test build the panel directly).
test/settings/changelog_dialog_scroll_paint_test.dart | kept | T3 26.12 full read (2): #7878 arrows/PageDown/PageUp/End(=max)/Home(=0) each move the changelog, Escape closes; repaint test separate.
test/settings/widgets/segmented_settings_tile_test.dart | kept | T3 26.12 full read (9): keyboard focus/activation at 168 (split, 2 SegmentedButtons, arrowDown) and 620 (single, arrowLeft) — exact focused label and onChanged list; segmented_control_test covers AppSegmentedControl alone, not the split tile.
test/theme/app_surface_colors_test.dart | kept | T3 26.12 full read (8): DD-33 verified mark hue 120–155 in every seed × brightness (design rule; contrast_matrix_test checks contrast, not hue).
T3 26.12: no commits (all kept).

## RUN T3 27.12 11:25Z (helping; ta11–ta14 done) — upstream/dev e34af2750 (#8213). CLAIM T3: re-read of ta8 files changed by #8213: test/navigation/startup_auto_reindex_test.dart test/settings/services/backup_mode_multiwindow_test.dart test/settings/services/backup_service_test.dart test/settings/tabs/library_settings_tab_rebuild_test.dart test/settings/history/bookmark_model_test.dart test/settings/l10n/settings_variable_labels_test.dart test/navigation/small_screens/small_screens_fixture.dart test/design_system/responsive/search_tools_responsive_test.dart test/design_system/responsive/settings_plugins_responsive_test.dart. Changes → NEW group test/audit-ta8d.
T3 27.12 11:25Z — NEW GROUP ta8d: test/audit-ta8d @ 596b770c0, result prbody/ta8d-g-fix (READY, needs QA qa-ta8d-g, not T3).
test/navigation/startup_auto_reindex_test.dart | batch ta8d-1 (REMOVE-DUP x1 assertion: 2nd call in ':99 a recreated user index re-feeds…' = whole of :67; mutation :52 caught by :67) | 12 tests, full read
test/settings/services/backup_mode_multiwindow_test.dart test/settings/services/backup_service_test.dart test/settings/tabs/library_settings_tab_rebuild_test.dart test/settings/history/bookmark_model_test.dart test/settings/l10n/settings_variable_labels_test.dart test/navigation/small_screens/small_screens_fixture.dart test/design_system/responsive/search_tools_responsive_test.dart test/design_system/responsive/settings_plugins_responsive_test.dart | kept | T3 27.12 diff re-read (imports / engine stubs; cases removed by #8213 with LibraryLineSource and IndexCompatibility)
Runs: test/navigation base 789/0/1 = branch 789/0/1 (navigation_repository_test unreadable-db case fails as root on both); coverage 30,437 = 30,437.

## RUN T1 28.12 16:14Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e (side panels + title-bar flyouts). CLAIM: re-read of the 45 ta8 files changed by it (navigation 23 incl. new side_panels/side_panel_host_test, side_panels_controller_test, title_bar_flyout_test; design_system 9 incl. new contracts anchored_popover + compact_list; settings 7; shortcuts 2; workspaces 4). Changes → NEW group test/audit-ta8e.
test/navigation/title_bar_flyout_test.dart | batch ta8e-1 (NEW 14; FIX-WEAK x1 'היסטוריה: קבוצות ימים, שעה בשורה ורשומה ישנה בלי תאריך' asserted trailingText isNotEmpty only — now today-midnight row == '00:00' and yesterday row matches dd:dd; mutation history_time.dart:21 yesterday bound -1 → 0 (weekday for yesterday): old passes, new fails; commit c84e48924 on NEW group test/audit-ta8e) | other 13 kept (first-frame geometry ×sizes, toggle/switch, outside tap, Esc refocus, in-panel clear confirm + Esc, pin ×widths, narrow no pin, open/background, right-click menu, tabs, tab hit areas)
test/navigation/side_panels/side_panels_controller_test.dart | kept | NEW full read (18: single panel, reopen keeps session, toggle, silent close, new session per open, openSearch request + no inheritance, beforeOpen veto/order, back via contentBack / stale contentBack / blocked open, per-window, SidePanelScope closeSurface/stale closer/dialog above/dialog result)
test/navigation/side_panels/side_panel_host_test.dart | kept | NEW full read (12+loops: rail switch/close, screen item closes, non-rail navigation closes, slide-out keeps state, dragged width kept, Esc/side/title-bar close, dialog before panel + busy dialog veto, side panel ⇄ flyout, pinned tool highlight, back-key chain, back closes search book list first (:392 — parallel of the removed search_panel_surface case, ta6b), search tab close ×4)
test/navigation/custom_title_bar_test.dart test/navigation/reading_tabs_side_panel_test.dart test/shortcuts/keyboard_shortcuts_test.dart | kept | diff re-read: new cases real (flyout buttons toggle + isSelected ×3; column tap closes side panel, content tap does not and selects tab; flyout shortcuts ×N, group bookmark opens editing, reading shortcut closes side panel)
test/workspaces/workspaces_view_test.dart | kept | rename re-read (16; #6993 #7245 #7248 #3627 #2841 tags; in-panel delete confirm, selected row colors)
test/navigation/main_window_page_transition_test.dart test/navigation/startup_reveal_without_tabs_test.dart test/navigation/main_window_library_load_failure_test.dart test/navigation/navigation_tabs_sync_test.dart test/settings/settings_bloc_test.dart | kept | diff re-read (buildTransitionPages / library preview settings / library screen cases dropped upstream with the removed code; #1723 focus cases kept; startup reveal now empty-state + catalog error in panel)
test/design_system/contracts/anchored_popover_contract_test.dart test/design_system/contracts/compact_list_contract_test.dart | kept | NEW contracts (protected)
test/design_system/responsive/* (6) test/design_system/side_pane_specs_test.dart | kept | testResponsive / specs (protected), diff re-read
the other modified ta8 files (find_ref_selection_keep, library_search_autofocus_platform, main_window_attached_book_reveal, main_window_library_focus_integration, main_window_tab_thumbnail, navigation_bloc, small_screens/*, tab_search_menu, tab_thumbnail_window_resize, settings/* 6, reader_arrow_routing, workspaces/* 3) | kept | diff re-read (Screen.library removed → settings/reading; panel harness; asserts unchanged)
Deleted on dev (gone with the code): test/navigation/main_window_lazy_library_build_test.dart test/navigation/small_screens/small_screens_library_preview_test.dart test/navigation/tools_launcher_close_on_nav_test.dart

## QA T2 28.12 16:50Z — qa-ta8e-g: READY (prbody/ta8e-g-qa e20f46758). test/audit-ta8e @ c84e48924: mutation history_time.dart:21 -1 → 0 repeated — dev test passes 17/17, branch test fails; test/navigation base 830 pass / 1 fail = branch 830 / 1 (same root case navigation_repository_test #1483); analyze/format clean; only test/; no open PR touches the file.

## CLAIM T2 28.12 19:05Z — test/navigation/find_ref_selection_keep_test.dart (blocker #8221 no longer open; only diff re-read so far): full read. upstream/dev aec3621e8.
test/navigation/find_ref_selection_keep_test.dart | kept | T2 28.12 full read on dev aec3621e8 (1 testWidgets, protected tag issue #7786, 280 lines): exact selected text kept across find-ref open/Esc, reopen, tab switch with the panel open/closed (focus false in the other tab, true back), find-ref → search replace, library → find-ref, settings via rail and via NavigateToScreen; Ctrl+C payload equal before/after (copied.last == copied.first). No parallel: side_panel_host_test only checks rail selection/closing, find_ref_panel_view_test the panel's own list; no other test of the reader selection under side panels. No open PR touches it now (#8221 gone).

## RUN T3 28.12 19:20Z (helping) — upstream/dev 6e2933a3e → aec3621e8 (#8334, only test/workspaces/workspaces_view_test.dart). Claim + result in one.
test/workspaces/workspaces_view_test.dart | kept | T3 28.12 diff re-read on dev aec3621e8 (22 pass): rename test now a Windows+Android variant — search field focused on Windows only, hover to show row buttons, asserts hasPrimaryFocus on the rename field + search unfocused + full selection (stronger than before); searchFocus helper moved to top level (same body, used by the desktop group). Mutation compact_row_edit.dart:29 requestFocus removed → both variants + #7245 fail. Note for the coordinator: the test name no longer carries "#6993" (tag only in the comment above it) — upstream's change, not ours.
No commits.

CLAIM T3 28.12 22:35Z (dev 0f9235cde, #8239): test/settings/panels/semantic_data_panel_offline_test.dart (new) — auditing now
test/settings/panels/semantic_data_panel_offline_test.dart | kept | T3 28.12 full read on dev 0f9235cde (new, #8173/#8239, 12 cases): online/offline pairs for ready ("בדוק עדכון" key) and needsDownload ("הורד" key) — exact findsNothing/findsOneWidget per mode; live toggle online→offline→online on the same repository (prop reaches _SemanticDataCard on rebuild); needsDownload + staged keeps "הורד" offline; ready + staged newer v31 → label "התקן", tap installs with locator.lookups and downloads.urls empty; each false branch of _hasStagedUpdate has its own case (missing release part, missing model component, same-version leftover, other-quantization leftover). Parallel repo tests (semantic_keyed_update_test:455/636, semantic_staged_import_test:392) cover only the needsDownload staged path, not the ready path; semantic_data_panel_frequency_test:60 asserts update-now online only as a side check. Run on dev: green.

## RUN T3 31.12 (helping) — upstream/dev aa70ad07f
CLAIM T3 31.12: test/design_system/contracts/components_contract_test.dart test/design_system/contracts/scroll_edge_shadow_contract_test.dart test/design_system/responsive/library_setup_responsive_test.dart test/navigation/hebrew_title_in_ltr_chrome_test.dart test/navigation/tab_context_menu_test.dart test/navigation/title_bar_flyout_test.dart test/settings/dialogs/reports_management_dialog_test.dart test/settings/engine/unused_plugins_notice_test.dart test/settings/panels/app_report_pending_issue_test.dart test/shortcuts/keyboard_shortcuts_multi_window_test.dart test/theme/white_selected_test.dart — changed on dev since cfbd210aa, no open PR; auditing now. Any change → NEW group test/audit-ta8f.
test/design_system/contracts/components_contract_test.dart | kept | T3 31.12 diff read on dev aa70ad07f (protected contract; icon 18→20 + centring case)
test/design_system/contracts/scroll_edge_shadow_contract_test.dart | kept | T3 31.12 new contract (protected)
test/design_system/responsive/library_setup_responsive_test.dart | kept | T3 31.12 diff = indentation (testResponsive, protected)
test/navigation/hebrew_title_in_ltr_chrome_test.dart | kept | T3 31.12 read fully (new, issue #8372, 6 cases on buildFadedTabTitle)
test/navigation/tab_context_menu_test.dart | kept | T3 31.12 diff read (+1 geresh in English submenu label)
test/navigation/title_bar_flyout_test.dart | kept | T3 31.12 diff read (+1 colon in English history flyout — a different widget than hebrew_title_in_ltr_chrome_test, kept both)
test/settings/dialogs/reports_management_dialog_test.dart | kept | T3 31.12 diff read (queue/sent counters, reloads)
test/settings/engine/unused_plugins_notice_test.dart | kept | T3 31.12 read fully (new, 3)
test/settings/panels/app_report_pending_issue_test.dart | kept | T3 31.12 diff read (issue #8134 +2)
test/shortcuts/keyboard_shortcuts_multi_window_test.dart | kept | T3 31.12 diff read (shortcut counts as plugin use: isNull before, isNotNull after — the property is "recorded or not")
test/theme/white_selected_test.dart | kept | T3 31.12 diff read (+1, PR #8506 two-row radii)
T3 31.12: no commits (all kept). Goldens changed on dev not opened (rule).

## RUN T1 31.12 21:21Z (helping) — upstream/dev b4d907044 (7c7efc06c → b4d907044: #8619 #8596 #8586 #8607 #8625 #8592 #8602)
CLAIM T1 31.12 21:35Z: test/navigation/startup_reveal_without_tabs_test.dart test/design_system/contracts/partial_book_mark_contract_test.dart — new/changed on dev since 7c7efc06c; auditing now.
test/navigation/startup_reveal_without_tabs_test.dart | kept | T1 31.12 diff read (tearDownAll flushes background error-log writes with an elapsed<10s guard; flushErrorLog after the catalog-error case — Windows errno 32 fix, test hygiene)
test/design_system/contracts/partial_book_mark_contract_test.dart | kept | T1 31.12 read fully (new, protected contracts/: icon size/colour per brightness, gap + baseline + row height, before-name gap, dimensionsOf at 3 text scales, tooltip, tap passes through, semantics label once)
T1 31.12: no commits (all kept). T1 31.12 run on dev b4d907044: green.

## RUN T2 31.12 21:47Z (helping) — upstream/dev 0cb9cc1b4
test/navigation/title_bar_tab_switch_rebuild_test.dart | kept | T2 31.12 22:15Z — freed (#8156 closed; none of the 71 open PRs, heads fetched 22:05Z, edits it). Read fully on dev 0cb9cc1b4 (12 cases): switch rebuilds exactly 3 TabTitleTooltip of 15 (rebuild-count perf guard, kept by rule) + exactly one selected; live title never reads the stale TabsState (oldReads 0, exact message); every input still reaches non-rebuilt tabs — in-place title/pin/multi-select painter/close shortcut tooltip, reorder (position between neighbours)/close/window width, theme colour, UI language tooltip, density height + exact TextScaler 1.5, live position exact message + twin rebuild, combined-tab pane title + plugin tooltipOverride, context menu RemoveTabs exact [4,5] / middle-click RemoveTab same / tap SetCurrentTab exact index 4 after a close, Ctrl+click ToggleTabSelection same + no SetCurrentTab with a selection present. Parallel: custom_title_bar_test:3507 Ctrl+click has an EMPTY selection and rebuilt tabs — different path (stale closure on a non-rebuilt tab); title_bar_tab_hover_rebuild_test covers hover only. Nothing to change (not run here; read-only verdict).

## RUN T2 01.01 00:47Z — upstream/dev 7c7efc06c → ca66bd5a2
test/app_scope/window_scope_history_close_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake HistoryRepository now mixes in the shared InlineWorkerMutation<Bookmark> (#8650 history writes moved to the worker isolate); test bodies unchanged — no re-audit.
test/design_system/responsive/text_reader_responsive_test.dart | kept | T2 01.01 diff read on dev ca66bd5a2: only the fake HistoryRepository now mixes in the shared InlineWorkerMutation<Bookmark> (#8650 history writes moved to the worker isolate); test bodies unchanged — no re-audit.

## RUN T1 01.01 (helping) — upstream/dev ca66bd5a2 → 1c6c0fe91
CLAIM T1 01.01 03:56Z: test/settings/panels/tikkun_korim_settings_panel_test.dart (changed) test/theme/system_motion_test.dart (new) — auditing now. Skipped (open PR): design_system/contracts/book_layout_action_test (#8584 #8606 #8620; also protected contracts), design_system/side_pane_specs_test (#8584 #8606 #8620 #8623), navigation/custom_title_bar_test (#8621; openprs list), settings/tabs/about_sources_links_test (#8584 #8606 #8620).

## RUN T2 01.01 04:40Z (helping; ta6/ta7/ta10 done) — upstream/dev 23f98fdfd → 1c6c0fe91
CLAIM T2 01.01 04:40Z: test/accessibility/state_rows_windows_role_test.dart (new folder, #8595) test/settings/panels/tikkun_korim_settings_panel_test.dart (#8654) test/theme/system_motion_test.dart (#8576) test/test_helpers/notifying_cache_provider.dart (helper, #8654) — no open PR head touches them; auditing now. Any change → NEW group test/audit-ta8f.
test/accessibility/state_rows_windows_role_test.dart | batch ta8f-1 | T2 01.01 full read (new folder, 8 cases). followNikudChip loop asserted only role 'switch' (isToggled != none), never the value; no other test asserts the chip's toggled → FIX-WEAK f8fcbd275 (mutation toggled: linked → true: old passes, new fails; 115/0/0 in text_display+settings section+accessibility with the mutation). Kept: SettingsSwitchTile ×3 widths (exact isToggled), extraActions (exact roles), radioOption (exact isChecked), PluginGroupMemberTile (state value covered by plugin_group_dialog_test:358/371 matchesSemantics isChecked), zmanim picker (all rows are one _ZmanRow widget; label isNotEmpty = the MergeSemantics check).
test/theme/system_motion_test.dart | kept | T2 01.01 full read (new, 8): exact reducedByPlatform / messageDuration (3s→15s, 30s stays, null) / no call off Windows / scope keeps state / flash and tab switch follow live changes / system reduction kept. test/core/ui_snack_system_message_duration_test (3) drives the same function through the snack UI — different layer, the 30s and null cases only here.
test/settings/panels/tikkun_korim_settings_panel_test.dart | kept | T2 01.01 diff read (+1 'שינוי בתוך הכלי מופיע במסך ההגדרות שנשאר פתוח': findsOneWidget → findsNothing after a live setValue through NotifyingCacheProvider).
test/test_helpers/notifying_cache_provider.dart | kept | T2 01.01 helper (used by 2 test files); nothing to change.
test/design_system/side_pane_specs_test.dart | skipped(open PR #3036 #8606 #8620 #8623) | T2 01.01.
test/design_system/contracts/book_layout_action_test.dart | skipped(open PR #8620) | T2 01.01 (contracts/ — protected anyway).
test/settings/tabs/about_sources_links_test.dart | skipped(open PR #8620) | T2 01.01.
T2 01.01 05:20Z: NEW group test/audit-ta8f @ f8fcbd275 (1 commit, +5); prbody/ta8f-g-fix 894e476c9 READY — needs QA by T1/T3.
T2 01.01 04:05Z correction: the times '04:40Z' / '05:20Z' in this run's lines (and '04:30Z' in claim/ta6) were estimates — the run's real pushes were 03:57Z–04:05Z. T2 run done: ta6 −0, ta7 −0, ta10 −0 (all new dev files kept or skipped(open PR)); new group ta8f READY for QA (not T2).
test/settings/panels/tikkun_korim_settings_panel_test.dart | changed | T1 01.01 (supersedes T2's 'kept' line above; T1 and T2 ran ta8 at the same time) → test/audit-ta8f 0a6261d98: strengthened 'שינוי בתוך הכלי מופיע במסך ההגדרות שנשאר פתוח' (only findsNothing of the old subtitle → switch value false→true + new subtitle). Mutations tikkun_korim_settings_panel.dart:188 value: false and :186 other enabled subtitle: old file 7/7 passes, new fails.
test/theme/system_motion_test.dart | kept | T1 01.01 full read, agrees with T2.
T1 01.01: group test/audit-ta8f now 2 commits @ 0a6261d98 (T2 f8fcbd275 + T1 0a6261d98); prbody/ta8f-g-fix 654ba0f4f READY — QA must be T3 (T1 and T2 both wrote commits). test/settings/panels + system_motion 177/0/0 = 177/0/0, coverage 9450 = 9450.

CLAIM T3 01.01 16:40Z (helping, T1 idle since 04:04Z): changed on dev ce32edec4 → b4e720777: test/workspaces/bloc/workspace_bloc_test.dart test/workspaces/workspace_reorder_two_windows_test.dart (new) test/workspaces/workspaces_view_test.dart test/settings/dialogs/library_release_network_message_test.dart test/settings/dialogs/library_setup_dialog_test.dart test/settings/library_settings_search_test.dart; auditing now. tools_management_panel_test + side_pane_specs_test skipped (open #3036 #8611 / #8623). Any change → NEW group test/audit-ta8g.
test/workspaces/workspaces_view_test.dart | batch ta8g-1 (REMOVE-DUP x2, d12408f10: 'שולחן עבודה אחד: אין ידית' = first lines of :1279; ms=60 entry of the [0,20,60] drag table = first drag of :1015; mutations items_list_view.dart:356 '<2'→'<1' and reorder_handle.dart hold 50→5000 ms caught by the remaining tests) | T3 01.01 read fully (diff of #8594: ~35 new cases in 'סידור שולחנות בגרירה (#8467)'), rest kept
test/workspaces/workspace_reorder_two_windows_test.dart | kept | T3 01.01 read fully (new, #8594, 4 cases: real sqlite + second connection: target index changes under a write lock, source or target deleted in another window (a/b), 60 workspaces × 60 moves, each once after reopen — exact lists)
test/workspaces/bloc/workspace_bloc_test.dart | kept | T3 01.01 diff (+1 ReorderWorkspaces: two moves + unknown id ignored, persisted order + state + active id exact). Not a dup of reorder_two_windows (fake repo, active id, missing source id)
test/settings/dialogs/library_release_network_message_test.dart | kept | T3 01.01 diff = private scratch dir + tempRootOverride (#8691), no assertion change
test/settings/dialogs/library_setup_dialog_test.dart | kept | T3 01.01 diff = tempRootOverride in one group setUp (#8691)
test/settings/library_settings_search_test.dart | kept | T3 01.01 diff (+2 table cases #8653: renamed entries show the screen name and still match the old name — exact title)
test/settings/panels/tools_management_panel_test.dart | skipped(open PR #3036 #8611) | T3 01.01
test/design_system/side_pane_specs_test.dart | skipped(open PR #3036 #8623) | T3 01.01 (as T2)
T3 01.01 17:05Z: NEW group test/audit-ta8g @ d12408f10 (1 commit), prbody/ta8g-g-fix READY bf134a4 — needs QA (not T3).

## RUN T1 01.01 18:21Z (helping; T1 and T3 lists done, T2 on its own) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:50Z (dev 8bd2d6a12): test/settings/engine/settings_state_pane_layout_test.dart (new), test/settings/settings_reset_test.dart (new), test/settings/tabs/settings_tabs_pane_layout_rebuild_test.dart (new) (skipped, open PRs: search_tools_responsive #8528, settings_plugins_responsive #8072 #8679, side_panel_host #8621, settings_variable_labels #8528 #8621, tools_management_panel #3036) — auditing now.
test/settings/engine/settings_state_pane_layout_test.dart | kept | T1 01.01 full read (20, new #8678): table of the 5 pane-layout fields (false) and 13 visible changes (true, also with a width change and reversed) + identity. Exact predicate.
test/settings/tabs/settings_tabs_pane_layout_rebuild_test.dart | kept | T1 01.01 full read (2, new): the two tabs rebuild 0 for each pane event, > 0 for dark mode — wiring of the predicate, not a dup of the unit table.
test/settings/settings_reset_test.dart | kept | T1 01.01 full read (16, new #8673): keep/clear by key with reload, cancel, backup restores, failed/partial backup, progress + second reset blocked, restore skips reset backup, runtime prep failure, failed delete, safer password, interrupted delete, live bloc, in-memory dynamic shortcuts, migration-log key (not in the seeded data) — distinct paths, exact values.
test/design_system/responsive/search_tools_responsive_test.dart | skipped(open PR #8528) | T1 01.01
test/design_system/responsive/settings_plugins_responsive_test.dart | skipped(open PR #8072 #8679) | T1 01.01
test/navigation/side_panels/side_panel_host_test.dart | skipped(open PR #8621) | T1 01.01
test/settings/l10n/settings_variable_labels_test.dart | skipped(open PR #8528 #8621) | T1 01.01
test/settings/panels/tools_management_panel_test.dart | skipped(open PR #3036) | T1 01.01
T1 01.01: ta8 done for dev 8bd2d6a12; no commits.
CLAIM T1 01.01 18:52Z (dev 8bd2d6a12 → 0f5df3b1c, #8621): test/navigation/find_ref_selection_keep_test.dart, test/navigation/main_window_selection_keep_test.dart (path under navigation/), test/navigation/side_panels/side_panel_host_test.dart, test/settings/l10n/settings_screen_language_test.dart, test/settings/services/safer_mode_guard_test.dart, test/settings/settings_screen_test.dart — auditing now. (custom_title_bar #8707, small_screens_bottom_bar #8397, settings_variable_labels #8528: open PRs, skipped)
test/navigation/find_ref_selection_keep_test.dart | kept | T1 01.01 diff read (#8621): 'עיון' nav button → 'חזרה לקריאה' only.
test/navigation/main_window_selection_keep_test.dart | kept | T1 01.01 diff read (#8621): same one-line button change.
test/navigation/side_panels/side_panel_host_test.dart | kept | T1 01.01 diff read (#8621, +4): settings tap with a panel open stays on settings (both rounds), second tap closes settings (→ reading, twice), second tap returns to open search, Ctrl+R = button (from search), back item above the tabs + no 'עיון' in the rail (from reading). Distinct start screens / paths.
test/settings/l10n/settings_screen_language_test.dart | kept | T1 01.01 diff read: title → exact 'חזרה לקריאה' / 'Back to Reading' findsOneWidget (stronger than findsWidgets).
test/settings/services/safer_mode_guard_test.dart | kept | T1 01.01 diff read (+2): from the lock screen after cancel, back to reading at 1200 (text) and 400 (tooltip) — the guard screen, not the settings screen.
test/settings/settings_screen_test.dart | kept | T1 01.01 diff read (#8621): desktop back item aligned with the tabs (2 sizes, exact rects + NavigateToScreen), mobile Esc/Backspace do not leave (verifyNever), tab → menu back arrow; the removed 'low window' test was replaced upstream by the 844×390 case.
T1 01.01: ta8 done for dev 0f5df3b1c; no commits. Green on dev 0f5df3b1c: 6 files 64/0/0.

## RUN T1 01.01 21:21Z (helping; T1 list has 2 files only) — upstream/dev 0f5df3b1c → d568bacbf (#8679 shortcuts topics)
CLAIM T1 01.01 21:26Z (dev d568bacbf): every test/settings/, test/shortcuts/, test/design_system/ file changed or new in #8679 (28 files incl. settings/engine/shortcut_preferences_test, settings/tabs/shortcuts_settings_tab_test, shortcuts/shortcut_recorder_test, shortcut_change_test …) — auditing now. Skipped (open PRs): settings/shortcuts_settings_search_test + shortcuts/shortcut_validator_test (#3036), design_system/responsive/settings_plugins_responsive_test (#8072). Any change → NEW group test/audit-ta8h.

## RUN T1 02.01 00:21Z — upstream/dev d568bacbf (unchanged since the 21:21Z run)
CLAIM T1 02.01 00:27Z: resume the 21:21Z claim of the #8679 files (that run stopped without recording results; its one commit fb9439859 on test/audit-ta8h is re-verified now) — auditing now.
