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
progress 2026-12-24T20:23:47Z:
- weak cold 5+5 so far (wip qa-local/res): big (מיקרופדיה תלמודית) content 1,158 -> 714 ms, BUT total cpu_ms 8,580 -> 9,745 (+14%, consistent) and a 64 ms UI-own-work chunk at ~520 ms (dev 5 ms); בראשית not worse (cpu -5%), ברכות +3% (noise)
- running control 'report big settled' (3 s quiet before the right click), 3+3, /work/seq-rb2.sh -> /work/res/rb/ctl-*.tsv
next: if control shows no extra on branch -> explain as overlap with the open tail; else NOT READY with numbers
done: prbody/btn-readerB-qa ef30931 (READY; control shows no extra work; big book dialog 1,288 -> 408 ms weak)
