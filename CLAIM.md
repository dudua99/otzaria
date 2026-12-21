claim qa-7967
started: 2026-12-21T21:56:24Z
worker: 99-U1
what: QA of 7967 per QA.md (branch fix/action-bar-narrow-overflow-7967 @ 251cb6c42)
instructions: QA.md + notes/7967.md + prbody/7967-fix
heartbeat: 2026-12-21T22:02:59Z
done so far:
- env: Flutter 3.50.1 /opt/flutter, apt deps, library v44 downloading (sha from manifest), WPE native deps in progress
- fail-on-base: new test does not compile on dev a1ec75174 (as fixer said)
next: real-app repro on dev (overflow lines count) vs branch 251cb6c42, then suites -j 1, analyze/format/ui_lint, result prbody/7967-qa
heartbeat: 2026-12-21T22:17:28Z
- real app v44 1536x864: dev a1ec75174 narrow bar overflow 9.4 (1 'overflowed' line); branch 251cb6c42 no overflow (bar 185.4/220, 0 lines). shots qa-shots/7967-real @ 034086b50
- analyze/format clean, ui_lint table identical to dev (0 new)
next: suites -j 1 branch vs base (/home/user/qa, /home/user/base), text-scale check, merge-tree, result prbody/7967-qa
heartbeat: 2026-12-21T22:19:11Z (loop)
done: prbody/7967-qa 7dcf0699feebc1b648a614be02134c6e19760d58 (2026-12-21T22:32:27Z) READY; shots qa-shots/7967-real 034086b50
