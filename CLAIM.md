claim: 2026-12-30T13:17:19Z worker 99-U1
item: fs0x0 (notes/pal30.md section fs0x0, method of min30)
wip: wip/fs0x0
next: setup Windows workflow
instructions: notes/pal30.md section fs0x0 (method of min30)
wip: wip/fs0x0 94f029d0c0c5de6a0b6d8531189ac6c4cbffcd54 (= fix/layout-swap-5994 @ 483203ac9 + integration_test/fs0x0_probe_windows_test.dart + .github/workflows/tmp_fs0x0.yml)
done so far:
- probe written; Actions run on tmp/fs0x0-1798637090 (windows-2025): branch lib, dev lib (bcaafd11b app_density + main_window_screen), branch again
- cancelled tmp/fs0x0-1798636775 (compile error)
next: read logs: gh api repos/dudua99/otzaria/actions/runs?per_page=3, grep "FS0X0" in job log; write prbody/fs0x0-fix with numbers
heartbeat: 2026-12-30T13:25:18Z
done so far (2):
- run 52762550657 (tmp/fs0x0-1798638265): fullscreen + SW_MINIMIZE / SC_MINIMIZE / Win+D: view stays 1024x768 (no 0x0) on dev AND branch; lifecycle hidden, framesEnabled false; 0 rebuilds, 0 density flips; windowManager.minimize() in fullscreen = no-op
- now: run on tmp/fs0x0-1798639486 with a positive control (setSize 600x500) + Win32 client rects of top and child HWND
next: read FS0X0 lines of that run; write prbody/fs0x0-fix
heartbeat: 2026-12-30T14:04:52Z
done: prbody/fs0x0-fix 7d4b762244f402c60ed5238383b4b4011ce7ee5c (2026-12-30T14:25:10Z)
