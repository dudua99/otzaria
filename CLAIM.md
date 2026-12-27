claim: qa-load-pageshape
time: 2026-12-27T17:13:07Z
worker: 00-B
task: independent QA of prbody/load-pageshape-fix (perf/page-shape-config-links-load-pageshape @ edcb6d546)
instructions: WORKER.md + QA.md + notes/round24.md + notes/load27.md
wip: wip/qa-load-pageshape (not yet)
next: setup flutter, read diff, fail-on-base check
heartbeat: 2026-12-27T17:23:34Z
- flutter 3.50.1 /root/sdk/flutter (+ apt libgtk-3-dev); worktrees /home/user/otzaria (qa @ edcb6d546), /home/user/base (upstream/dev 2eb9b4caa)
- fail-on-base: base + test = compile error (force param); base + test + event.dart only = test 'טעינת ההגדרה אחרי טעינה...' fails (2 calls); branch 11/11 coalescing pass
next: related suites branch vs base (test/text_book/bloc + test/text_book/view/page_shape), own race tests (pending force downgrade, shared config change)
