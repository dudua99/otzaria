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
