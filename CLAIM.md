claim: 2026-12-31T07:41:26Z by 00-A
will: rev8583 per FIX.md + notes/dec31.md section rev8583
instructions: FIX.md + notes/dec31.md#rev8583
wip: wip/fix-rev8583 (none yet)
next: read notes
2026-12-31T07:46:10Z progress: worktree from pr/8583 head 0081fa8fc; wip/fix-rev8583 c526211bc. Items 1 (readableButtonText on buttonFace) and 2 (selection = lineTint in contrast theme) done, test-first, test/theme all green (604).
next: item 3 (statics -> per-theme), 4 (OnSelectedRow tree), 5 (hard-coded colors table), 6 (merge with pr 8576), Windows runner check, NOTES.md.
2026-12-31T07:53:28Z progress: items 1-4 done test-first on wip/fix-rev8583 282771693 (test/theme 641 green incl library rows + tab_search_menu).
next: item 5 (hard-coded colors visible in contrast theme: GRAYTEXT disabled, window buttons, table before/after), item 6 (merge with pr/8576 ae15d620a, flutter_window.cpp both channel blocks), Windows runner check, NOTES.md.
2026-12-31T08:01:03Z progress: items 1-5 done test-first, item 6 merged tree green (wip/fix-rev8583-merge8576 f54a3f9fa, analyze clean, 612 tests). wip/fix-rev8583 ace8fb0d8. Item-5 table in progress (disabled 38% -> GRAYTEXT; fullscreen caption -> system pair; window_manager WindowCaptionButton fixed colors = library change; TextField disabled text = Flutter hard-coded).
next: Windows runner real check (windows-2025, Night sky/Desert/custom) via temp workflow in tmp/* branch; NOTES.md; push to feat/windows-contrast-theme-3012b only when green.
heartbeat: 2026-12-31T08:18:22Z (loop; runner run 52928025777 + suites)
2026-12-31T08:27:34Z done: prbody/rev8583-fix eb038eff9 (READY; PR branch feat/windows-contrast-theme-3012b ff 0081fa8fc..ace8fb0d8)
