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
