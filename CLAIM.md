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
