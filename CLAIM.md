claim fix-winmotion30
started: 2026-12-30T18:21:18Z
worker: 99-U7
instructions: FIX.md + notes/winacc30.md part B
will do: Windows animation-effects-off -> AppMotion/MediaQuery.disableAnimations live; UiSnack >= SPI_GETMESSAGEDURATION; caret finding
heartbeat: 2026-12-30T18:25:07Z
wip: wip/fix-winmotion30 8e32b3435
done so far:
- test/theme/system_motion_test.dart (6 tests, pass on branch; module missing on dev)
- lib/theme/system_motion.dart (SystemMotion + SystemMotionScope), AppMotion.reducedByPlatform, app.dart builder, main.dart init, UiSnack duration
- runner: channel otzaria/system_motion (read / changed on WM_SETTINGCHANGE)
next: Windows compile/runtime check on windows-2025 (tmp/ branch workflow), related tests vs dev, prbody
heartbeat: 2026-12-30T18:33:44Z
- final branch pushed: fix/windows-reduced-motion-3012 @ 7eb9f0c70 (WM_SETTINGCHANGE block moved to top of MessageHandler to avoid conflict with open #8536; wip/fix-winmotion30 has the older placement)
- Windows probe: run 52812738574 on tmp/winmotion30-1798655148 (delete branch at the end)
- related suites running: 111 files branch / 110 dev
next: read probe logs (PROBE lines), counts, prbody/winmotion30-fix
heartbeat: 2026-12-30T18:56:11Z
- probe 2 (run 52815657201): initial read OK on real Windows (1.9 ms, VM has animations off -> app saw it); live changes from an in-process SPI call did NOT arrive.
- branch now @ 9ef3f2174 ('read' re-reads). probe 3 on tmp/winmotion30-1798656943: external PowerShell SPI change + live reads.
- tmp branches to delete (delete is refused here, 403): tmp/winmotion30-1798655148, -1798656142, -1798656943
next: read probe 3; if live change from another process arrives -> READY; else add re-read on WM_ACTIVATE or report.
done: prbody/winmotion30-fix 243479db8 (READY + WINDOWS-LOCAL-CHECK; branch fix/windows-reduced-motion-3012 @ 9ef3f2174) 2026-12-30T19:13:23Z
