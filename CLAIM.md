claim: grip8467e
time: 2026-12-31T19:35:53Z
worker: 00-D
plan: FIX.md + notes/dec31.md section grip8467e; base d4312943b, branch feat/workspaces-grip-edge-gap-8467
wip: wip/fix-grip8467e (old b9f5f1086); final branch feat/workspaces-grip-edge-gap-8467 @ 6584a7626 (local, pushing soon)
instructions: FIX.md + notes/dec31.md section grip8467e
done so far:
- could not open the designer's picture (github.com pages/API of Otzaria/otzaria blocked in this session)
- measured round-4 real shots (qa-shots/8467-grip-real4 full/): floating outer 3.9 / inner 4.9 (panel's foreground border of _FlyoutSurface paints over the list's outer px); docked RTL 4.9/4.9 (rail line outside the panel); long list scrollbar thumb 6.9/4.9
- plan: gutter 19 = line 1 + 1 + dots box 16 + 1; box 2 from the list edge -> floating 5.9/5.9
next: real shots x1/x2 before (d4312943b) / after (b9f5f1086), related suites branch vs base, analyze, merge-tree, prbody
heartbeat: 2026-12-31T20:04:19Z (loop, real shots running)
heartbeat: 2026-12-31T20:19:22Z (loop, real shots running)
- round A shots measured: floating equal 5.9/5.9 but docked RTL 6.9/5.9 (rail line outside list) -> added reorderEdgeLine (WorkspacesView: floating, or docked with LTR chrome); now 18 without line, 19 under the line
- off-screen 1/1.25/1.5/2: after 5.9/5.9 everywhere (floating), base 3.9/4.9
next: re-shoot AFTER x1/x2 (running /tmp/w/all2.sh), measure, related suites, prbody
heartbeat: 2026-12-31T20:34:25Z (loop, real shots running)
done: prbody/grip8467e-fix daa442acb (READY; branch feat/workspaces-grip-edge-gap-8467 @ 6584a7626; shots qa-shots/8467-grip-real5 @ 478f31ad5)
heartbeat: 2026-12-31T20:49:28Z (loop, real shots running)
