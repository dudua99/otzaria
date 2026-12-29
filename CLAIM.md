claim qa-shot8453
started: 2026-12-29T15:45:07Z
worker: U10
will: independent QA of fix/report-shot-keeps-open-lists-8453 per QA.md
heartbeat: 2026-12-29T15:53:11Z
instructions: QA.md + notes/new29c.md shot8453
done so far:
- branch tests 5/5 pass at 1abbbbf53
next: fail-on-base, own scenarios (dialog reopen after shot w/ context menu, focus), related suites
heartbeat: 2026-12-29T15:56:35Z
done: fail-on-base 3/5 fail; own 15 scenarios pass on branch (test/qa_tmp, not committed). title bar is INSIDE inner surface (body claim wrong)
next: test/app_report + test/core/windowing suites branch vs base, analyze/format/ui_lint, merge-tree
done: prbody/shot8453-qa 3939b926c (READY, branch head unchanged 1abbbbf53)
