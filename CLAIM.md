claimed 2026-12-17T22:51:45Z by worker 00-E: fix #7699 per FIX.md + notes/7699.md
wip: wip/fix-7699 (none yet)
instructions: FIX.md + notes/7699.md
next: setup flutter, reproduce on upstream/dev
heartbeat 2026-12-17T23:06:43Z
wip: wip/fix-7699 4fca4a7cd (draft widget test, not yet failing on the right thing)
done so far:
- dev 796a8aa69: _CommentaryPane._loadCommentary already hides (persist:false) a column whose commentator is not in availableCommentators unless it is a super-commentator (guard since 8326c859b). So on dev a category choice from או"ח does NOT render in אבה"ע unless discovery marks it super.
next: check real library v41 DB: does מג"א/משנ"ב/בה"ל get a super-commentator parent in אבה"ע (virtual-source links to an אבה"ע commentator)? decide fix vs NOT READY.
heartbeat 2026-12-17T23:16:06Z
branch: fix/page-shape-unavailable-commentators-7699 @ 708de3ab6 (test 35e2fa623 fails on dev 796a8aa69, passes on branch). wip/fix-7699 is stale (pre-rewrite) — use the fix branch.
done so far: root cause + real v41 DB check (no links/super path for מג"א/משנ"ב/בה"ל in אבה"ע); fix = _replaceUnavailableCommentators after super discovery.
running: related suites (test files importing page_shape) on branch (/home/user/otzaria) and base (/home/user/base): flutter test -j 1 $(cat related list) > /tmp/suite-{branch,base}.log
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, real shots per SHOTS.md (או"ח category choice, then אבה"ע before/after), prbody/7699-fix
heartbeat 2026-12-17T23:28:11Z
suites: branch 1254/0/0 (87 files), base 1253/0/0 (86). analyze/format/ui_lint clean; merge-tree vs 68 open PRs: no new conflict.
running: real shots BEFORE (upstream/dev) via /tmp/run_phase.sh before (SHOTS.md env set up natively)
next: AFTER shots on fix branch, qa-shots/7699-real, prbody/7699-fix
heartbeat: 2026-12-17T23:31:17Z (loop)
done: prbody/7699-fix 8331d2bef (branch fix/page-shape-unavailable-commentators-7699 @ 708de3ab6, shots qa-shots/7699-real 22785648c, report prbody/7699-shots c41bee5c1) 2026-12-17T23:45:24Z
