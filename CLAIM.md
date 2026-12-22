claim: 2026-12-22T15:18:05Z worker 99-U7
key: fix-4278z
instructions: FIX.md + notes/DIG22.md + notes/in/<N>.md
wip: none yet
next: read notes
heartbeat: 2026-12-22T15:23:41Z
findings so far: older result 4278-fix (NEEDS REPORTER). Doing real-app (Linux/Xvfb, v41) per-frame measurement harness: settings tabs + reading settings panel + zoomed PDF, wheel/trackpad slow scroll; harness /tmp only (will be in prbody).
next: analyse results, then VERDICT
heartbeat: 2026-12-22T15:52:58Z
- found + fixed: first PDF ZoomIn/Out computed from state.zoom=1.0 while viewer at fit-width (real app 2.093->1.100 + sideways jump). wip/fix-4278z 840870adc (test c97f85cc7). Settings jitter: not reproduced (real-app per-frame measurement).
next: suite counts test/pdf_book branch vs dev, then prbody/4278z-fix READY (Refs)
done: prbody/4278z-fix 7224602 (branch fix/pdf-zoom-step-from-screen-4278 @ 840870adc)
