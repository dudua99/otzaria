claim: qa-7670
worker: 00-G
started: 2026-12-17T12:59:35Z
wip: wip/qa-7670 (none yet)
instructions: QA.md + notes/7670.md (+ queue line 7670 qa)
target: fix/pdf-load-watchdog-7670 head 4d9e716cc
done so far:
- new test FAILS on base e0293da15 (12s test), others pass
- flutter 3.50.1 ready (needs libgtk-3-dev); diff reviewed (watchdog 3s slow → 60s stuck before open; unchanged after open; manual retry keeps same in-flight open — listener does not recreate ref while not failed); 4f2e99668 cause plausible (loads all pages before publish)
next: suites running (flutter test -j 1 test/pdf_book test/app_report test/search/in_book_search_dialog_isolation_test.dart test/tabs/models/reading_snapshot_test.dart test/tool/perf_probe/pdf_book_reader_probe_native_test.dart test/tool/perf_probe/pdf_reader_probe_native_test.dart) logs /home/user/work/suite-{otzaria,base}.log; then analyze/format/ui_lint, merge-tree vs open PRs
heartbeat: 2026-12-17T13:06:36Z
heartbeat: 2026-12-17T13:10:37Z
