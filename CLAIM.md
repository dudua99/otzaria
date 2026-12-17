claim fix-7673c
time: 2026-12-17T12:32:23Z
worker: 00-W1
what: implement 7673c (plugin install disclaimer + developer details + report link; store patch prepare-only)
instructions: FIX.md + notes/7673c.md + notes/7673_issue.md
wip: wip/fix-7673c (not yet)
done so far: -
next: read plugin install code, write failing tests

--- 2026-12-17T12:44:45Z
wip: wip/fix-7673c eefd05d28 (also pushed as feat/plugin-install-disclaimer-7673)
done so far:
- test commit 60eaa59de (fails 6/7 on dev), fix eefd05d28; test/plugins/view all pass on branch (654 +4 skip)
- format/analyze/ui_lint clean
running: flutter test test/plugins -j 1 on branch (/home/user/otzaria) and base worktree (/home/user/base), logs /tmp/w/suite-*.log
next: suite counts; store patch (clone Otzaria/otzaria-plugins-store, notice near install buttons + en.js), real shots per notes/linuxshots/SHOTS.md, prbody
heartbeat: 2026-12-17T12:59:47Z (loop)
