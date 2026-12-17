claim: qa-7670
worker: 00-G
started: 2026-12-17T12:59:35Z
wip: wip/qa-7670 e579e1876 (also pushed to fix/pdf-load-watchdog-7670)
instructions: QA.md + notes/7670.md (+ queue line 7670 qa)
target: fix/pdf-load-watchdog-7670 head 4d9e716cc
done so far:
- analyze/format/ui_lint clean; merge-tree vs dev clean; 57 open PRs no new conflicts (3036, 2860 conflict same on dev)
- new test FAILS on base e0293da15 (12s test), others pass
- flutter 3.50.1 ready (needs libgtk-3-dev); diff reviewed (watchdog 3s slow → 60s stuck before open; unchanged after open; manual retry keeps same in-flight open — listener does not recreate ref while not failed); 4f2e99668 cause plausible (loads all pages before publish)
next: (QA commit e579e1876 pushed: 62s boundary assertion) suites running (flutter test -j 1 test/pdf_book test/app_report test/search/in_book_search_dialog_isolation_test.dart test/tabs/models/reading_snapshot_test.dart test/tool/perf_probe/pdf_book_reader_probe_native_test.dart test/tool/perf_probe/pdf_reader_probe_native_test.dart) logs /home/user/work/suite-{otzaria,base}.log; then analyze/format/ui_lint, merge-tree vs open PRs
heartbeat: 2026-12-17T13:06:36Z
heartbeat: 2026-12-17T13:10:37Z
heartbeat: 2026-12-17T13:14:22Z
done: prbody/7670-qa d8fb86c9e (READY; branch head e579e1876) 2026-12-17T13:33:22Z
