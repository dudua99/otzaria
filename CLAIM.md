claim: pdftwice0101 by worker 00-D at 2027-01-01T20:05:26Z
instructions: WORKER.md + FIX.md + notes/jan01.md section pdftwice0101 (+ prbody/merge0101-fix finding 1, integration_test/merge0101_test.dart on wip/fix-merge0101)
done so far: -
next: read merge0101 finding 1, find why the PDF is loaded twice (git log), failing test
2027-01-01T20:08:27Z progress: wip: wip/fix-pdftwice0101 9a0780039
- cause: the second load is PdfFontFallback font recovery (f18aadeb5, 2.12): same documentRef, listenable.setDocument(replacement) -> onViewerReady again -> _loadOutlineAndTitlesInBackground loads outline again and replaces tab.outline -> OutlineView opens all nodes. Reload has a reason (missing fonts) -> keep outline of the same ref.
- failing test test/pdf_book/pdf_reader_font_reload_outline_test.dart (Expected 0 Actual 1 on dev)
next: fix in onViewerReady (reuse tab.outline when documentRef is the same), related tests branch vs base
2027-01-01T20:30:04Z progress: wip/fix-pdftwice0101 d51259911: test, fix (reuse tab.outline when same documentRef), adapted pdf_reader_position_test (mutation-checked). running: related 148 files -j 2 branch + base (/home/user/base). 
next: counts, check on pdfrx 3.9.1 (refs/pr/8741), prbody/pdftwice0101-fix
2027-01-01T20:45:04Z done: prbody/pdftwice0101-fix 9270d1312 (branch fix/pdf-loaded-twice-0101 @ d51259911)
