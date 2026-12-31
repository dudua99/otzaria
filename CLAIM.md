claim: fix-re8564c
started: 2026-12-30T23:11:44Z
worker: 99-U9
what: re8564c — close the three open points of PR #8564 (rail icon, locator icon, selected TOC heading) on a real Windows runner.
instructions: FIX.md + prbody/re8564-fix VERDICT/BODY + notes/pal30.md sections qa3012c/new30i
wip: wip/fix-re8564c (not yet)
done so far: -
next: read notes, fetch branch feat/windows-contrast-theme-3012b @ 0059c747f and tmp/re8564-run1

update 2026-12-30T23:24:55Z:
wip: wip/fix-re8564c 0081fa8fc (worktree from feat/windows-contrast-theme-3012b @ 0059c747f)
done so far:
- point 1 (rail icon 2B2B2B/000000=1.48, 000000/000000): it is NOT NavRailItem but NavPanelToggleButton (lib/widgets/navigation/nav_side_panel.dart:395 colour onSecondaryContainer on window bg). Fixed with AppSurfaces.selectedLabel.
- point 2 (find-ref icon on 2C2C3A / 1F3A1B): selected bar buttons (AppSurfaces.barButtonSelected = 12% onSurface, icon onSecondaryContainer). Fixed: barButtonSelected = secondaryContainer in contrast; BarSplitButton selected uses onSelectedTheme.
- test/theme/contrast_pairs_test.dart +50 cases: fail on 0059c747f (38 pairs), 290/290 pass after (a783b7498 test, 0081fa8fc fix)
- Windows probe improved (widget chain of every failing item, opens TOC tab via NavPanelTabHeader 'ניווט', hover/focus states): branch tmp/re8564-run2, run 52861562884 (before=0059c747f, after=0081fa8fc). Output branches tmp/re8564-out-{before,after}-52861562884.
next: read log-after.txt of that run; check toc tiles>0; then full related tests vs dev, analyze, BODY.

update 2026-12-30T23:38:35Z: run2 failed to build (probe const set duplicate); re-run on tmp/re8564-run3, run 52863571339. Local suite of 175 related files running (branch, then base 0059c747f). merge-tree with upstream/dev 87075345d clean. ui_lint 0 new. next: read tmp/re8564-out-*-52863571339 logs.

update 2026-12-30T23:57:02Z: run3 (52863571339) after: TOC opened (12 tiles, 1 selected), toc/rail/hover/focus 0 below in Night sky + yellow; the two old icons gone. Remaining items in library/findref/tools/plugins states are TOC texts COVERED by the side panel (pixels show the panel, not the TOC) -> probe false positives. run4 (52866174291, tmp/re8564-run4) adds a covered-text filter. Branch suite 175 files: 5572 pass 0 fail. next: read run4 logs, write BODY/VERDICT, push prbody/re8564c-fix + fix branch.

update 2026-12-31T00:19:17Z: fix pushed to feat/windows-contrast-theme-3012b @ 0081fa8fc (ff). shots qa-shots/re8564c-real @ 9704ff2. Writing BODY/VERDICT -> prbody/re8564c-fix.

done: prbody/re8564c-fix 96d5ee2 (READY, branch feat/windows-contrast-theme-3012b @ 0081fa8fc) 2026-12-31T00:20:28Z

done (corrected): prbody/re8564c-fix c25dded — open-PR conflicts corrected (#8576 flutter_window.cpp, #8545 CI_ENFORCEMENT.md; both pre-existing on 0059c747f) 2026-12-31T00:34:21Z
