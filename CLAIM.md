claim: qa-close7883f
time: 2026-12-31T12:03:17Z
worker: 00-A
what: short independent QA (QA.md) of prbody/close7883f-fix, branch fix/close-disabled-plugin-tabs-7883-v5 @ d0c441596 (3 commits over 0f8cc07af)
instructions: QA.md + notes/dec31.md section close7883f
next: read diff, run new test + flaky file under load, test/plugins
progress 2026-12-31T12:12:56Z: env ready (flutter 3.50.1 ~/flutter, libgtk-3-dev needed for super_native_extensions); base worktree /home/user/base @0f8cc07af. VERIFIED: reset test fails 3/3 on 0f8cc07af lib, passes on d0c441596. Code review of guard: no product change found.
next: plugin_disable_other_window_test.dart 10x parallel x3 under CPU load; flutter test -j 1 test/plugins branch vs base; analyze/format; merge-tree dev + open PRs
progress 2026-12-31T12:26:38Z: load test (4 cores + 4 busy loops, 10 parallel x 3): branch 30/30, base 0f8cc07af 28/30 (2x 'פתיחה מושהית ... (מיקוד: false)').
running: flutter test -j 1 test/plugins on branch (/home/user/otzaria, log /tmp/suite_b.log) and base (/home/user/base, /tmp/suite_a.log)
next: compare counts; analyze/format; merge-tree; write prbody/close7883f-qa
done: prbody/close7883f-qa 133bc89 (2026-12-31T12:40:26Z)
