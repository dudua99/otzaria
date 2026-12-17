claim qa-7384u — worker 00-C
2026-12-17T20:08:51Z claimed: independent QA per QA.md of prbody/7384u-fix (feat/unified-report-menu-7384u @ 1f638d4d5) -> prbody/7384u-qa
instructions: QA.md + notes/7384u.md + queue line
next: setup Flutter, fail-on-base, audit table, tests
2026-12-17T20:19:23Z progress: Flutter 3.50.1 ok (needs apt libgtk-3-dev for super_native_extensions); new test fails on base e9d50c3de (3 of 4, real assertions). Running related suites branch vs base: flutter test -j 1 $(cat list in done-notes) logs /tmp/branch.log /tmp/base.log
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, patches p7539/p7704, shots check, write prbody/7384u-qa
2026-12-17T20:27:32Z done: prbody/7384u-qa 10459b1468fede4781bd7c5951cc9804ee4bd900 (READY, no QA commits; branch head 1f638d4d5)
