claim fix-8174
started: 2026-12-25T08:38:13Z
worker: 00-D
instructions: FIX.md + notes/in/8174.md
next: read issue, reproduce
heartbeat: 2026-12-25T08:52:02Z
wip: wip/fix-8174 c1b1de87f (test c974deaff fails on dev: onReportTarget null; fix passes 30/30 panel_anchor_links_test)
branch: fix/commentary-anchor-link-report-8174
done so far: failing test, root fix (panel_anchor_links.dart onReportTarget + anchorReportContext), root cause 76f1dab9d (#7631) skipped PanelAnchorLinksMixin
next: related tests branch vs base: flutter test -j 1 test/pdf_book/pdf_commentary_lazy_list_test.dart test/pdf_book/pdf_commentary_nikud_settings_test.dart test/pdf_book/pdf_commentary_search_scroll_test.dart test/pdf_book/pdf_commentary_state_survives_page_turn_test.dart test/pdf_book/pdf_commentary_type_chips_test.dart test/text_book/view/combined_view/commentator_menu_below_scroll_test.dart test/text_book/view/commentary_panel_compact_spacing_test.dart test/text_book/view/commentary_search_focus_test.dart test/text_book/view/commentary_search_match_scroll_test.dart test/text_book/view/commentary_search_notes_count_test.dart test/text_book/view/note_error_report_test.dart test/tools/dictionary/laaz_commentary_wiring_test.dart  test/widgets/commentary/ test/reports/ test/text_book/utils/link_target_report_context_test.dart test/book_common/report_menu_entry_test.dart; then analyze/format/ui_lint, merge-tree, prbody
heartbeat: 2026-12-25T09:02:01Z
done so far: related tests on branch 493 pass / 0 fail (flutter test -j 1 $(test list in VERDICT)); ui_lint rc 0; format/analyze clean; merge-tree clean vs dev and all 31 open PRs (3036 already conflicts on dev)
running: real-app shots (Xvfb, Linux debug build, library v41) BEFORE=upstream/dev 33c88bb0f, then AFTER=c1b1de87f
next: push qa-shots/8174-real, write prbody/8174-fix (branch fix/commentary-anchor-link-report-8174 @ c1b1de87f)
heartbeat: 2026-12-25T09:17:04Z (loop)
done: prbody/8174-fix 54c070b73 (branch fix/commentary-anchor-link-report-8174 @ c1b1de87f, shots qa-shots/8174-real @ 43adf891e) 2026-12-25T09:21:46Z
