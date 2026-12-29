claim: fix-hang8458
time: 2026-12-29T14:47:42Z
worker: 99-U8
instructions: FIX.md + notes/crash29.md section hang8458
heartbeat: 2026-12-29T14:51:00Z
done so far:
- probe (synthetic cross-process/thread child + owned popup, WM_SYSCOMMAND timings, UI stack, WCT) pushed as tmp/probe8458-1 (run 52545490931)
next: read the probe log; then WebView2 composition-mode probe; then fix or diagnostics in windows/runner/hang_monitor.cpp (branch fix/syscommand-hang-diag-8458)
