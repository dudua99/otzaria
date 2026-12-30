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
