claim fix-7728
2026-12-17T22:37:41Z UTC worker 00-C: fix issue #7728 per FIX.md + notes/7728.md -> prbody/7728-fix
wip: wip/fix-7728 (none yet)
instructions: FIX.md + notes/7728.md
next: read notes, write failing test
2026-12-17T22:39:10Z wip: wip/fix-7728 75808b124a; done: failing test cffb0ce019 (fails on dev 2/2), fix 75808b124a (passes 2/2); next: related suites branch vs base (/tmp/rel7728.txt list), ui_lint, merge-tree, real shots
2026-12-17T22:45:49Z done: related suites branch 227/0 vs base 225/2 (new test), format ok, ui_lint --check ok, merge-tree clean vs dev + 67 open PRs (none touch file). next: real shots per notes/linuxshots/SHOTS.md -> qa-shots/7728-real, then push fix/scrollbar-label-tooltip-theme-7728 + prbody
2026-12-17T22:48:22Z running: real shots BEFORE build (flutter test integration_test/shots_7728_test.dart -d linux), test file saved in prbody later; next: AFTER, compose, push qa-shots/7728-real, push fix branch + prbody/7728-fix
2026-12-17T22:57:03Z done: prbody/7728-fix da8606584dca7af7898864ff2cbba443466891e0 (READY; branch fix/scrollbar-label-tooltip-theme-7728 75808b124a; shots qa-shots/7728-real b67945757)
