claim: fix-wincontrast30
time: 2026-12-30T16:17:11Z
worker: otzaria worker 99-U8
instructions: FIX.md + notes/winacc30.md part A
plan: Windows contrast theme -> highContrastTheme built from GetSysColor, live via WM_SYSCOLORCHANGE
wip: wip/fix-wincontrast30 (not yet)
---
2026-12-30T16:30:17Z progress
wip: wip/fix-wincontrast30 313b9300b
done so far:
- lib/theme/windows_contrast_theme.dart: GetSysColor (win32 FFI) -> ColorScheme + AppSurfaceColors; MaterialApp highContrastTheme/highContrastDarkTheme in lib/app.dart
- runner: otzaria/system_colors "changed" on WM_SYSCOLORCHANGE
- test/theme/windows_contrast_theme_test.dart (5 themes)
next: run tests; real Windows check via tmp/ workflow on windows-2025 (SPI_SETHIGHCONTRAST while running)
---
2026-12-30T16:36:13Z heartbeat
wip: wip/fix-wincontrast30 75fa4ae53 (2 commits: test, then fix; note: this wip ref was rewritten once by mistake with -f, own branch only)
running: real Windows probe tmp/wincontrast30-1 (actions run 52792473433, integration_test/windows_contrast_probe_test.dart); local related tests branch vs base (/tmp/runtests.sh)
next: read probe log, BODY/VERDICT, prbody/wincontrast30-fix
heartbeat: 2026-12-30T16:48:55Z probe run 52792473433 still building; wip 4468b47fe
heartbeat: 2026-12-30T17:02:05Z waiting for probe run 52792473433
heartbeat: 2026-12-30T17:14:13Z waiting for probe run 52792473433
heartbeat: 2026-12-30T17:24:20Z waiting for probe run 52792473433
heartbeat: 2026-12-30T17:40:02Z final branch feat/windows-contrast-theme-3012 @ 66483a166 pushed; waiting probe
heartbeat: 2026-12-30T17:48:30Z probe 1 failed (full app did not reveal without scenario data, 3 min); probe 2 run 52806071745 on tmp/wincontrast30-2 (own MaterialApp + real runner)
heartbeat: 2026-12-30T17:55:06Z probe 2 running
done: prbody/wincontrast30-fix 0cdc5ee (2026-12-30T18:01:57Z); branch feat/windows-contrast-theme-3012 @ 66483a166
