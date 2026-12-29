claim: 2026-12-29T21:57:00Z
worker: 99-U8
what: fix-report8494 per WORKER.md/FIX.md
wip: wip/fix-report8494 44e0a9ec23836b42de87cbb396461489090ee741
instructions: FIX.md + notes/new29d.md section report8494 + notes/in/8494.md
done so far:
- test test/text_book/view/context_menu_preview_report_test.dart (7 tests) + commentator_links_preview_test additions; all pass on branch
- fix: reportActionForLink threaded into paragraph links / commentators / sibling / target-line / PDF links previews
next: base run of the test (expect fail), related suites branch vs base, ui_lint, flutter analyze, merge-tree vs open PRs, prbody
heartbeat: 2026-12-29T22:10:37Z
progress 2026-12-29T22:19:20Z: final branch fix/report-target-in-menu-previews-8494 @ 033eae2f7 (local; tree = wip a3a9f53c5d3cccb4f78c2dcf4cb63924e3f21af0). PDF dropped (conflict #3036). merge-tree vs 71 open PRs: no new conflict. analyze clean, ui_lint 0 new. dev: test fails (compile + runtime probe).
running: related 168 test files branch vs base (/tmp/w/run.sh, list = tests importing touched lib files)
next: counts -> push branch -> prbody
heartbeat: 2026-12-29T22:29:13Z (loop, related suites running: /tmp/w/run.sh)
heartbeat: 2026-12-29T22:44:15Z (loop, related suites running: /tmp/w/run.sh)
done: prbody/report8494-fix b2df1c31e (branch fix/report-target-in-menu-previews-8494 @ 033eae2f7) 2026-12-29T22:51:21Z
heartbeat: 2026-12-29T22:59:18Z (loop, related suites running: /tmp/w/run.sh)
heartbeat: 2026-12-29T23:14:25Z (loop, related suites running: /tmp/w/run.sh)
heartbeat: 2026-12-29T23:29:28Z (loop, related suites running: /tmp/w/run.sh)
