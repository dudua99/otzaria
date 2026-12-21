claimed: 2026-12-21T20:28:08Z worker U10
item: 7965 bug — right-click on highlighted paragraph opens empty menu
instructions: FIX.md + notes/7965.md
wip: wip/fix-fix-7965 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T20:31:38Z
wip: wip/fix-7965 2a9feaec8 (test/text_book/view/combined_view/highlighted_line_context_menu_test.dart — harness copied from combined_view_note_entry_test)
done so far:
- symptom mechanism: packages/otzaria_context_menu/lib/src/context_menu_region.dart _openContextMenu inserts the overlay (transparent barrier = the two SizedBox.expand layers) with the panel inside Visibility(visible: _isMenuVisible). _isMenuVisible becomes true ONLY in _repositionContextMenuWithinOverlay (post-frame). It stays false -> "barrier without items" when: post-frame sees !mounted || !_isMenuOpen, OR _menuPanelKey.currentContext has no sized RenderBox (panel build threw / duplicate GlobalKey), OR _menuOverlayEntry == null.
- NOT reproduced in widget harness (CombinedView + stub bloc): highlightText+permanentHighlightLine, + highlightRange(1,1,5,9), + selectedIndex=1, continuous false/true -> menu 'הערה' visible (4/4 pass on dev a1ec75174).
- not tried: Rashi as MAIN book (isRashiTitle -> LaazCommentarySubBlock under lines), state after a link opened from the 'קישורים' submenu and returning to the tab (Rambam path), real search-result open path (book_open_coordinator highlightRange + pinpoint), 7928b branch.
interrupted: 2026-12-21T20:31:38Z worker U10 stopped (run time budget); needs a REAL-APP reproduction (Linux build per notes/linuxshots/SHOTS.md) of both repro paths, then check which of the 3 conditions above fails (debugPrint in _repositionContextMenuWithinOverlay).
next: real-app repro on dev a1ec75174; then the same on fix/right-click-cleared-selection-menu-7928 @ 39ab2d948
note 2026-12-21T20:40:23Z: 7928b is now upstream PR #7999 (dudua99) — it touches packages/otzaria_context_menu/lib/src/context_menu_region.dart; re-test 7965 on pr/7999 too and merge-tree with it.
takeover: 2026-12-21T21:56:36Z from 73199eb91928507ca34688da37d8021e061a6cec by worker 99-U8
next: read notes, real-app repro setup per SHOTS.md
heartbeat: 2026-12-21T21:58:46Z 99-U8 — env setup running (/tmp/w/env/setup.sh: apt+WPE+lunar libs; flutter 3.50.1 at /opt/flutter OK; library v44 download /tmp/w/lib/dl.sh with manifest sha). Plan: real-app harness integration_test/shots_7965_test.dart based on wip/shots-7961r (scenario C = search + double-tap result) → right-click the highlighted line, log FlutterError + menu panel state.
heartbeat: 2026-12-21T22:03:39Z 99-U8 — first real-app build+run: bash /tmp/w/run.sh r1 S (harness integration_test/shots_7965_test.dart + local [CMDBG] debugPrints in context_menu_region.dart)
heartbeat: 2026-12-21T22:18:31Z 99-U8 — real app works (Linux native, flutter 3.50.1, library v44 + index). PATH 1 NOT reproduced on dev a1ec75174: search "למה פרשה זו סתומה" → result onDoubleTap → Rashi line 2914 (searchText highlight) → right-click ×3 (also after Esc, after left-click elsewhere): menu 13 entries, panel size 306x412 visible. Next: path 2 (Rambam מגילה וחנוכה ד,א → קישורים → submenu item → back → right-click).
heartbeat: 2026-12-21T22:26:29Z 99-U8 — PATH 2 NOT reproduced on dev either: Rambam מגילה וחנוכה (line 52 = ד,א) → right-click → קישורים → "שבת, דף כא." (new tab) → SetCurrentTab back → right-click halacha א: 11 entries, panel 216x340 visible; halacha ב too. Running r9 = both paths with mouse hover before the click.
done: prbody/7965-fix 1d51a2272 (NOT READY: not reproduced on dev real app; NEEDS REPORT) 2026-12-21T22:37:43Z 99-U8
