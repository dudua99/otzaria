claim fix-8235
started: 2026-12-26T21:08:59Z worker 00-C
instructions: FIX.md + notes/in/8235.md
wip: wip/fix-8235 c603798dffb292c9a98a76b771bde972ab343a05
done so far:
- failing test: test/pdf_book/pdf_toolbar_book_title_test.dart (5/5 fail on dev: SelectableRegion above title)
- fix: removed AppSelectionArea in _buildPdfCenter (lib/pdf_book/view/pdf_book_screen.dart)
next: run test/pdf_book on branch and base, lint, write prbody (needs libgtk-3-dev for native assets)
heartbeat: 2026-12-26T21:17:02Z
heartbeat: 2026-12-26T21:32:18Z (loop)
heartbeat: 2026-12-26T21:47:20Z (loop)
heartbeat: 2026-12-26T22:02:22Z (loop)
done: prbody/8235-fix 40e237791 (fix/pdf-title-not-selectable-8235 @ c603798df) 2026-12-26T22:08:55Z
