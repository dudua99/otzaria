time: 2026-12-31T18:23:01Z
worker: 00-B
what: grip8467d fix (4th round drag handle, PR #8594)
instructions: FIX.md + notes/dec31.md section grip8467d
wip: wip/fix-grip8467d (not yet)
heartbeat: 2026-12-31T18:34:52Z
wip: wip/fix-grip8467d d01130cff (branch feat/workspaces-grip-spacing-8467 on b539fbd6a)
done so far:
- round-3 shots measured: rest dots outlineVariant contrast 1.39:1 light / 1.54:1 dark on panel (243,230,218)/(47,41,33); outer dot column ends 0.5 px before the list edge, where the panel edge shading starts
- test commit f1cfa6fd4, fix commit d01130cff: gutter 16 (spaceMD), icon box 0..16 (ink 4.67..11.33), row bg at 16, end 8, gutter 8 with one item, colour outline / hover onSurfaceVariant
next: verify tests fail on b539fbd6a lib, related 22 files branch vs base, real shots x1/x2 (env ready: WPE, lunar libs, library v44 in ~/.local/share/otzaria), design agent
heartbeat: 2026-12-31T18:41:32Z
- tests f1cfa6fd4 + fixup 55a? (wip head e41c502de): 9 new fail on b539fbd6a lib, 89/0 on branch for the two files
- fractional DPR offscreen check (own, not pushed): six dots equal at 1/1.25/1.5/2, outline contrast 3.3-3.9 light / 4.6-5.2 dark (seed theme)
running: real-app AFTER x2 capture (bash /tmp/w/run_shots.sh after 2; harness integration_test/shots_8467d_test.dart local only), base suite of 22 files in worktree b539fbd6a
next: AFTER x1, BEFORE x1 (round-3 x2 shots reused from qa-shots/8467-grip-real3), pixel measurement, crops, design agent, prbody
heartbeat: 2026-12-31T18:53:40Z
- real shots pushed: qa-shots/8467-grip-real4 @ 5bfdd63a4 (after x2/x1, before x1 = b539fbd6a; x2 before = round-3 qa-shots/8467-grip-real3)
- finding: panel draws a 1px outlineVariant border at the list edge; round-3 outer dot column (outlineVariant too) touched it -> looked cut. Now ink 4.67 from edge (3.67 clear of the border), 4.67 to row bg; rest contrast 3.67:1 light / 4.56:1 dark at x2 (was 1.39 / 1.54)
running: design review sub-agent, branch suite of 22 files
next: DESIGN.md from the agent, analyze/format/ui_lint, merge-tree, final branch feat/workspaces-grip-spacing-8467 (squash fixups), prbody/grip8467d-fix
done: prbody/grip8467d-fix ac7271c2a (READY; branch feat/workspaces-grip-spacing-8467 @ d4312943b; shots qa-shots/8467-grip-real4 @ 74f55f26c)
time: 2026-12-31T19:08:17Z
