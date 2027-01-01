claim: qa-pdftwice0101 2027-01-01T20:46:40Z worker 00-D
instructions: WORKER.md 2a + QA.md for prbody/pdftwice0101-fix (branch fix/pdf-loaded-twice-0101 @ d51259911) + notes/jan01.md section pdftwice0101
next: read VERDICT/BODY, fetch branch, reproduce fail-on-base
2027-01-01T20:48:13Z progress:
- code review done: reuse only when identical(tab.documentRef.value, documentRef); new screen/ retry / other path create a new ref; outline nodes are pure data (PdfDest.pageNumber); only other writer of tab.outline is the null reset
- new test fails on dev 0f5df3b1c (Expected 0 Actual 1), passes on branch d51259911
running: flutter test -j 1 test/pdf_book on branch (/home/user/otzaria) and base (/home/user/base = dev + new test)
next: counts, analyze/format/ui_lint, merge-tree vs dev + open PRs (8741 pdfrx 3.9.1!), write prbody/pdftwice0101-qa
heartbeat: 2027-01-01T21:03:15Z (loop, test/pdf_book branch+base)
heartbeat: 2027-01-01T21:18:18Z (loop, test/pdf_book branch+base)
