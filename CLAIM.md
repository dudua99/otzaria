claim: qa-8220c by worker 00-F at 2026-12-27T09:53:31Z
instructions: WORKER.md + QA.md for prbody/8220c-fix (branch fix/renamed-book-saved-tab-8220 @ d9aca02c7)
wip: wip/qa-8220c (none yet)
next: verify test fails on 5c11a284a / passes on d9aca02c7, review _BookNotFound, run test/text_book test/tabs, analyze
running: flutter test -j 1 test/text_book test/tabs on branch d9aca02c7 (/tmp/br.log) then on 5c11a284a+new test (/tmp/base.log)
done so far:
- missing_book_not_blank_test fails on 5c11a284a (Bad state: prefix), passes on d9aca02c7
- diff reviewed: _BookNotFound only thrown in one place; no `is StateError` checks on that path; diagnostics errorType becomes _BookNotFound
heartbeat: 2026-12-27T10:01:07Z
