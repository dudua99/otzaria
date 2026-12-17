claim: fix-7384u
claimed by worker 00-C (19:23Z)
heartbeat: 2026-12-17T19:35:00Z
instructions: FIX.md + notes/7384u.md
wip: wip/fix-7384u 28f5c7782 (commit 1 = failing test test/book_common/report_menu_entry_test.dart; fix uncommitted yet)
done so far:
- Flutter 3.50.1 (CI version) + apt libgtk-3-dev (needed by super_native_extensions native build)
- only buildCommentaryContextMenu (lib/utils/ui/context_menu_utils.dart) shows BOTH rows on dev (callers: commentary list text view, PDF commentary panel, LinksListView text+PDF). #7539 adds 2nd row in page-shape commentary column; #7704 adds an icon button (not a menu row) to floating preview.
- design: buildReportMenuEntry() in lib/book_common/utils/reader_context_menu.dart: row 'דווח' with children 'על טעות בספר'/'על יעד הקישור', unavailable one disabled, null if none
- new test fails on base 3/4 (verified)
next: commit fix, arb keys + regenerate, update old tests that expect the two rows, suites, shots
