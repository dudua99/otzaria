# wincontrast30 QA — real app on Windows (windows-2025)

Run 52817999256 (workflow tmp_wincontrast30_qa.yml on tmp/wincontrast30-qa-run2).
Full app (lib/main.dart, App), profile build, library v44 (8,372 text books), window 1028x751.
before = 1276864e5 (dev, base of the branch), after = 66483a166 (feat/windows-contrast-theme-3012).
Captures = the root layer of the app window (all of the app's pixels, no OS frame).
Contrast switched at run time with SPI_SETHIGHCONTRAST; "yellow" = Night sky + SetSysColors
(window 000000, text ffff00, link 00ffff, disabled 00c000, selection ffff00/000000, button 000000/ffff00).
sbs-*.png: left = after, right = before.
Logs: log-before.txt, log-after.txt (states, theme colors, histograms), drive-*.txt, errors-*.txt.

## Second window (run 52822382723, tmp/wincontrast30-mv-run2)
Debug build, portable mode without a library; a real Dart window opened with WindowOpener.openEmptyWindow()
(as test_driver/multiview_smoke.dart). mv-log-*.txt: theme colors of the main window and of the second
window in each state. mv-*-second-*.png: the second window. sbs-second-window-*.png: left = after, right = before.
