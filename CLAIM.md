claim: fix-7887c
started: 2026-12-27T06:08:38Z by worker 00-C
plan: notes/ms27.md section 7887c — test trackpad_pan_recognizer scale jitter at PdfBookScreen level, root fix
instructions: FIX.md + notes/ms27.md 7887c
heartbeat: 2026-12-27T06:17:52Z
branch: fix/pdf-trackpad-scale-jitter-7887 (local; wip/fix-7887c when committed)
done so far:
- suspect CONFIRMED at PdfBookScreen level (probe): scale 1+-1e-6..5e-3 in a plain trackpad scroll -> fling 0 (dev with scale 1: fling 56-96), horizontal drift 0.4-1.9 (axis lock lost), zoom changes. Root: db13041f6 _beginScaleIfNeeded 'event.scale == 1'.
- env: needs apt libgtk-3-dev for super_native_extensions native assets
next: failing test commit, then fix: use _pinchScaleDeviation in _beginScaleIfNeeded
heartbeat: 2026-12-27T06:35:24Z (loop; related tests running: /tmp/w/run.sh on branch + base)
heartbeat: 2026-12-27T06:50:26Z (loop; related tests running: /tmp/w/run.sh on branch + base)
done: prbody/7887c-fix d29ae2836 (branch fix/pdf-trackpad-scale-jitter-7887 @ 05647a0b1) 2026-12-27T06:51:20Z
