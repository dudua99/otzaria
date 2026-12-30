claim: motion30b
time: 2026-12-30T21:54:23Z
worker: 99-U7
instructions: FIX.md + notes/pal30.md section motion30b + QA.md (self-QA questions)
plan: table of all UI durations/animateTo outside AppMotion, cover uncovered via AppMotion helpers, add ui_lint guard, rebase fix/windows-reduced-motion-3012 on dev.
heartbeat: 2026-12-30T22:10:17Z
wip: wip/fix-motion30b ffc636bc8
done so far:
- rebased fix/windows-reduced-motion-3012 (41a2e24d0) on upstream/dev 87075345d cleanly
- test commit (reduced_motion_line_scroll_test + UIL-023 fixtures) fails on base, passes after fix
- fix: LineScrollController.scrollToLine via AppMotion.controller; 10 sites fixed; UIL-023 extended (tokens, moveTo/animateScroll/animateBack)
next: run related tests branch vs base, merge-tree vs #8510 #8460 #8506, write TABLE + BODY/VERDICT; push as fix/windows-reduced-motion-3012-v2 (no force push)
heartbeat: 2026-12-30T22:25:55Z (loop, tests running)
heartbeat: 2026-12-30T22:40:57Z (loop, tests running)
heartbeat: 2026-12-30T22:56:00Z (loop, tests running)
done: prbody/motion30b-fix e95c100; branch fix/windows-reduced-motion-3012-v2 @ 4c55f5882 (2026-12-30T23:05:08Z)
