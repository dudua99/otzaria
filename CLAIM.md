claim fix-7986 — worker 99-U10
2026-12-22T04:58:27Z claimed -> prbody/7986-fix
instructions: FIX.md + notes/7986.md
next: setup
2026-12-22T05:31:13Z progress:
wip: wip/fix-7986 d08be0ca1
done so far:
- test 70c36e092 (test/pdf_book/book_view_mixed_sizes_test.dart) fails 5/5 on dev f25feaa3b
- fix d08be0ca1 in lib/pdf_book/utils/pdf_book_layout.dart (common spine, vertical centering); bug since e4450b101
next: flutter test -j 1 test/pdf_book on branch + base, analyze/format/ui_lint, merge-tree, real shots (SHOTS.md) with mixed-size PDF
2026-12-22T05:50:36Z progress:
wip: final branch fix/pdf-book-view-spine-7986 54ee5282d (clean: test c13165a0d + fix); wip/fix-7986 has an older draft (vertical centering dropped: breaks pdfTopmostVisiblePage row grouping, pdf_reader_position_test failed)
running: flutter test -j 1 test/pdf_book + attached_external_links_test + panes_behavior_test on branch then base (logs /tmp/w/*.log local)
next: counts, ui_lint, write prbody/7986-fix (REAL SHOTS NEEDED marker)
2026-12-22T06:18:53Z heartbeat: branch suite 1379 pass; base suite running
2026-12-22T06:28:02Z done: prbody/7986-fix 8d0aa08d4f6869f79ced77bd2e2381275d1643e6 (branch fix/pdf-book-view-spine-7986 54ee5282d)
