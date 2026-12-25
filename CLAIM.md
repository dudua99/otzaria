claim: 2026-12-25T07:41:14Z worker 00-W7
plan: redo closed PR #8208 per notes/re8208.md + FIX.md
wip: wip/re8208 (test pending)
instructions: WORKER.md + FIX.md + notes/re8208.md
done so far:
- Y-PLONI's reason: reader TOC can be stale after an official DB update while the line is verified against the current DB.
- plan: currentRef from DbReadWorker 'breadcrumb' (same dbPath + source.bookId as the verified line), fallback refFromIndex(book.tableOfContents) as on dev. New helper ErrorReportHelper.resolveReportRef.
- test: test/reports/report_ref_from_source_test.dart (fixture DB, heading renamed in DB, counts full-tree reads)
- env: needs libgtk-3-dev for super_native_extensions build hook
next: run test, commit test + fix on perf/report-dialog-toc-btn-readerB-v2
heartbeat: 2026-12-25T07:47:18Z
progress 2026-12-25T07:57:53Z: wip/re8208 @ 9fc4d1ef0: test 39561a6bc + fix 9fc4d1ef0. Related 21 files: branch 367/0 fail, base (20 files) 365/0.
next: ui_lint, merge-tree vs open PRs, BODY/VERDICT, push branch perf/report-dialog-toc-btn-readerB-v2
done: prbody/re8208-fix 299e7564741c (branch perf/report-dialog-toc-btn-readerB-v2 @ 9fc4d1ef0) 2026-12-25T08:07:21Z
