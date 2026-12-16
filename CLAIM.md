claim qa-6988g
worker 00-A, started 16:58Z, heartbeat 2026-12-16T17:15:41Z
instructions: QA.md + notes/6988g.md
wip: QA commit a1e259092 pushed on fix/plugin-runtime-permission-prompt-6988
done so far:
- repro tests: branch 34/34 (incl. new iframe test); on 3d4403c32 they fail to compile (new API)
- finding fixed: handler rejects !data.isMainFrame (iframes get bridge on Windows)
- analyze clean
next: suites running (flutter test -j 1 test/plugins test/text_book/view/plugin_reader_location_keeps_focus_test.dart, branch then dev b038fc184 in ../base6988); conflicts OK (7522, 7405 clean), format OK, ui_lint 50=50; then prbody/6988g-qa
