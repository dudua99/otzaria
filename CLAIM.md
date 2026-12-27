claim: qa-8331
time: 2026-12-27T12:23:40Z
worker: 00-B
instructions: WORKER.md + QA.md for prbody/8331-fix (fix/back-history-duplicates-8331 @ 784899f1b)
wip: none yet
next: read QA.md, check out the fix branch, review + own tests
heartbeat: 2026-12-27T12:35:32Z
done so far:
- review of diff (4 lines in reader_back_button.dart): fine; snapshot index kept, goBackTo unchanged
- both new tests fail on dev e34af2750 (2 and 3 same rows), pass on branch
- own QA tests (restored history repeats, empty describe fallback, stale snapshot): branch 3/3, dev 1/3 (container-only file test/text_book/view/qa_8331_test.dart)
next: related tests branch vs base, analyze/format/ui_lint, merge-tree vs dev + open PRs, prbody/8331-qa
