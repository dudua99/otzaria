claim: fix-re8253b
time: 2026-12-26T23:52:25Z
worker: 00-W4
plan: continue fix/page-shape-initial-links-8176-v3 per QUEUE re8253b + FIX.md + notes/round24.md (profile timing, UI freeze root cause)
wip: wip/fix-re8253b (not yet)
instructions: QUEUE re8253b + FIX.md + notes/round24.md + notes/linuxshots/SHOTS.md; base branch fix/page-shape-initial-links-8176-v3 @ e74bf35cb
done so far:
- 2026-12-26T23:54:15Z env setup started (flutter 3.50.1, apt, library v41)
next: profile build harness (flutter drive --profile -d linux) measuring time-to-text + CPU samples of the freeze, n>=5 per side
- 2026-12-27T00:17:52Z profile harness works (wip/fix-re8253b). First profile cold open on the branch: marked text on screen 1.63 s, max UI gap 0.71 s (debug build showed 3-5 s freeze)
- running: bash /tmp/w/series.sh (after/before x3 launches, 6 opens each); re-run: see wip README
next: compare medians, CPU profile of any gap; decide whether freeze exists in profile
heartbeat: 2026-12-27T00:17:52Z
heartbeat: 2026-12-27T00:33:04Z (loop)
heartbeat: 2026-12-27T00:48:06Z (loop)
done: prbody/re8253b-fix ff9b5d22dea27d2e7b28aeec3a49ddea21d47cbf (NOT READY: profile measurements; branch unchanged; data wip/fix-re8253b @ 1c3ed9988)
