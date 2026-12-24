claim: qa-btn-readerB
time: 2026-12-24T20:01:18Z
worker: 99-U9 (not the author of btn-readerB-fix)
instructions: WORKER.md + QA.md + notes/btn-readerB-qa.md + notes/round24.md + notes/btn.md section 0
next: read note, build branch, QA
progress 2026-12-24T20:02:36Z:
- wip: wip/qa-btn-readerB (branch head + qa-local/qb_test.dart: report dialog big=מיקרופדיה תלמודית, בראשית, ברכות; cold only)
- running /work/seq-rb.sh: weak --warm 0, dev 50143c7e2 / branch c57366b1d alternating, 6+6
next: compare cold totals (quiet_ms, cpu_ms, frames), equality by code + tests (19 files), prbody/btn-readerB-qa
progress 2026-12-24T20:09:26Z:
- 19 test files on branch 364/0; new test fails on dev (helper missing); format/analyze clean; ui_lint --check 0 new; merge-tree clean vs dev 1df534c09 and #8079
- equality by code: reader tree (repository.getTableOfContents -> manager.getBookToc / loadBookToc) = old read (book.tableOfContents -> loadBookToc -> manager.getBookToc) for non-markdown books; the form (currentRef) needs resolveReportSource != null = official, not file-backed, no versionTitle -> markdown books (rendered tree) never reach it; empty tree -> old read
- weak 6+6 running (/work/seq-rb.sh), results /work/res/rb
next: medians of cold quiet_ms/cpu_ms/frames, prbody
