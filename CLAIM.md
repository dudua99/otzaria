claim: fix-hang8458
time: 2026-12-29T14:47:42Z
worker: 99-U8
instructions: FIX.md + notes/crash29.md section hang8458
heartbeat: 2026-12-29T14:51:00Z
done so far:
- probe (synthetic cross-process/thread child + owned popup, WM_SYSCOMMAND timings, UI stack, WCT) pushed as tmp/probe8458-1 (run 52545490931)
next: read the probe log; then WebView2 composition-mode probe; then fix or diagnostics in windows/runner/hang_monitor.cpp (branch fix/syscommand-hang-diag-8458)
heartbeat: 2026-12-29T15:06:05Z
wip: wip/fix-hang8458 49ddc1b (probe source + results/*.txt)
findings:
- PROVEN (windows-2025, run 52546118148): an OWNED popup (WS_POPUP, owner = our top window) whose thread does not pump (other process OR other thread) blocks DefWindowProc(WM_SYSCOMMAND) for SC_MINIMIZE / SC_MAXIMIZE / SC_RESTORE(from max) for the whole hang; stack NtUserMessageCall <- RealDefWindowProcWorker <- RealDefWindowProcW (= report); IsHungAppWindow TRUE; GetThreadWaitChain from a watcher thread names it: UI thread -> SendMessage node (type 2) -> thread pid/tid of the popup.
- NOT blocking: cross-process WS_CHILD (HWND-mode WebView2 style), a same-process child in another thread DOES block.
- Real WebView2 158 (run 52546359890): HWND and composition mode, browser/gpu/renderer/all suspended, busy renderer: SC_* never block (no owned browser windows; composition mode has only an in-process Chrome_WidgetWin_0 child).
- runner: no owned windows on other threads (splash/drag preview are unowned).
next: popups probe tmp/probe8458-3 (context menu / select / tooltip owned by browser?), then diagnostics in hang_monitor.cpp (last WM_SYSCOMMAND + WCT on watcher thread)
heartbeat: 2026-12-29T15:19:40Z
- WebView2 popups (context menu/select/tooltip, composition): owned by a browser-own window, not ours; minimize with browser suspended 15ms -> WebView2 hypothesis NOT reproduced anywhere.
- code: branch fix/syscommand-hang-diag-8458 (also pushed as wip/fix-hang8458-code): test/windows/ui_wait_chain_test.cpp + CI steps, windows/runner/ui_wait_chain.h, SysCommandScope + WCT line in hang_monitor.cpp
next: verify on windows (tmp/probe8458-4: exact CI step + e2e with the real hang monitor), dart tests (startup_watchdog_test etc.), BODY/VERDICT
done: prbody/hang8458-fix 1f16972 (branch fix/syscommand-hang-diag-8458 @ 8c8ada219); tmp/probe8458-1..4 NOT deleted (proxy blocks branch deletion)
