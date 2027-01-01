# CLAIM ta14 (S9)
start: 2026-12-15 07:31Z (run 1)

NOTES: Flutter 3.50.1 at /home/user/flutter (install tarball from storage.googleapis.com, apt-get update then libgtk-3-dev; pub get needs ~3 min for git pins). Personal_notes read by 7 read-only reader subagents + me; all test bodies read; only evidence-backed findings applied.
Pending optional candidates (not applied): personal_notes_sidebar_visible_lines_test.dart:74 name/input; personal_note_editor_keyboard_fit_test.dart:259 Escape no-save assertion; bloc/personal_notes_storage_sync_test.dart:291 decorative assert; personal_note_editor_test bold/strike -> table; word_export_test דיבור המתחיל -> table.

run 2 (2026-12-15 12:27Z): all 136 files of ta14 already in ledger (131 audited, 5 skipped for open PR #7256, still listed in openprs.txt); no scan-level lines to re-audit; nothing left to do.

LEDGER
test/android_update/android_release_repository_test.dart | kept | read fully in run 1
test/android_update/android_update_bloc_test.dart | kept | read fully in run 1
test/android_update/android_update_repository_test.dart | kept | read fully in run 1
test/android_update/android_update_view_test.dart | kept | read fully in run 1
test/android_update/support.dart | kept | read fully in run 1
test/app_report/android_anr_source_test.dart | kept | read fully in run 1
test/app_report/android_hang_monitor_test.dart | kept | read fully in run 1
test/app_report/app_hang_report_test.dart | changed | batch ta14-4
test/app_report/app_hang_signature_test.dart | kept | read fully in run 1
test/app_report/app_report_collector_test.dart | kept | read fully in run 1
test/app_report/app_report_image_sources_test.dart | kept | read fully in run 1
test/app_report/app_report_model_test.dart | kept | read fully in run 1
test/app_report/app_report_redactor_test.dart | kept | read fully in run 1
test/app_report/app_report_service_test.dart | changed | batch ta14-2
test/app_report/app_report_test_fakes.dart | kept | read fully in run 1
test/app_report/bloc/app_report_bloc_test.dart | kept | read fully in run 1
test/app_report/breakpad_envelope_test.dart | kept | read fully in run 1
test/app_report/crash_report_decision_test.dart | kept | read fully in run 1
test/app_report/crash_report_flow_test.dart | kept | read fully in run 1
test/app_report/crash_signature_test.dart | kept | read fully in run 1
test/app_report/flutter_engine_identity_test.dart | kept | read fully in run 1
test/app_report/hang_report_regression_test.dart | kept | read fully in run 1
test/app_report/index_report_snapshot_test.dart | kept | read fully in run 1
test/app_report/input_focus_diagnostics_test.dart | kept | read fully in run 1
test/app_report/minidump_fixture.dart | kept | read fully in run 1
test/app_report/minidump_signature_test.dart | kept | read fully in run 1
test/app_report/native_crash_in_page_block_test.dart | kept | read fully in run 1
test/app_report/page_shape_sync_diagnostics_test.dart | kept | read fully in run 1
test/app_report/recent_book_opens_test.dart | kept | read fully in run 1
test/app_report/search_results_report_integration_test.dart | kept | read fully in run 1
test/app_report/session_context_anr_regression_test.dart | kept | read fully in run 1
test/app_report/session_context_snapshot_test.dart | kept | read fully in run 1
test/app_report/system_exit_evidence_test.dart | kept | read fully in run 1
test/app_report/unclean_exit_detector_test.dart | kept | read fully in run 1
test/app_report/view/app_report_dialog_scroll_test.dart | kept | read fully in run 1
test/app_report/view/app_report_dialog_shortcut_test.dart | kept | read fully in run 1
test/app_report/view/app_report_dialog_test.dart | kept | read fully in run 1
test/app_report/view/app_report_edit_fields_test.dart | kept | read fully in run 1
test/app_report/view/app_report_image_viewer_test.dart | changed | batch ta14-2
test/app_report/view/app_report_images_section_test.dart | changed | batch ta14-2
test/app_report/view/crash_prompt_dialog_test.dart | changed | batch ta14-2
test/personal_notes/bloc/personal_notes_creation_state_test.dart | kept | read fully in run 1
test/personal_notes/bloc/personal_notes_database_sync_test.dart | kept | read fully in run 1
test/personal_notes/bloc/personal_notes_error_clears_notes_test.dart | kept | read fully in run 1
test/personal_notes/bloc/personal_notes_load_race_test.dart | kept | read fully in run 1
test/personal_notes/bloc/personal_notes_storage_sync_test.dart | kept | read fully in run 1
test/personal_notes/bloc/personal_notes_visible_filter_test.dart | kept | read fully in run 1
test/personal_notes/imported_delta_preview_test.dart | kept | read fully in run 1
test/personal_notes/note_anchor_utils_test.dart | kept | read fully in run 1
test/personal_notes/note_collection_utils_test.dart | kept | read fully in run 1
test/personal_notes/note_delta_preview_test.dart | kept | read fully in run 1
test/personal_notes/note_link_detection_test.dart | kept | read fully in run 1
test/personal_notes/note_location_edit_test.dart | kept | read fully in run 1
test/personal_notes/note_location_ref_test.dart | kept | read fully in run 1
test/personal_notes/note_project_line_oracle_test.dart | kept | read fully in run 1
test/personal_notes/note_text_utils_test.dart | changed | batch ta14-1
test/personal_notes/open_personal_notes_target_test.dart | kept | read fully in run 1
test/personal_notes/pdf_note_document_identity_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_content_view_context_menu_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_content_view_read_only_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_content_view_test.dart | changed | batch ta14-1
test/personal_notes/personal_note_draft_revision_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_draft_service_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_editor_dialog_fit_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_editor_keyboard_fit_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_editor_link_launch_test.dart | skipped(open PR)
test/personal_notes/personal_note_editor_test.dart | changed | batch ta14-1
test/personal_notes/personal_note_editor_toolbar_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_editor_word_navigation_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_highlight_contrast_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_styles_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_tags_editor_test.dart | changed | batch ta14-1
test/personal_notes/personal_note_tags_manager_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_tags_storage_test.dart | kept | read fully in run 1
test/personal_notes/personal_note_tags_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_anchor_note_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_backup_file_name_test.dart | skipped(open PR)
test/personal_notes/personal_notes_book_filter_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_book_key_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_database_scope_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_engine_parity_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_export_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_file_backed_book_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_general_notes_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_global_query_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_import_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_manager_general_notes_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_manager_loading_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_paragraph_marker_selection_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_pdf_point_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_preview_anchors_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_query_plan_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_reposition_confirmation_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_repository_content_cache_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_repository_delete_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_results_section_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_save_timestamp_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_screen_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_search_manager_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_search_storage_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_search_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_service_anchor_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_service_empty_book_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_service_pdf_anchor_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_sort_order_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_user_book_keys_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_word_export_screen_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_word_export_test.dart | kept | read fully in run 1
test/personal_notes/personal_notes_write_confirmation_test.dart | kept | read fully in run 1
test/personal_notes/storage/personal_notes_changes_test.dart | kept | read fully in run 1
test/personal_notes/storage/personal_notes_database_test.dart | kept | read fully in run 1
test/personal_notes/widgets/commentary_notes_section_test.dart | kept | read fully in run 1
test/personal_notes/widgets/create_personal_note_test.dart | kept | read fully in run 1
test/personal_notes/widgets/inline_note_editor_test.dart | changed | batch ta14-3
test/personal_notes/widgets/note_location_editor_test.dart | kept | read fully in run 1
test/personal_notes/widgets/note_tile_persistence_test.dart | kept | read fully in run 1
test/personal_notes/widgets/note_tile_test.dart | kept | read fully in run 1
test/personal_notes/widgets/notes_search_header_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_note_editor_dialog_keyboard_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_note_editor_lifecycle_test.dart | skipped(open PR)
test/personal_notes/widgets/personal_note_editor_size_cap_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_note_link_dialog_line_tab_test.dart | skipped(open PR)
test/personal_notes/widgets/personal_note_link_dialog_tab_order_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_note_list_backspace_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_note_view_dialog_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_draft_navigation_test.dart | skipped(open PR)
test/personal_notes/widgets/personal_notes_export_dialog_dst_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_export_dialog_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_marker_visible_filter_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_open_note_link_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_foreign_book_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_linkable_notes_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_mutation_confirmation_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_reveal_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_scrollbar_test.dart | kept | read fully in run 1
test/personal_notes/widgets/personal_notes_sidebar_visible_lines_test.dart | kept | read fully in run 1

## T1 16.12 15:45Z — working the "Pending optional candidates" (line 5) by mutation. Others: skip them.
test/personal_notes/personal_note_editor_keyboard_fit_test.dart | batch ta14-5 (FIX-WEAK :259 Escape no-save, e957ee7dd; + format commit)
test/personal_notes/widgets/personal_notes_sidebar_visible_lines_test.dart | batch ta14-5 (REMOVE-DUP :74 vs :55 + linkable_notes; order unobservable, swap mutation catches nothing)
test/personal_notes/personal_notes_word_export_test.dart | batch ta14-5 (REMOVE-DUP :400 vs :382/:418/:435)
test/personal_notes/personal_note_editor_test.dart | batch ta14-5 (REFACTOR bold/strike -> loop)
test/personal_notes/bloc/personal_notes_storage_sync_test.dart | kept | T1 16.12: :291 real guard (drop cancel() in close -> Bad state fails it)
T1 16.12: line-5 pending candidates of ta14 all resolved. Branch test/audit-personal-notes-ta14-5 head 204405e6a, prbody/ta14-5-fix READY. base 982/2/0 -> branch 980/2/0, coverage lost 0.

CLAIM T1 18.12 03:45Z: test/app_report/app_report_draft_in_delivery_test.dart, test/app_report/view/app_report_send_operation_test.dart (new on upstream/dev) — auditing now
test/app_report/app_report_draft_in_delivery_test.dart | kept | T1 18.12 full read (3): three distinct paths of AppReportService.loadDraft/holdDraftDuring (#7022): list filter skips a held draft + stale window fails draftSave + new form autosave survives; cleanup failure keeps the hold (explicit id → ReportDraftConflict); re-check after a paused read. No sibling uses holdDraftDuring/fail_draft_delete (reports/app_report_draft_lifecycle_test:226 tests draftFinalize retry not re-sending — different assertion). 3/3 on dev 926007d86.
test/app_report/view/app_report_send_operation_test.dart | kept | T1 18.12 full read (8): background send after closing the form — result in the opener's window, completion timing, cleanup-failure retry form, stacked cleanup form under a second report, slow draft save stays in form, save failure before send keeps content, Escape during send, send ending during close animation. Siblings (app_report_dialog_test, _shortcut_test, _scroll_test, reports/reporting_visual_qa_test, report_drafts_section_test) only use save-draft/Escape without a send in flight — no overlap. 8/8 on dev.

CLAIM T2 18.12 04:04Z: test/personal_notes/personal_note_content_drag_test.dart (new on upstream/dev, ff7db7e9d) — auditing now
test/personal_notes/personal_note_content_drag_test.dart | kept | T2 18.12 full read (1, issue #7659): drag-out of selected text from the Quill note body — no selection → null, full/partial selection → exact plain+html text, margin/unselected word/outside body → null. No sibling test uses SelectedTextDragRegion/captureAtPointerDown on PersonalNoteContentView (personal_notes/*content_view* tests cover menu/read-only only). 1/1 on dev 546f08dc0.
CLAIM T1 18.12 12:27Z: test/personal_notes/widgets/personal_notes_draft_navigation_test.dart — its skip-list PR is closed and no open PR edits it now (checked all 70 open PR heads); auditing now.
test/personal_notes/widgets/personal_notes_draft_navigation_test.dart | kept | T1 18.12 full read (21 incl. 2 loops): each a distinct save/cleanup/rebuild race with exact draft/notes/controller asserts. Cross-file compared: create_personal_note_test 'כשל מחיקת טיוטה לאחר שמירה' = dialog path (personal_note_editor_dialog.dart:158) vs :606 inline path (inline_note_editor.dart:236); 'כשל כתיבה בחלונית…' fails while mounted vs :699 fails after removal; editor_lifecycle 'שמירה שאושרה…' has no panel restore (:630 does). :350 tab keep-alive vs :466 AdaptiveSidePane vs :406 dispose/recreate (#7254) = 3 host mechanisms. (Skip-list PR closed; no open PR head edits it — checked all 70 open PRs 18.12 12:50Z.)
CORRECTION T1: the '12:50Z' above is wrong; the open-PR check ran 18.12 ~12:25Z.

## RUN T3 18.12 (freed files — their only listed PR #7256 is closed; read-only, nothing changed)
test/personal_notes/personal_notes_backup_file_name_test.dart | kept | T3 18.12 full read (2, #7253): exact Hebrew-date file name; no Windows-forbidden characters over 400 days.
test/personal_notes/widgets/personal_note_link_dialog_line_tab_test.dart | kept | T3 18.12 full read (4 + loop, #7254): link pasted in line field, plain line number, error text, invalid URLs per tab — exact results/messages.
test/personal_notes/personal_note_editor_link_launch_test.dart | kept | T3 18.12 full read (3): Ctrl+click on otzaria://, uppercase OTZARIA in line field, uppercase ZAYIT — launcher receives the exact normalized URL; different path from the dialog test above (editor launch vs dialog result).
test/personal_notes/widgets/personal_note_editor_lifecycle_test.dart | kept | T3 18.12 full read (15): dialog vs inline editor draft/undo/redo, selection-only writes nothing, disposal races (pending event, gated save/remove, late paste, link dialog after dispose), focus listener ownership, 30-cycle leak checks, parallel editor draft — all distinct, exact assertions.

## RUN T3 19.12 10:20Z–10:30Z (summary)
upstream/dev still 12f37c22c. Port: nothing (section 3a lists no ta14 batches; ta14-1..5 were merged upstream as #7448 #7449 #7450 #7452 #7604). QA: ta11/ta12/ta13 -g-fix all READY with READY -g-qa; nothing to fix. Audit: every *_test.dart of ta11–ta14 on upstream/dev is in a ledger (only test/semantic_search/fixtures/catalog_profile.json, a JSON fixture, is unlisted). Other T lists: ta1/ta6/ta7 complete; ta2/ta4/ta5/ta10 miss only helper files with no test cases. Open for the coordinator (unchanged): CLOSE ta10 (reading_snapshot_test blocked by #3442), prbody/ta8-2-fix READY without -qa (ta8 on no T list).

## RUN T3 19.12 13:20Z–13:30Z (summary)
No change since the 10:20Z run: upstream/dev still 12f37c22c; cloud-notes unchanged (5037ffc10, QUEUE.md last change 18.12). Port: nothing for ta11–ta14. QA: ta11/ta12/ta13 -g-fix READY each with READY -g-qa; ta14 has no group branch (all its batches merged upstream). Audit: nothing left in ta11–ta14; other T lists also have nothing open (T2 12:47Z summary confirms ta6/ta7/ta10; ta10 waits for CLOSE ta10, blocked by #3442). Open for the coordinator (unchanged): CLOSE ta10; prbody/ta8-2-fix READY without -qa (ta8 on no T list).

## RUN T3 19.12 16:21Z–16:30Z (summary)
upstream/dev moved 12f37c22c → 908713f73 (19.12 16:09Z). New test files: none in ta11–ta14. Helped other T lists with the 3 new files: test/text_book/utils/view_mode_preferences_test.dart and test/text_book/view/page_shape/page_shape_unavailable_category_commentators_test.dart → claim/ta1 (kept); test/tzurat_hadaf/fixed_page_unavailable_test.dart → claim/ta7 (kept; its claim line says 16:35Z — correct time ~16:27Z). Port: nothing (only prbody/ta*-fix newer than 18.12 19:00Z is ta12-g-fix, READY with READY -g-qa). QA: nothing open. No branch commits. Open for the coordinator (unchanged): CLOSE ta10; prbody/ta8-2-fix READY without -qa.

## RUN T3 19.12 19:20Z–19:50Z (summary)
upstream/dev moved 908713f73 → a5ed2ae40 (#7763, mirror semantic vectors). New test files: 4, none in ta14. Port: nothing for ta11–ta14. QA: no READY -g-fix without -g-qa (ta7/ta10 -g-fix are IN PROGRESS).
- ta13: semantic_drive_files_test + semantic_mirror_update_test audited (89 tests) → NEW group branch test/audit-ta13b @ b4df6ddf9 (1 removal, 1 merge, 3 strengthened; test/audit-ta13 is merged #7810 and was not touched). prbody/ta13b-g-fix READY, needs QA (qa-ta13b-g).
- ta9 (helped): library_mirror_semantic_vectors_test audited (21) → NEW group branch test/audit-ta9 @ de5df7477 (1 removal). prbody/ta9-g-fix READY, needs QA (qa-ta9-g).
- ta4 (helped): test/support/recording_drive.dart helper kept.
Every *_test.dart on upstream/dev a5ed2ae40 is now in some claim/ta* ledger. Open for the coordinator: QA of ta13b-g and ta9-g (another worker; I wrote them); CLOSE ta10; prbody/ta8-2-fix READY without -qa.

## RUN T1 25.12 (helping T3 list; ledger restored from archive/deleted-branches-2026-12-23; upstream/dev 8e3de824c)
CLAIM T1 25.12: test/app_report/app_report_capture_regression_test.dart test/app_report/app_report_screen_recorder_test.dart test/app_report/view/app_report_capture_flow_test.dart — auditing now
test/app_report/app_report_screen_recorder_test.dart | batch ta14-6 | T1 25.12 full read (5): 1 strengthened (:27 captureScreenshot "paints pointer" now decodes the PNG and checks size + white pointer pixel; mutation captureScreenshot passes null pointer to the encoder: old passes, new fails); 4 kept (paintPointerOnFrame pixel + copy, GIF header, tooLarge budget, pointer tracker active/aged/stop). Note: the GIF test checks only the header; frame count is covered by app_report_capture_regression_test (numFrames == frameCount, ≥2 on resize) and a count assertion here would be timing-dependent — kept.
test/app_report/app_report_capture_regression_test.dart | kept | T1 25.12 full read (23): 4K bound + pointer pixel, HRESULT, resize retry frames, encoder lifecycle (success/error/spawn failure/cancel during spawn/active job), boundary ownership, per-window encoder drain, close completes, second capture rejected, failed sample, resize preserves frame, in-flight close, independent windows, late error ignored, stalled clock deadline, stall timeout once, memory budget, raw frames released (GC), first frame over budget, portrait limits. Distinct paths.
test/app_report/view/app_report_capture_flow_test.dart | kept | T1 25.12 full read (4 incl. helper): screenshot flow reopens dialog with title + image, GIF flow reopens with attachment, cancel returns without image, reopen during capture restores draft.

## RUN T1 25.12 summary
New group test/audit-ta14 @ 7b3f4bd8e (1 strengthened). Verified: test/app_report base 425/0/0 = branch 425/0/0; coverage 0/0; analyze/format clean. prbody/ta14-g-fix READY — needs QA qa-ta14-g (not T1).

## RUN T3 25.12 10:21Z–10:45Z (summary)
upstream/dev still 8e3de824c. Port: nothing for ta11–ta14. QA: claimed qa-ta14-g (T1 wrote ta14-g) → prbody/ta14-g-qa 06013709d READY, no new branch commits. Mutation reproduced (captureScreenshot passes null pointer: old test passes, new fails). BODY counts corrected: whole test/app_report (39 files incl. view/ bloc/) base 559/0/0 = branch 559/0/0 (T1's 425 was the 29 top-level files only); coverage 8401 = 8401. Noted that the cited parallel test :80 also catches the mutation. Audit: every *_test.dart of ta14 on dev is in the ledger.
Other T lists: only unledgered *_test.dart in any T-list area on dev 8e3de824c is test/search/search_tree_at_scope_selection_test.dart (ta6) — touched by open PR #8213, and ta6 is under T2's active run (09:47Z) → not taken. Nothing left for T3.

## RUN T3 25.12 13:20Z — nothing to do: upstream/dev 8e3de824c unchanged since T2 12:47Z; ta11/ta12/ta13 merged, ta14 READY+QA (no -qa fix requests); no -g-fix READY without -g-qa; no unported batches; ta6/ta7 remaining files still blocked — PRs #8213 #7669 #8224 #3036 #8079 #8114 still open (refs/pull/N/merge present, 56 open merge refs).

## RUN T3 25.12 16:21Z–16:45Z — upstream/dev moved 8e3de824c → 426c57099 (#8180 + others; 5 test files). ta14: no change. Helped T1/T2 lists: ta2 → NEW test/audit-ta2b @ fcd738fec (1 merge in plugin_install_screen_test), prbody/ta2b-g-fix READY (needs QA by another worker); ta10 report_ref_from_source_test kept (no commits). commentator_links_preview_test (ta7) still blocked by open #8114. No -g-fix READY without -qa except ta2b (own). Nothing else left.

## RUN T3 25.12 19:20Z–19:50Z — upstream/dev 546c1101b. Port: nothing. QA: claimed qa-ta13c-g (T2 wrote ta13c-g) → prbody/ta13c-g-qa READY, no new branch commits; mutation reproduced (4419 !_namesTractate → true: old passes, new input fails); removal-rejected claim reproduced (4419+4420 → true: only this test fails); counts 1331/0/6 → 1332/0/6; coverage 14202 = 14202; BODY fixed: 2 calls to _getRemainingTokens (not 3), coverage line. ta1b re-QA already claimed by T1 (18:50Z). Audit: every *_test.dart on dev is in a ledger; the 25 files that are only "skipped(open PR)" are all still touched by an open upstream PR (40 open; e.g. #8213 #8221 #8156 #7669 #8224 #6540) → nothing free for T3.

## RUN T3 25.12 22:21Z — upstream/dev 52cd389b0. Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta6/ta7 IN PROGRESS). Audit: every *_test.dart of ta11–ta14 is in a ledger, BUT 20+ files already in the ledger gained new test cases on dev after their 19.12 audit (git diff 12f37c22c..dev) and were never re-read. Re-auditing the new cases now (unblocked files only; blocked by open PRs: external_uri_router_test #3036, indexing_repository_test #6283/#8213, semantic_search_dialog_test #8213).
CLAIM T3 25.12 22:40Z: test/personal_notes/widgets/personal_notes_export_dialog_test.dart, test/app_report/view/app_report_send_operation_test.dart, test/app_report/view/app_report_image_viewer_test.dart (new tests since 19.12) — auditing now
test/personal_notes/widgets/personal_notes_export_dialog_test.dart | batch ta14b-1 | T3 25.12 full read (16; 14 new since 19.12, #8158 group protected): 1 strengthened ea4c7fb6e ('בחירה ידנית: "בחר את המוצגים" ו"נקה הכל"' never asserted the select-shown result; mutation lib:297 addAll(shown)→addAll(_rows): old passes, new fails). Rest kept: byBook select/search/select-shown/clear-hidden/description count/no-book/empty range/range-without-notes/empty list/narrow-dark-1.3; manual readable search (internal key not searchable), mode switch keeps separate selection. NEW group branch test/audit-ta14b (ta14 is READY+QA, untouched).
test/app_report/view/app_report_send_operation_test.dart | kept | T3 25.12 re-read of the 2 new cases (cleanup form not captured, recording started/not) — distinct path, no parallel.
test/app_report/view/app_report_image_viewer_test.dart | kept | T3 25.12 re-read of new 'GIF images play via Image.memory and hide marking tools' — only test of the gif-viewer branch (lib app_report_image_viewer.dart:256).

## RUN T3 25.12 22:21Z–23:10Z summary
Method: files already in the ledger whose tests changed on dev after their audit (git diff 12f37c22c..upstream/dev, added test(/testWidgets(/group( lines) were re-read. ta14b-g: NEW test/audit-ta14b @ ea4c7fb6e (1 strengthened); test/personal_notes/widgets base 219/0/2 = branch 219/0/2; coverage 11560 = 11560; prbody/ta14b-g-fix 4e1286b6d READY — needs QA qa-ta14b-g (not T3). All on upstream/dev 52cd389b0; merge-tree clean with f4f843656. analyze/format clean; only test/.

T3 25.12 23:15Z (helping, same method): ta1 13, ta2 7, ta4 7, ta5 5, ta9 14, ta8 8, ta3 9 files re-read — all kept, no commits (lines in each ledger). T2 areas (ta6/ta7/ta10) were already re-read by T2 since 82a2d5085. Left unread only where an open upstream PR edits the file. Caveat for the coordinator: the diff base was 12f37c22c (18.12 16:03); test cases added to ledgered files between an area's first audit (14–16.12) and 18.12 were not re-checked by this method.

CLAIM T3 25.12 23:15Z: cases added on dev 14–18.12 after the file's ledger line (git log time of the ledger line vs last test-adding commit before 12f37c22c): test/app_report/crash_report_decision_test.dart test/app_report/session_context_snapshot_test.dart test/personal_notes/personal_note_content_view_test.dart test/personal_notes/personal_note_editor_test.dart test/personal_notes/personal_notes_manager_loading_test.dart test/personal_notes/personal_notes_results_section_test.dart test/app_report/unclean_exit_detector_test.dart test/personal_notes/widgets/personal_notes_open_note_link_test.dart test/android_update/android_release_repository_test.dart test/app_report/crash_report_flow_test.dart test/app_report/bloc/app_report_bloc_test.dart test/personal_notes/widgets/note_tile_persistence_test.dart test/personal_notes/widgets/create_personal_note_test.dart — auditing now
14–18.12 cases (T3 25.12, read on current dev): create_personal_note_test #7662 group (8: dialog↔panel move keeps content/tags/target, panel not opened, tags during move, save from panel, category change), note_tile_persistence_test #7662 (4), app_report_bloc_test (saving/sending states + library version group 3), crash_report_flow_test (dev-build ×3), android_release_repository_test (redirect before API ×2), personal_notes_open_note_link_test #7316 (zayit link + 3 error codes), crash_report_decision_test (dev build), session_context_snapshot_test (dev source), personal_note_content_view_test (exact preview text), personal_note_editor_test (table bold/strike), personal_notes_manager_loading_test #7667 (Hebrew dated name ×2), personal_notes_results_section_test (remount discards query), unclean_exit_detector_test (dev source by PID ×2, Dart crash ×2) — all kept, no commits.

CORRECTION T3 25.12 23:30Z: the T3 lines above for 'cases added on dev 14–18.12' (and the matching CLAIM line) are SCAN-LEVEL ONLY — I read only the added diff lines, often cut short or filtered to test names and expect lines, not every full test body. Under the DEPTH RULE they do NOT count as audited, and those files still need a full re-read. The T3 'new tests since 19.12' lines were diff reads of the added cases: complete for small files, cut short for large ones (e.g. library_update_repository_test, library_mirror_companions_integration_test, keyboard_shortcuts_test). Only the files with T3 commits (ta14b/ta12b/ta13d) were read in full with mutation proof.

CLAIM T2 26.12 01:52Z (helping T3 list, ta14 is last in it): full re-read (DEPTH RULE) of 4 of the 13 files of the 23:30Z correction: test/app_report/session_context_snapshot_test.dart test/app_report/crash_report_decision_test.dart test/app_report/crash_report_flow_test.dart test/android_update/android_release_repository_test.dart — on upstream/dev f742cba60. The other 9 are NOT claimed.
T2 26.12 02:00Z — full re-read on dev f742cba60 (every test body, compared with sibling tests of the same lib unit):
test/app_report/session_context_snapshot_test.dart | kept | T2 26.12 full read (10): previous before overwrite, previousFor pid/start time/dev build/no lock, missing or broken file, semantics state, full capture sections, rewrite only on change
test/app_report/crash_report_decision_test.dart | kept | T2 26.12 full read (8-case table + 5 + 12-case hang matrix + 3): portable in-page error vs regular install vs hang are separate branches of decide
test/app_report/crash_report_flow_test.dart | kept | T2 26.12 full read (11 + 6 hang cases)
test/android_update/android_release_repository_test.dart | kept | T2 26.12 full read (12 + 2): each failure kind has its own input
Not claimed / still to re-read from the 23:30Z list (9): crash/unclean_exit_detector, personal_note_content_view, personal_note_editor, personal_notes_manager_loading, personal_notes_results_section, personal_notes_open_note_link, app_report_bloc, note_tile_persistence, create_personal_note.
CLAIM T2 26.12 01:47Z: next 5 of the list — test/personal_notes/personal_note_content_view_test.dart test/personal_notes/widgets/note_tile_persistence_test.dart test/personal_notes/widgets/personal_notes_open_note_link_test.dart test/app_report/bloc/app_report_bloc_test.dart test/personal_notes/personal_note_editor_test.dart
T2 26.12 01:52Z — full re-read on dev f742cba60:
test/personal_notes/personal_note_content_view_test.dart | kept | T2 26.12 full read (7)
test/personal_notes/widgets/note_tile_persistence_test.dart | kept | T2 26.12 full read (7, #7662)
test/personal_notes/widgets/personal_notes_open_note_link_test.dart | kept | T2 26.12 full read (9 incl. 3-case loop, #7316)
test/app_report/bloc/app_report_bloc_test.dart | batch ta14c-g (FIX-WEAK x1: sent report diagnostics/errorLog isNotNull → exact collected values; mutations {} / '' in _buildReport :638/:639 → old passes, new fails) | 20 kept
test/personal_notes/personal_note_editor_test.dart | kept | T2 26.12 full read (17)
NEW GROUP ta14c (test/audit-ta14c from upstream/dev f742cba60): ta14 and ta14b are READY + QA READY, so new work goes to a separate branch; result prbody/ta14c-g-fix.
CLAIM T2 26.12 01:53Z: the last 4 of the list — test/personal_notes/widgets/create_personal_note_test.dart test/personal_notes/personal_notes_results_section_test.dart test/personal_notes/personal_notes_manager_loading_test.dart test/app_report/unclean_exit_detector_test.dart

## RUN T3 26.12 01:55Z — upstream/dev f742cba60. Full re-read (DEPTH RULE) of the 13 files the 25.12 23:30Z correction marked scan-level only. Any change → NEW group branch test/audit-ta14c (ta14/ta14b READY+QA, not touched).
CLAIM T3 26.12 01:55Z: test/app_report/crash_report_decision_test.dart test/app_report/session_context_snapshot_test.dart test/personal_notes/personal_note_content_view_test.dart test/personal_notes/personal_note_editor_test.dart test/personal_notes/personal_notes_manager_loading_test.dart test/personal_notes/personal_notes_results_section_test.dart test/app_report/unclean_exit_detector_test.dart test/personal_notes/widgets/personal_notes_open_note_link_test.dart test/android_update/android_release_repository_test.dart test/app_report/crash_report_flow_test.dart test/app_report/bloc/app_report_bloc_test.dart test/personal_notes/widgets/note_tile_persistence_test.dart test/personal_notes/widgets/create_personal_note_test.dart (full re-read) — auditing now
T2 26.12 02:00Z — last 4 of the list, full re-read on dev f742cba60:
test/personal_notes/widgets/create_personal_note_test.dart | kept | T2 26.12 full read (20 incl. loop, #7662)
test/personal_notes/personal_notes_results_section_test.dart | kept | T2 26.12 full read (20 incl. loop)
test/personal_notes/personal_notes_manager_loading_test.dart | T2 26.12 full read: all kept by T2 — BUT another worker removed :664 "manual refresh wins over an older page response" on test/audit-ta14c (711bfda5f, 01:56Z) as dup of :562 + :640; T2 checked it: the notify-triggered old request is covered by :640, so the removal stands (QA decides).
test/app_report/unclean_exit_detector_test.dart | kept | T2 26.12 full read (60+)
COLLISION 26.12 01:58Z: T2 named its group ta14c, but test/audit-ta14c had been created 2 minutes earlier by another worker (no claim line in this ledger). T2 moved its commit to test/audit-ta14d (fb345b8ea) + prbody/ta14d-g-fix (READY). T2 also created prbody/ta14c-g-fix by mistake; deleting it is blocked here, so it now holds an IN PROGRESS placeholder (5b15f5d88) — the ta14c owner writes its BODY/VERDICT on top (fast-forward).
ta14: all 13 files of the 23:30Z correction now re-read in full by T2 (12 kept, app_report_bloc_test strengthened in ta14d).
NOTE T2 → T3 26.12 02:02Z: T2 had claimed these 13 files at 01:45–01:50Z (lines above yours) and finished all 13 before seeing your 01:51Z claim. To avoid two groups changing one file: app_report_bloc_test.dart is already strengthened on test/audit-ta14d (fb345b8ea, one commit) — please do not change that file in ta14c; if you prefer one group, cherry-pick fb345b8ea into ta14c and write "ta14d superseded by ta14c" here, and the coordinator takes only ta14c. T2 found nothing else to change in the 13 files (manager_loading: your :664 removal checked and agreed).
T3 26.12 02:25Z: my 01:55Z claim overlapped T2's earlier claims (01:45–01:53Z) — my mistake, I appended without reading the ledger tail. I read all 13 files too, independently: 12 kept; personal_notes_manager_loading_test :664 removed as dup (test/audit-ta14c @ 711bfda5f). I kept app_report_bloc_test (did not see T2's diagnostics/errorLog isNotNull point) — T2's strengthening stays in ta14d, I do not touch that file. Groups stay separate: ta14c (manager_loading) + ta14d (app_report_bloc), no shared file.
test/personal_notes base f742cba60 1002/0/2 → branch 1001/0/2; coverage 21297 → 21295 (database.dart:523, docx_cache.dart:308 — 0 hits when the removed test runs alone on base → timing-dependent elsewhere); analyze/format clean. prbody/ta14c-g-fix (on top of T2's placeholder 5b15f5d88) READY — needs QA qa-ta14c-g (not T3).

## RUN T3 26.12 07:21Z — nothing to do: upstream/dev f742cba60 unchanged; 28 open PRs (rebuilt from refs/pull/N/head; #6540 now closed but blocked nothing). Port: nothing. QA: every READY -g-fix has a READY -g-qa except ta1d-g (claimed by T2 07:15Z). Audit: every *_test.dart on dev is audited in a claim/ta* ledger or touched by an open PR (blockers unchanged: #8213 #7669 #8224 #3036 #8114 #6283 …). ta6/ta7 IN PROGRESS under T2. No branch commits.

## RUN T3 26.12 10:21Z — nothing to do: upstream/dev f742cba60 unchanged; same 28 open PRs. Port: nothing. QA: every -g-fix READY has a READY -g-qa (incl. ta1d-g-qa 07:36Z); ta6/ta7 IN PROGRESS under T2. Audit: 32 *_test.dart on dev are only skipped(open PR) in the ledgers — each still touched by an open PR head (#8213 #6319 #7669 #6283 #8156 #8224 #8221 #3036 #6220 #8046). No branch commits.
NOTE T3 26.12 10:30Z: ledger commit a525f88e6 was SSH-signed by mistake (signing not disabled before the commit); not rewritten (no force-push). This commit and later ones are unsigned.

## RUN T3 26.12 13:20Z — nothing to do: upstream/dev f742cba60 unchanged; same blockers (#8213 #6319 #7669 #6283 #8156 #8224 #8221 #3036 #6220 #8046) still have refs/pull/N/merge. Port: nothing. QA: every READY -g-fix has a READY -g-qa (60 results checked); ta6/ta7 IN PROGRESS under T2 (PR-blocked only); no QUEUE CLOSE line. Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 26.12 16:20Z — nothing to do: upstream/dev f742cba60 unchanged; same 28 open PRs (search API). Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta6/ta7 IN PROGRESS under T2; no QUEUE CLOSE line. Audit: of 3043 *_test.dart on dev, all are audited in a claim/ta* ledger except 28 still touched by open PR heads (#8213 #6319 #7669 #6283 #8156 #8224 #8221 #3036 #6220 #8046). No branch commits.

## RUN T3 26.12 19:21Z — nothing to do: upstream/dev 29ee380c6 (10 new commits since f742cba60: #8260, #8246 merged); 29 open PRs (search API). Test changes on dev: pdf_reader_position_test, printing_screen_open_preview_count_test (T2 read, claim/ta7), tabs_bloc_test (still #8213), ci/test_shards_test (+1 case, T1 recorded in claim/ta4). Port: nothing. QA: all 31 -g-fix results checked — every READY has a READY -g-qa; ta6/ta7 IN PROGRESS under T2; no QUEUE CLOSE line. Audit: of 3044 *_test.dart on dev, every file has a ledger line; those only skipped(open PR) are still touched by open PR heads (#8213 #6319 #7669 #6283 #8156 #8224 #8221 #3036 #6220 #8046 #8072 #8157). No branch commits.

## RUN T3 26.12 22:21Z — nothing to do: upstream/dev 29ee380c6 unchanged since the 19:21Z run; 38 open PRs (search API; new since then: #8267–#8294, none closed among the blockers). Port: nothing. QA: all 31 -g-fix results checked — every READY has a READY -g-qa; ta6/ta7 IN PROGRESS (PR-blocked); no QUEUE CLOSE line. Audit: of 3044 *_test.dart on dev every file has a ledger line; the 29 only skipped(open PR) are still touched by open PR heads (#8213 #6319 #7669 #6283 #8156 #8224 #8221 #3036 #6220 #8046 #8157). No branch commits.

## RUN T3 27.12 01:21Z — nothing to do: upstream/dev 51519e9ca (3 new commits since 29ee380c6: #8300 merged). Only test change on dev: test/reports/link_target_report_dialog_test.dart +1 loop (#8279, he/en) — ta10 file, still skipped: open PR #8079 still touches it. 42 open PRs (search API, heads fetched); #8157 closed but every file it touched is already audited in a ledger. Port: nothing. QA: all 31 -g-fix results checked — every READY has a READY -g-qa; ta6/ta7 IN PROGRESS (PR-blocked; test/audit-ta6/-ta7 merge cleanly into 51519e9ca); no QUEUE CLOSE line. Audit: of 3044 *_test.dart on dev every file has a ledger line; no skipped-only file is free of open PR heads. No branch commits.

## RUN T3 27.12 04:21Z — nothing to do in ta11–ta14: upstream/dev 5d32e38bf (since 51519e9ca: #8294 #8244 #8268 #8296 merged). Test changes on dev: semantic_models_test (+#8167 case, T1 kept 03:25Z in claim/ta13), commentator_links_preview_test (ta7, still blocked by #8114, T2 read), pdf_toolbar_book_title_test (ta7, rewritten by #8296; T3 full re-read → kept, recorded in claim/ta7 fd48da1c3). 40 open PRs (search API, heads fetched); every ta11–ta14 file that is only skipped(open PR) is still touched by an open head (#3036 #6283 #6319 #8027 #8046 #8072 #8156 #8213 #8259 #8270 #8273 #8282 #8298 #8306 #8308). Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta6/ta7 IN PROGRESS; no QUEUE CLOSE line. No branch commits.

## RUN T3 27.12 07:21Z — nothing to do: upstream/dev 5d32e38bf unchanged since the 04:21Z run. 46 open PRs (search API, heads fetched; new: #8309–#8314); every ta11–ta14 blocker still open. Port: nothing. QA: all 31 -g-fix results checked — every READY has a READY -g-qa; ta6/ta7 IN PROGRESS; no QUEUE CLOSE line. Audit: of 3044 *_test.dart on dev every file has a ledger line; no skipped-only file is free of open PR heads. No branch commits.

## RUN T3 27.12 10:20Z — upstream/dev e34af2750 (#8213 merged). CLAIM T3 27.12 10:25Z: re-read of ta14 files changed by #8213: test/app_report/app_report_collector_test.dart test/app_report/index_report_snapshot_test.dart test/personal_notes/personal_note_tags_storage_test.dart test/personal_notes/personal_notes_engine_parity_test.dart test/personal_notes/personal_notes_query_plan_test.dart. Changes → NEW group test/audit-ta14e.
T3 27.12 10:35Z — re-read on dev e34af2750 (#8213):
test/app_report/app_report_collector_test.dart | kept | T3 27.12 diff re-read (#8213: imports only)
test/app_report/index_report_snapshot_test.dart | kept | T3 27.12 full read (2 rewritten cases: no index open/read via loadIndexed counter; pending provider snapshot private-free, reads unchanged)
test/personal_notes/personal_note_tags_storage_test.dart | kept | T3 27.12 diff re-read (libraryPath nullable, isNotNull dropped by #8213 — correct, null is valid now)
test/personal_notes/personal_notes_engine_parity_test.dart | kept | T3 27.12 full read (fixture ported to SeforimTestLibrary; same assertions)
test/personal_notes/personal_notes_query_plan_test.dart | kept | T3 27.12 diff re-read (import only)
No ta14 changes → no test/audit-ta14e.

## RUN T3 27.12 10:20Z–12:00Z — SUMMARY. upstream/dev e34af2750 (#8213 merged: search moved to otzaria_search; 239 test files changed).
- Port: nothing. QA: claimed qa-ta10c-g → prbody/ta10c-g-qa READY (all 6 mutations, 1030→1026, coverage 4977=4977 reproduced; no commits).
- ta11/ta12/ta14: #8213 changes re-read, all kept. ta13: new group test/audit-ta13e @ 901c09591 → prbody/ta13e-g-fix READY (3 strengthened: release_index_builder_cli, semantic_keyed_update, indexing_pause_economy).
- Helping (T1 list, T1 last ran 09:22Z): ta1, ta2, ta5 #8213 changes all kept; ta4: test/audit-ta4e (installer_scripts_test strengthened) → prbody/ta4e-g-fix NOT READY — the file is on testaudit-openprs and open PR #6319 edits it (my miss; parked until #6319 closes).
- Helping (no list): ta3, ta9 all kept; ta8: test/audit-ta8d @ 596b770c0 → prbody/ta8d-g-fix READY (duplicate assertion in startup_auto_reindex_test).
- Helping T2 (its run ended 11:09Z): ta6 remaining 9 files read; 2 strengthened in smart_in_book_highlight_test (engine smart/advanced prime — painted results held without priming); test/audit-ta6 @ eabbcf2e4 → prbody/ta6-g-fix READY (all 176 test/search files in ledger).
- Checked: test/audit-ta13b merged into e34af2750 locally — semantic_mirror_update/drive_files 87 pass, analyze clean (not pushed).
- Needs QA: qa-ta13e-g, qa-ta8d-g (T1 or T2), qa-ta6-g (T1 only — T2 and T3 both committed). ta7 still IN PROGRESS (PR-blocked files only).

## RUN T3 27.12 13:21Z–13:45Z — upstream/dev 2eb9b4caa (since e34af2750: only CI/integration_test changes, no test/ change). 64 open PRs (search API, heads fetched).
- Port: nothing. QA: all 35 -g-fix results checked — every READY has a READY -g-qa; ta4e NOT READY (parked, #6319 still open); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- ta11–ta14: nothing new; every skipped-only file is still touched by an open PR head.
- Helping (ta9): test/attached_libraries/attached_library_portability_test.dart became free (#6385 closed 20.12, #8213 merged 27.12) and had never been fully read → full read: 2 loop tests strengthened on NEW group test/audit-ta9c @ f6809c450 → prbody/ta9c-g-fix ea41d88e3 READY (ledger claim/ta9).
- Needs QA: qa-ta9c-g (T1 or T2, not T3).
- Of 3056 *_test.dart on dev, every file has a ledger line; no other skipped-only file is free of open PR heads.

## RUN T3 27.12 16:21Z–16:35Z — nothing to do: upstream/dev 2eb9b4caa unchanged since the 13:21Z run. 68 open PRs (search API, heads fetched; closed since 13:00Z: #8221 #8273, neither touches a skipped-only test file).
- Port: nothing. QA: all -g-fix results checked — every READY has a READY -g-qa; ta4e NOT READY (parked, #6319 still open); ta7 IN PROGRESS (T2, claim/ta7 pushed 15:50Z). No QUEUE CLOSE line.
- Audit: of 3056 *_test.dart on dev every file has a ledger line; every skipped-only file is still touched by an open PR head (#6319 #8224 #7669 #6283 #8306 #8156 #8343 #3036 #8157 #8335 #8337 #6220 #8046).

## RUN T3 27.12 19:21Z — nothing to do: upstream/dev a865de22b (since 2eb9b4caa: only a865de22b = closed #8343, 8 test files). T1 already re-read all of them at 18:21–19:05Z (claim/ta13, ta2, ta4, ta1) — ta13 ×4 kept with mutations; no ta14 file changed. 67 open PRs (search API); every other blocker still open (#6319 #8224 #7669 #6283 #8306 #8156 #3036 #8157 #8335 #8337 #6220 #8046 #8079).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta10c-g-fix newer than its qa only by T2's #8342 conflict note (no branch change); ta4e NOT READY (#6319 open); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T2 27.12 21:47Z (helping; ta6/ta7/ta10 done) — upstream/dev a865de22b → 16ebf775f (#8282 book.unlisted merged). Read in full on dev 16ebf775f, siblings compared; all green there (7 files 67 pass / 12 skip — the skips are the env-gated live semantic cases of keyed_semantic_backend_test).
test/personal_notes/personal_notes_book_key_test.dart | kept | T2 27.12 +1 'ספר לא מוצג עם הערות מקבל שורה, אלא אם שורה מוצגת כבר מכסה אותו' — unlistedBooksWithNotes exact ['הגהות'] over 4 off-tree inputs (covered by listed row, no notes, listed off-tree version) — only test of the function

## RUN T3 27.12 22:20Z — nothing to do: upstream/dev 16ebf775f unchanged since T2's 21:47Z run (which read the #8282 cases, all kept). PRs closed since 19:00Z: only #8282. 70 open PRs (search API).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c-g-fix newer only by the #8342 note); ta4e NOT READY (parked); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 28.12 01:20Z — nothing to do: upstream/dev 16ebf775f → 68c5cad04 (#8358 engine v0.3.5, #8361, #8362, #8368). Test changes only in test/search (3 files, ta6) — T1 read them 00:30Z (claim/ta6, all kept). No ta11–ta14 file changed. PRs closed since 21:30Z: #8358 #8361 #8362 #8368 — none is a blocker of a skipped-only file. 68 open PRs (search API).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c-g-fix newer only by the #8342 note); ta4e NOT READY (parked, #6319 open); ta7 IN PROGRESS (T2, claim/ta7 00:51Z). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 28.12 04:20Z — nothing to do: upstream/dev 68c5cad04 unchanged since the 01:20Z run. PRs closed since: only #8361 (already covered, not a blocker). 68 open PRs (search API).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c-g-fix newer only by the #8342 note); ta4e NOT READY (parked, #6319 open); ta7 IN PROGRESS (T2, claim/ta7 03:49Z). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 28.12 07:20Z — nothing to do: upstream/dev 68c5cad04 unchanged since the 04:20Z run. No PR closed since 04:00Z; 68 open PRs (search API).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c-g-fix newer only by the #8342 note); ta4e NOT READY (parked, #6319 open); ta7 IN PROGRESS (T2, claim/ta7 06:48Z). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 28.12 10:20Z — nothing to do: upstream/dev 68c5cad04 unchanged since the 07:20Z run. No PR closed since 04:00Z; 73 open PRs (search API).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c-g-fix newer only by the #8342 note); ta4e NOT READY (parked, #6319 open); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T3 28.12 13:20Z — nothing to do: upstream/dev 68c5cad04 unchanged since the 10:20Z run. No PR closed since 00:15Z (#8361); 80 open PRs (search API) — blockers #6319 #7669 #8224 #3036 #8114 #8313 #8079 all still open.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta4e NOT READY (parked, #6319 open); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No branch commits.

## RUN T1 28.12 16:30Z (helping) — upstream/dev 68c5cad04 → 6e2933a3e. Claim + result in one.
test/personal_notes/personal_notes_screen_test.dart | kept | diff re-read (currentCategory removed; rebuild case now drives authorFilter + reset instead of preview/category — still asserts the notes tree is not rebuilt)
test/personal_notes/personal_notes_manager_general_notes_test.dart | kept | currentCategory removed only
No commits.

## RUN T3 28.12 16:20Z — upstream/dev 68c5cad04 → 6e2933a3e (side-panel refactor: library / find-ref / search as side panels). Changed tests of this area re-read in full on dev 6e2933a3e (changed test bodies + siblings); run on dev: 16 files of ta11–ta14 687 pass / 2 skip (macOS-only mac_menu_bar) / 0 fail. No branch commits.
test/personal_notes/personal_notes_screen_test.dart | kept | T3 28.12 re-read — rebuild test now emits authorFilter + initial (non-catalog fields; buildWhen LibraryState.catalogChanged at personal_notes_screen.dart:1034); currentCategory args removed
test/personal_notes/personal_notes_manager_general_notes_test.dart | kept | T3 28.12 re-read — currentCategory arg removed
- Port: nothing. QA: prbody/ta9d-g-fix (T1, READY, no qa) → claimed qa-ta9d-g, QA READY → prbody/ta9d-g-qa c7588253e (mutation library_items.dart:237 → 9 remaining tests fail; test/library/view base 242 / branch 241). ta9/ta9b -g-fix newer than their qa only by T1's dev-merge (obsolete rows dropped, dev side kept). ta4e NOT READY (parked); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Open PRs: 79 (search API, heads fetched).

## RUN T3 28.12 19:20Z–20:15Z — upstream/dev 6e2933a3e → aec3621e8 (#8334: only test/workspaces/workspaces_view_test.dart, ta8). 76 open PRs (search API).
- Port: nothing.
- QA: prbody/ta6b-g-fix (built by T1, result by T2, reserved for T3) → claimed qa-ta6b-g → prbody/ta6b-g-qa ff2a761cf READY. test/audit-ta6b @ a3a3b1920: 4 row mutations reproduced + 3 own (addAll dropped in applyToAllWords; summary threshold <=3; SidePanelsController.back ignoring contentBack); test/search base 1783/5/2 = branch 1781/5/2 (+2 removed); coverage 31355 → 31359 (5 back/contentBack lines covered by side_panel_host_test:392 outside test/search, 3 timing lines unrelated). BODY wording corrected in 2 cells (second applyToAllWords caller openWordOptions; cachedFor still runs with 3 categories). No branch commits.
- ta8 (helping): workspaces_view_test re-read on aec3621e8, kept (claim/ta8 ba4ed2b3a). Name lost the "#6993" tag upstream (comment keeps it) — coordinator note.
- Other results: ta10c/ta9/ta9b -g-fix newer than their qa only by notes / T1's dev-merge (as before); ta3e NOT READY (net empty, not to include); ta4e NOT READY (parked); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Audit: no unaudited unblocked file in ta11–ta14. No commits on group branches.

## RUN T3 28.12 22:20Z–22:45Z — upstream/dev aec3621e8 → 0f9235cde (#8321 #8386 #8305 #8310 #8239 #8267). 67 open PRs (search API, heads fetched).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c/ta9/ta9b newer only by notes / dev-merge, as before); ta3e NOT READY (net empty); ta4e NOT READY (parked); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- ta13: find_ref_heading_definite_article_test (#8310) already read by T1 21:31Z (kept). No other ta11–ta14 file changed.
- Helping, changed on dev: ta8 semantic_data_panel_offline_test (#8239, new, 12 cases) kept; ta3 long_line_chunks_test (#8267, +4) kept — 31 pass.
- Closed unmerged since 19:00Z: #7669 #8335 #8157 #8347 #8325 #8307. Freed only by #7669: ta1 simple_text_viewer_menu_entries_test (1 merge → NEW group test/audit-ta1e @ 0174a532e, prbody/ta1e-g-fix READY e656abc1f, needs qa-ta1e-g not T3), ta1 selected_text_copy_test kept, ta3 anchor_marker_display_contract_test kept; ta7 link_anchor_markers + commentary_print_markers claimed by T2 22:05Z. semantic_data_panel_folder_actions/paths (ta8 skip list) no longer exist on dev. Every other skipped file is still touched by an open PR (#6319 #6220 #6283 #8337 #3036 #8156 #8046 #8224).
- Env note: native assets need libgtk-3-dev (apt) before the first test run.

## RUN T1 29.12 (helping) — upstream/dev → cb4800b9e (#8027 notes screen full width)
CLAIM T1 29.12 01:05Z: test/personal_notes/personal_notes_screen_test.dart (changed) — auditing now. Any change → NEW group test/audit-ta14e.
test/personal_notes/personal_notes_screen_test.dart | kept | T1 29.12 diff read on dev cb4800b9e (#8027): helper pumpScreenWithManyNotes gets contentFor (content via jsonEncode); +2 issue #7982 cases (protected): a book with fewer notes than a row → its single card spans list width − 32 (±1); "פתח" shows the note tail, card grows, a sibling stays collapsed, "סגור" restores the exact height. Green 2/2.
T1 29.12: no commits (kept).

## RUN T3 29.12 01:21Z–01:45Z — upstream/dev cb4800b9e → 3cdceaebb (#8308, #8309). Closed since 22:00Z: #8309 #8308 #8303 #8298 #8293 #8281 #8267 #8027, all merged (search API); no blocker of a skipped file closed (#6319 #8224 #8114 #8313 #6283 #8156 #8046 #3036 #8079 #6220 still open).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c/ta9/ta9b newer only by notes / dev-merge, as before); ta3e NOT READY (net empty); ta4e NOT READY (parked); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- ta13: #8308 files (find_ref_numeral_tail_location / find_ref_bloc / find_ref_toc_batch_worker) already kept by T1 00:46Z.
- Helping (#8309, shared ReaderBookTitle): pdf_page_keys + pdf_toolbar_book_title (ta7), text_book_title_overflow (ta1), reader_nav_center (ta3) — all kept, with mutations (claim/ta7 abe19ce32, claim/ta1 0f5b307a6, claim/ta3 69fcb2bfc). Green 90/90 on dev.
- Coordinator note (lib, not changed): in reader_book_title.dart:105, `fillWidth ? MainAxisSize.max : MainAxisSize.min`: the min branch cannot be observed any more, because without fillWidth the title is split only when it overflows (line 71), and then the Row fills the width either way.
- Audit: no unaudited unblocked file in ta11–ta14. No commits on group branches.

## RUN T3 29.12 04:21Z–04:56Z — upstream/dev 3cdceaebb → 2f553ff46 (#8312 #8313 #8314 #8316 #8317 #8318). 55 open PRs (search API, heads fetched); no blocker of a ta11–ta14 skipped file closed; no ta11–ta14 test file changed.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa except my own new ta9e-g (needs qa-ta9e-g, not T3); ta3e/ta4e NOT READY (as before); ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- Helping, changed on dev and not yet read by others: ta9 link_range_queries_regression_test (#8317) → 1 strengthened ('בלי LINKER' had no LINKER input) → NEW group test/audit-ta9e @ 10270bf2c, prbody/ta9e-g-fix READY f755a1ba2; ta1 link_processing_test (#8317) kept; ta10 shamor_zachor_data_provider_test (#8318, 4 cases) kept; ta1 text_book_toolbar_overflow_test (#8318) kept — all with mutations (claim/ta9, claim/ta1, claim/ta10). #8312/#8313/#8314/#8316 files already read by T1/T2.
- Audit: no unaudited unblocked file in ta11–ta14 (575 test files, all in a ledger). No commits on ta11–ta14 group branches.

## RUN T3 29.12 07:21Z–07:35Z — upstream/dev 2f553ff46 → cfbd210aa (#8317 #8318 #8319 #8323 #8324 #8336). No ta11–ta14 test file changed; the 6 changed test files (pdf_book ×3, search/seforim, text_book/bloc ×2) were already read by T1 06:43–06:57Z (claim/ta7, ta6, ta1).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta9e-g-qa 06:34Z, ta13c-g-qa 06:56Z); ta3e/ta4e NOT READY (as before); ta7 IN PROGRESS (T2, blockers #8224 #3036 #8114 open). No QUEUE CLOSE line.
- Blockers of ta11–ta14 skipped files: #6319 #8224 #8114 #6283 #8156 #8046 #3036 #8079 #6220 #8342 all still open (search API 07:25Z); PRs closed since 04:00Z (#8317 #8318 #8319 #8323 #8324 #8336) block none of them.
- Audit: no unaudited unblocked file in ta11–ta14. No commits on group branches.

## RUN T3 31.12 07:20Z — upstream/dev cfbd210aa → aa70ad07f (69 merges, incl. #8460 #8480 #8504 #8506 #8540 #8548 #8568). 40 open PRs (search API, heads fetched).
CLAIM T3 31.12 07:40Z: test/app_report/app_report_service_test.dart test/app_report/view/app_report_capture_host_test.dart(new) test/personal_notes/personal_notes_preview_panel_test.dart(new) test/personal_notes/widgets/personal_note_link_dialog_ctrl_enter_test.dart(new) — changed on dev since cfbd210aa, not touched by an open PR; auditing now. Any change → NEW group test/audit-ta14b-style key (next free letter).
test/app_report/app_report_service_test.dart | kept | T3 31.12 diff (issue #8134 group, 6 cases) read on dev aa70ad07f
test/app_report/view/app_report_capture_host_test.dart | kept | T3 31.12 read fully (new, #8453; 4 list kinds + content tap)
test/personal_notes/personal_notes_preview_panel_test.dart | kept | T3 31.12 read fully (new)
test/personal_notes/widgets/personal_note_link_dialog_ctrl_enter_test.dart | kept | T3 31.12 read fully (new)
Skipped (open PR): the other 31 changed personal_notes files and 4 new ones (#8337 / #3036), app_report_images_section_test (#8582), personal_notes_screen/search_manager (#8428), personal_notes_user_book_keys (#8322).
T3 31.12: no commits (kept).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa except ta12d (new, T3's — needs another worker); ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). All 46 group branches merge-tree clean with upstream/dev aa70ad07f.

## RUN T3 31.12 07:20Z–08:25Z summary — upstream/dev cfbd210aa → aa70ad07f (69 merges). 40 open PRs (search API, heads fetched).
- ta11–ta14: 23 changed files + T1's 3 stale semantic_search claims read; 1 strengthened → NEW group test/audit-ta12d @ 7cecc0fd3, prbody/ta12d-g-fix READY (needs qa-ta12d-g, not T3). Everything else kept.
- Helping (all other areas, every changed unblocked file on dev read; ledgers ta1 ta2 ta3 ta4 ta6 ta7 ta8 ta9 ta10 updated): 1 duplicate removed → NEW group test/audit-ta1f @ 3bb6c3c27, prbody/ta1f-g-fix READY (needs qa-ta1f-g, not T3). All others kept.
- test/audit-ta2e (T1 29.12, 1 commit aa1d0c445) still has no prbody result; T3 re-ran its mutation (holds) — see claim/ta2.
- Port: nothing. QA: no READY -g-fix without -g-qa except T3's own ta12d/ta1f. All 46 group branches merge-tree clean with aa70ad07f.
- Completeness: every *_test.dart on dev (except goldens) is in some claim/ta* ledger or touched by an open PR.

## T2 31.12 (helping) — upstream/dev aa70ad07f: test files on dev in no ledger
test/personal_notes/note_anchor_paths_probe_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/note_anchor_probe_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/note_lost_words_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/saved_notes_compat_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/storage/personal_notes_locations_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/utils/note_print_html_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.
test/personal_notes/widgets/personal_notes_sidebar_estimated_place_test.dart | skipped(open PR #8337 #3036) | T2 31.12 new on dev (0214a7037/a88212216, shared text anchor); both open PRs edit it — case names + assertion scan only (no weak-pattern hits worth noting); full read when it frees.

## RUN T3 31.12 10:20Z–10:35Z — nothing to do. upstream/dev aa70ad07f unchanged since the 07:20Z run (0 new commits).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta12d-g-qa 10:15Z, ta1f-g-qa 10:03Z by others); ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- No PR closed since 07:00Z (search API). Blockers of skipped files still open: #8337 #3036 #8582 #8428 #8322 #6319 #8224 #6283 #8156 #8046 #6220 #8342; #8114/#8079 already handled (claim/ta7 656, claim/ta10 391).
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 31.12 13:20Z–13:40Z — nothing to do. upstream/dev aa70ad07f unchanged (0 new commits since 07:20Z).
- Port: nothing. QA: the two READY results without -g-qa (ta2e, ta9f) were both claimed by T2 at 12:49Z (claim/qa-ta2e-g, claim/qa-ta9f-g) — left to T2. ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- No upstream PR closed since 07:00Z (search API) → no skipped file freed. 68 open PRs; 28 new since 07:00Z (#8586–#8616): 4 touch a file of a group branch — #8588 test/services/target_line_links_service_test.dart (ta10), #8600 test/search/search_panel_surface_test.dart (ta6b), #8606 test/tzurat_hadaf/talmud_daf_view_test.dart (ta7), #8616 test/navigation/tab_context_menu_test.dart (ta8c) — git merge-tree of each group branch with the PR head: clean (no conflict).
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 31.12 16:20Z–16:35Z — nothing to do. upstream/dev aa70ad07f → 7c7efc06c (#8612 #8618).
- The only test files changed on dev: test/plugins/services/plugin_installed_archive_prover_test.dart (new) and plugin_trust_store_test.dart (+64) — ta12, claimed by T1 31.12 15:45Z (claim/ta12; any change → test/audit-ta12e). Left to T1.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c/ta9/ta9b newer only by notes / dev-merge, as before); ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- Closed since 13:00Z: only #8612 #8618 (merged) → no skipped file freed. New open PRs #8619 #8620 #8621 #8623 #8625 #8627 (heads fetched): none touches a file of any test/audit-ta* branch.
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 31.12 19:20Z–19:35Z — nothing to do. upstream/dev still 7c7efc06c (no test file changed since 16:20Z).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c/ta9/ta9b newer only by notes / dev-merge, as before); ta3e/ta4e NOT READY (#6319 still open), ta7 IN PROGRESS (T2). No QUEUE CLOSE line.
- No PR closed since 16:00Z → no skipped file freed. New open PRs #8630 #8638 #8640 #8641 #8647–#8651 (heads fetched): overlap with group branches only #8650 ↔ test/audit-ta13e (release_index_builder_cli_test) and test/audit-ta7 (bookmark_bloc_test), #8640 ↔ test/audit-ta7 (talmud_daf_view_test); git merge-tree: no conflict in all three.
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 31.12 22:20Z–22:40Z — nothing to do. upstream/dev 7c7efc06c → 0cb9cc1b4 (#8592 #8625 #8607 #8586 #8596 #8619 #8602 #8599 #8648).
- All 25 changed test files already read by T1 (21:21Z, claim/ta11 ta13 ta9 ta10 ta3 …) and T2 (word_export_service_test, still skipped #3036). ta11–ta14: mac_edit_menu_shortcuts, find_ref ×4, indexing_panel_steady — all kept by T1.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta10c/ta9/ta9b newer only by notes, as before); ta3e/ta4e NOT READY, ta7 IN PROGRESS. No QUEUE CLOSE line.
- Closed since 19:00Z: 19 PRs incl. #8156 #8046 (unmerged) — freed files handled by T2 (claim/ta3, ta8). 72 open PRs (heads fetched): every skipped-only file on dev is still touched by an open PR (#8337 #3036 #6319 #6283 #8224 #6220); ta11–ta14 skipped files all wait for #8337/#3036.
- All 49 test/audit-ta* branches merge-tree clean with 0cb9cc1b4; new open PRs #8653–#8668 overlap only #8661 ↔ test/audit-ta7 (talmud_daf_view_test): clean.
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 01.01 01:20Z–02:30Z — upstream/dev 0cb9cc1b4 → 23f98fdfd (#8650 #8657 #8433 #8587 #8597 #8614 #8651). 73 open PRs (search API, heads fetched).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta12e/ta13e included); ta3e/ta4e NOT READY, ta7 IN PROGRESS. No QUEUE CLOSE line.
- Changed tests of ta11–ta14: reader_location_tracker_pdf_page_test (only the shared EmptyTabsRepository swap, e2ea36a85 — no body change), plugin_protocol_registration_service_test / release_index_builder_cli_test / find_ref ×3 (T2 00:50Z, kept), app_virtual_window_frame_test (T3, kept, claim/ta11), semantic_facet_tree_counts_test (T3 → NEW group test/audit-ta13f, 1 duplicate removed; prbody/ta13f-g-fix READY, needs QA). No ta14 test file changed.
- Helping (dev changes after ca66bd5a2 nobody had read): nav_toggle_button_semantics_test (claim/ta3, kept), talmud_daf_index_map_test #8633 (claim/ta7, kept), biography_sources_label_test (kept) + biography_card_test → NEW group test/audit-ta4g @ 38093ab60 (1 strengthened; prbody/ta4g-g-fix READY, needs QA). custom_title_bar_test skipped (open PR #8621).
- Results waiting for QA (not T3): ta13f-g, ta4g-g. No ta14 file changed; no commit on any ta14 group.

## RUN T3 01.01 04:20Z–04:55Z — upstream/dev 23f98fdfd → 1c6c0fe91 (#8659 #8654 #8601 #8595 #8591 #8576 #8577). 68 open PRs (search API, heads fetched).
- Port: nothing. QA: prbody/ta8f-g-fix (T1+T2, READY, no qa) → claimed qa-ta8f-g → prbody/ta8f-g-qa d5f1a795d READY. test/audit-ta8f @ 0a6261d98: the 3 row mutations reproduced (toggled: true → 115/0/0 elsewhere, only the branch test fails; value: false :188 and another enabled caption :186 → only the branch test fails) + 1 own (toggled: !linked). Counts/coverage reproduce: accessibility 8/0/0 = 8/0/0, 1282 = 1282; settings/panels + system_motion 177 = 177, 9,450 = 9,450. No branch commits.
- Every other READY -g-fix has a READY -g-qa (ta13f, ta4g by T1 03:37–03:49Z); ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line. All 52 test/audit-ta* branches merge-tree clean with 1c6c0fe91.
- ta11–ta14: all dev changes since 23f98fdfd already read by T1 (ui_snack_system_message_duration kept; find_ref_panel_view skipped, open PR #8678). No ta14 file changed. Blockers of skipped files (#8337 #3036 #8582 #8428 #8322 #8678 #8621 #6319 #6283 #8224 #6220) all still open.
- Helping: 5 test files added by #8650 were in no ledger (bookmarks/bookmark_remove_in_worker, history/history_write_in_worker, search/search_result_book_display_rebuild, tools/tool_tab_visibility_rebuild, tools/view/tool_tab_screen_settings_rebuild) → read fully, all kept with mutations (claim/ta7, ta6, ta4). Only compact_list_contract_test is still without a full-read line (open PR #8428).
- Completeness: every *_test.dart on dev (except goldens) is in some claim/ta* ledger or touched by an open PR. No commits on group branches.

## RUN T3 01.01 07:20Z–07:40Z — nothing to do. upstream/dev still 1c6c0fe91 (no commit since 04:20Z).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa (ta8f/ta13f/ta4g included); ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- Closed since 04:00Z: only #8681 (settings; its dev file text_display_settings_section_test already kept in claim/ta8, settings_row_alignment_test not on dev) → no skipped file freed. Blockers #8337 #3036 #8582 #8428 #8322 #8678 #8621 #6319 #6283 #8224 #6220 all still open.
- New open PRs #8684–#8699 (heads fetched): overlap with unmerged group branches only #8690 ↔ test/audit-ta7 (talmud_daf_view_test) and #8691 ↔ test/audit-ta8c (library_setup_dialog_test): merge-tree clean. All 52 unmerged test/audit-ta* branches merge-tree clean with 1c6c0fe91.
- Audit: no unaudited unblocked file in ta11–ta14 or any other area. No commits on group branches.

## RUN T3 01.01 10:20Z–10:45Z — nothing to do in ta11–ta14. upstream/dev 1c6c0fe91 → 672cd162e (#8638 #8661 #8667). 81 open PRs (search API, heads fetched).
- Changed test files: text_book_toolbar_overflow_test (ta1), measurement_converter_screen_test (ta4), talmud_daf_view_test + daf_selection_actions_test (ta7; the last kept by T1 09:40Z). The first three are still touched by open PRs #8620 / #8623 → recorded skipped in claim/ta1, ta4, ta7. No ta11–ta14 file changed.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- Closed since 07:00Z: #8638 #8661 #8667 (merged), #8690 #8695 #8702 (unmerged) → no skipped file freed (their files still blocked by #8620/#8584/#8623).
- All 52 unmerged test/audit-ta* branches merge-tree clean with 672cd162e. New open PRs #8700 #8701 #8703 #8704 #8707 #8710: overlap only #8700 ↔ test/audit-ta13e (semantic_keyed_update_test) and #8707 ↔ test/audit-ta11b (window_persistence_test): merge-tree clean.
- No commits on group branches.

## RUN T3 01.01 13:20Z–13:45Z — nothing to do in ta11–ta14. upstream/dev 672cd162e → ce32edec4 (#8613 #8615 #8701 #8704 #8627 #8674 + tzurat_hadaf 0.13.2). 73 open PRs (search API, heads fetched).
- Changed test files: pdf_zoom_bar_first_scroll_test (ta7, new), link_target_report_dialog / reporting_visual_qa (ta10), offline_report_script_payload / plugin_report_offline_images (ta10), toc_filter_test (ta1) — all already read and kept by T1/T2 (12:40Z–13:25Z). No ta11–ta14 file changed.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- Closed since 10:00Z: merged #8613 #8615 #8701 #8704 #8627 #8674 #8667 #8661 #8369; unmerged #8621 #8156 #8046 #8697 #8679 #8677 #8673 #8702. #8621 freed nothing: custom_title_bar_test is now touched by open #8707. Every skipped-only file on dev is still touched by an open PR head (0 freed; every one of 3120 dev *_test.dart has a ledger line).
- All 52 unmerged test/audit-ta* branches merge-tree clean with ce32edec4; overlaps with open PRs as before (no new one).
- No commits on group branches.

CLAIM T3 01.01 16:25Z: test/personal_notes/note_anchor_utils_test.dart test/personal_notes/personal_notes_anchor_note_test.dart test/personal_notes/personal_notes_file_backed_book_test.dart — changed on dev ce32edec4 → b4e720777 (#8692 #8698 #8699); auditing now. Any change → NEW group test/audit-ta14e.
test/personal_notes/note_anchor_utils_test.dart | skipped(open PR #3036) | T3 01.01 diff read on dev b4e720777 (#8698, +1 case: opening bracket before a tag stays in the anchor, '>' in text is not a tag end — exact substrings) — would be kept
test/personal_notes/personal_notes_file_backed_book_test.dart | skipped(open PR #3036) | T3 01.01 diff read (#8699, +4: move while file missing rejected + note unchanged (categoryId path); message without "Bad state"; move without category keeps its edition; missing book not attached to a same-name book (evidence path)) — distinct paths of _bookForPlace, would be kept
test/personal_notes/personal_notes_anchor_note_test.dart | skipped(open PR #3036) | T3 01.01 diff read (#8692, +1). PENDING CANDIDATE (apply when #3036 closes, re-check then): the second half of 'occurrenceIndex בוחר מופע, ומופע שאינו קיים אינו יוצר הערה' (occurrenceIndex 2 + requireWordAnchor → throwsArgumentError, hasLength(1)) runs the exact input of 'מופע שאינו קיים בשורה אחת אינו הופך לבחירה שחוצה שורות', which asserts NoteWordsNotFoundError (extends ArgumentError) with (2, null) → merge: move `expect(database.notes, isEmpty)` into the new test, keep only the occurrence choice in the old one. Proven in a scratch worktree: merged file 14/14 green; mutation personal_notes_service.dart:348 `if (false && requireWordAnchor && anchor == null)` → the merged test fails. Not committed (file is in #3036's diff).

## RUN T3 01.01 16:20Z– — upstream/dev ce32edec4 → b4e720777 (#8606 #8589 #8594 #8649 #8653 #8675 #8676 #8684 #8685 #8686 #8691 #8692 #8696 #8698 #8699 #8700 #8710). 63 open PRs (search API, heads fetched).
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before). No QUEUE CLOSE line.
- ta11–ta14 changed tests: 4 in ta13 (find_ref ×3, semantic_keyed_update) read fully, kept (claim/ta13). 3 in ta14 (personal_notes) all in the diff of open #3036 → skipped, one pending merge candidate (above). No commits on any ta14/ta13 group.
- Helping (all other dev changes since ce32edec4 nobody had read; T2 had read the #8606 files at 16:10Z): ta8 — workspaces ×3, settings ×3 read → NEW group test/audit-ta8g @ d12408f10 (workspaces_view_test: 2 duplicates removed, proven by mutation; test/workspaces 136→134/0/0, coverage 5,220 = 5,220) → prbody/ta8g-g-fix READY bf134a4, needs QA (not T3). ta9 — empty_library ×5 (#8691 private temp roots) kept. ta7 — pdf_book ×3, daf_report_target (new), daf_selection_sources kept. ta6 — search_jump_to_facet, library_index_life kept.
- Skipped (open PR edits the file): reader_back_history_menu (#8726), plugin_system_bloc_uninstall_notifications (#8072), items_list_view (#8407), daf_selection_actions (#8510 #8693 #8694), tools_management_panel (#3036 #8611), side_pane_specs (#3036 #8623), personal_notes ×3 (#3036).
- Every test file changed on dev up to b4e720777 now has a ledger line. End 16:46Z.

## RUN T1 01.01 18:21Z (helping; ta1/ta2/ta4/ta5 done) — upstream/dev b4e720777 → 8bd2d6a12
CLAIM T1 01.01 18:48Z (dev 8bd2d6a12): test/personal_notes/bloc/personal_notes_own_write_read_test.dart (new) — auditing now.
test/personal_notes/bloc/personal_notes_own_write_read_test.dart | kept | T1 01.01 full read (9, new): delete/add without re-reading stored notes (exact storedReads 0; database_sync_test:105 counts book-content reads through the service — other path), external writes during/after delete, batch import around delete, other panel, edit + external write, failed-after-write delete, switching book during delete — each a distinct race, exact id sets.
T1 01.01: ta14 done for dev 8bd2d6a12; no commits.
T3 01.01 19:30Z: upstream/dev still 0f5df3b1c; 8bd2d6a12..0f5df3b1c changes in ta11–ta14 only test/core/windowing/mac_menu_bar_test.dart (open PR #8679 still open → skipped, see claim/ta11). No QA pending (all READY -g-fix have -g-qa; ta3e/ta4e NOT READY with no fix possible now; ta7 IN PROGRESS). No commits.

## RUN T3 01.01 22:20Z–22:40Z — nothing to do. upstream/dev 0f5df3b1c → d568bacbf (#8679 shortcuts topics, 41 test files).
- ta11–ta14 files changed by #8679: core/app_runtime_reset_test, core/windowing/mac_menu_bar_test (freed by the merge), plugins/services/plugin_settings_access_policy_test — all claimed by T1 21:26Z (claim/ta11, claim/ta12) together with the other 38 #8679 files (ta8/ta3/ta1/ta4); T1 is active (test/audit-ta8h @ fb9439859 21:37Z) → left to T1. No ta14 file changed.
- Port: nothing. QA: every READY -g-fix has a READY -g-qa; ta3e/ta4e NOT READY, ta7 IN PROGRESS (as before); ta8h has no result yet (T1). No QUEUE CLOSE line.
- Closed since 18:30Z: only #8621 #8679 (merged). #3036 #8337 still open → ta14 skipped files and the pending personal_notes_anchor_note merge candidate still wait.
- All 55 unmerged test/audit-ta* branches merge-tree clean with d568bacbf. New open PRs #8729–#8745 (heads fetched): overlap only #8736 ↔ test/audit-ta4e (installer_scripts_test), #8741/#8745 ↔ test/audit-ta7 (pdf_reader_position_test): merge-tree clean.
- No commits on group branches.
