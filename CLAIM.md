claim fix-7663b — worker 00-D
2026-12-17T19:36:28Z claimed: fix #7663 (א) per notes/7663b.md -> prbody/7663b-fix, branch fix/marker-toggle-remember-7663
instructions: FIX.md + notes/7663b.md
wip: wip/fix-7663b (none yet)
next: setup flutter, find toolbar marker toggle + per-book storage
2026-12-17T19:56:46Z progress: test af7146159 on wip/fix-7663b (fails on dev 2/5); fix in progress (panel persistToBook for anchorMarkers, persistPerBookDisplayPatch keeps anchorMarkers when setting off, LoadContent perBookOpeningDisplayLayer, clearPerBookDisplayLayer clears markers). Note: needs apt libgtk-3-dev for flutter test native build.
next: debug test hang after fix, then related tests
2026-12-17T20:06:23Z progress: branch fix/marker-toggle-remember-7663 = wip/fix-7663b-r2 655594322 (test ae26f139b fails on base 2/5, passes 5/5). Running related suites (list /tmp/rel.txt: test/text_book test/text_display + importers) on branch and ../base.
next: compare counts, analyze, ui_lint, merge-tree vs open PRs, real shots (SHOTS.md), prbody
2026-12-17T20:08:47Z progress: restructured to avoid textual conflict with open PR #7528 (YMP112 per-workspace per-book). branch head 40af2b-amended pushed as wip/fix-7663b-r3. merge-tree: no new conflict vs 72 open PRs. Related suites running: /tmp/runrel.sh (branch then ../base), logs /tmp/rel_*.log
next: counts, analyze, ui_lint, real shots, prbody
2026-12-17T20:13:54Z progress: real shots running: /home/user/shots/run.sh before|after in worktree /home/user/shotwt (BEFORE=upstream/dev e9d50c3de; AFTER = cherry-pick fix commits). Library v41 (sha verified). Test file in prbody later. Related suites still running (/tmp/runrel.sh).
next: AFTER phase, push qa-shots/7663-real, prbody/7663b-fix
heartbeat: 2026-12-17T20:21:37Z (loop)
heartbeat: 2026-12-17T20:36:40Z (loop)
2026-12-17T20:38:36Z progress: branch fix/marker-toggle-remember-7663 @ c44385898 pushed (3 commits). Found+fixed: awaited file read in LoadContent broke fake-async widget tests -> read now parallel + ApplySavedAnchorMarkers. shots pushed qa-shots/7663-real 9d0cd6840 (BEFORE e9d50c3de / AFTER = first 2 commits; 3rd commit only changes timing). Related suites running: /tmp/runrel.sh <dir> <log> on branch and ../base.
next: counts, merge-tree recheck, prbody/7663b-fix
heartbeat: 2026-12-17T20:51:44Z (loop)
heartbeat: 2026-12-17T21:06:47Z (loop)
2026-12-17T21:09:35Z done: prbody/7663b-fix 89939ac9ae506acfe348d62e5e68084ba0209593 (READY; branch fix/marker-toggle-remember-7663 @ c44385898; shots qa-shots/7663-real 61c8371ba)
