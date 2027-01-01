claim: qa-speed87 2027-01-01T20:25:54Z worker 00-B
instructions: QA.md + notes/jan01.md speed87 + round29 perf rules; branch perf/pdfshown-0101 @ e1d7bf56e
next: read diff, tests branch vs base
2027-01-01T20:35:46Z progress: new test fails on dev (Expected 0 Actual 4), passes on branch. context.select sits in builder contexts (PdfViewer builder 2206, ListenableBuilder 5385) -> no screen rebuild. Own QA tests (local only): thumbnails pane isPaneOpen, lifecycle hidden/resumed with tab in back, quick switch in one frame: pass on branch.
running: flutter test -j 1 on related files (test/pdf_book test/tabs + importers of pdf_book_screen.dart) in ../qa and ../base, logs /tmp/qa87-*.log
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, prbody/speed87-qa
heartbeat: 2027-01-01T20:50:49Z (loop, related tests)
heartbeat: 2027-01-01T21:05:52Z (loop, related tests)
2027-01-01T21:08:31Z done: prbody/speed87-qa 8535bd8
