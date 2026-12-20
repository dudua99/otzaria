claim fix-6996v7
2026-12-19T20:40:08Z worker 00-C: fix per queue line 6996v7 + FIX.md -> prbody/6996v7-fix (fast-forward on feat/rename-script-setting-label-6996v6)
instructions: FIX.md + queue line 6996v7
wip: wip/fix-6996v7 (none yet)
next: checkout branch, failing test for new subtitle
2026-12-19T20:43:33Z progress:
wip: wip/fix-6996v7 97b51004f
done so far: test commit 48ff8ec37 + fix commit (text_settings_tab.dart:91 subtitle) on top of feat/rename-script-setting-label-6996v6 @ 9da426acf
next: run test/settings branch vs 9da426acf, analyze/format/ui_lint, shots, prbody
2026-12-19T20:49:02Z progress: test fails on 9da426acf / passes on branch; analyze/format/ui_lint clean. running: test/settings suites (branch vs base6996 worktree), real-app shots env setup per SHOTS.md
next: shots settings tab + search "גודל" before(9da426acf)/after(wip head), then prbody

STOP-TAKEOVER: 20.12 09:20Z coordinator — item done by maintainer ypl himself (e4a81638c3 on #7020); do not take over, do not push to the #7020 branch.
