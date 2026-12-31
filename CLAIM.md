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
