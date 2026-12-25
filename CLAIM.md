claim: fix-btn-links2
time: 2026-12-24T23:17:29Z
worker: 99-U8
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-links.md + notes/btn-links2.md
wip: (none yet)
done so far:
- env ready in this container (flutter, probe, library v44+index)
next: read notes + prbody/btn-links-fix, width table (step FIRST)
heartbeat: 2026-12-24T23:20:52Z
wip: wip/fix-btn-links2 15c8b72 (links_width_test.dart + links-sample.tsv: 322 real lines with >60 links, 304 books, from v44 by sqlite)
done so far:
- read notes/btn-links.md, btn-links2.md, prbody/btn-links-fix VERDICT, package code (_buildSubmenuChildren, buildAppMenuRowContent, calculateAppMenuLabelMaxWidth, contextMenuMaxWidth 320)
- running: width table in the real app (probe scenario links_width_test.dart, output /tmp/w/links-width.tsv)
next: table of widest fallback/resolved label vs labelMax at scale 1.0/1.5 -> choose threshold; then the window+spacers mechanism
heartbeat: 2026-12-24T23:34:30Z
wip: wip/fix-btn-links2 e5007f5
done so far:
- FIRST (fallback labels, 322 real lines / 304 books, Linux Roboto->fallback font, labelMax 272 px = 320 - 2x24): NO threshold <= 150 makes the panel always max width. menu_links > 60: 39 of 144 lines below the max at scale 1.0 (min ratio 0.33: מדרש אגדה 5179, 131 links, widest 88 px), 17 at 1.5. >150: 4/27 below at 1.0; >300: 0/11 (min 1.08, too thin for Windows fonts). => the width must be measured (batched menu_rows.dart measurement + one optional label-future field), as notes/btn-links2.md says for that case.
- lead: resolving all labels of a line at once (as the menu does when the MAIN menu opens) overflows the DB read worker: 29x 'DbReadWorkerBusy: worker queue capacity' (getBookTocFromDb of other books) in run 1; Link._computeDisplayReference catches the error and CACHES the fallback string -> labels can stay short for the session. Verify in the real right-click path.
- lead: one displayReference future never completed in pass 2 (hang) -> timeout 3 s added to find which.
next: pass 2 (resolved labels, menus > 60, running: links_width_test.dart -> /tmp/w/links-width.tsv); then implement window + spacers (notes/btn-links2.md) on perf/links-submenu-window-btn-links2 from current upstream/dev
heartbeat: 2026-12-24T23:48:12Z
wip: wip/fix-btn-links2 b5a2f64 (WIDTH-TABLE.md = the table + leads; links_width_test.dart, links_overflow_test.dart, links-sample.tsv, links-width-*.tsv, label-timeouts.txt)
done so far:
- step FIRST finished (WIDTH-TABLE.md): no threshold <= 150 keeps the panel at max width (menu rows > 60: 37/144 lines narrower even with resolved labels; > 150: 3/27; > 300: 0/11 but margin 1.08 on Linux fonts; > 500: 0/6, margin 1.40). => measure the width (batched menu_rows.dart) + the optional label-future field.
- real right-click check (links_overflow_test.dart): 533 vs 512 fallback-looking labels (plain vs prewarmed 4 at a time) on בראשית line 2 -> ~21 labels stay short; repeat before trusting.
- design notes for the mechanism: keyboard nodes are registered per index at build (_MenuKeyboard.register in _buildLeafEntry); with spacers register ALL rows' nodes in _buildSubmenuChildren without widgets, and the window must listen to keyboard.highlight and grow to the highlighted index before _KbHighlight.showOnScreen; dividers in the links menu (groups) are 9 px (Padding 4+4 + Divider 1), rows one height -> prefix offsets per kind.
interrupted: 2026-12-24T23:48:12Z worker 99-U8 run budget (3 h) over; nothing uncommitted is needed
next: implement window + spacers on perf/links-submenu-window-btn-links2 from current upstream/dev per notes/btn-links2.md (take the tests/scenario of perf/links-submenu-lazy-btn-links and the 2 commits of perf/context-menu-panel-once-btn-readerA2 17eb8f082); env: tool/perf_probe setup + fetch_real_library --with-index

takeover: 2026-12-25T07:36:24Z from 4dcc815 (worker 00-D)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-links.md + notes/btn-links2.md
next: env setup, then implement window + spacers on perf/links-submenu-window-btn-links2 (per previous next:)
heartbeat: 2026-12-25T07:49:47Z
wip: wip/fix-btn-links2-branch 038a7f8b6 (branch perf/links-submenu-window-btn-links2 = upstream/dev 5d1510840 + readerA2 2 commits + wip commit)
done so far:
- mechanism implemented: packages/otzaria_context_menu/lib/src/windowed_menu_rows.dart (window of real rows + 2 _RowsSpacer render boxes whose hidden child = Stack of the 2 widest label rows per icon class; labelFuture field; measureAppMenuLabelWidths in menu_rows.dart)
- test/long_submenu_window_test.dart 14/14 pass (semanticsEnabled:false; reference = ensureSemantics -> today's path)
next: mutation check of tests, app tests, line trimming, real-app probe
heartbeat: 2026-12-25T08:06:34Z
branch pushed: perf/links-submenu-window-btn-links2 ba41abf67 (upstream/dev 5d1510840 + readerA2 2 commits + test commit + change commit)
done so far:
- package suite on branch 207/207 (before trim); new test file 15/15; mutations (divider extent, narrowest template, no keyboard move, post-frame width) each caught
- probe env: /opt/otzaria-probe-env.sh ready; library v44 (no index) downloading; dev probe tree /home/user/probe building (scenario readerb2_test.dart from prbody/btn-links-fix, 'links submenu' 946 links)
next: app tests branch vs base (53 files), real-app probe dev vs branch normal+weak, prbody
heartbeat: 2026-12-25T08:15:57Z
done so far:
- package tests branch 207/207, base 191/191; app tests (53 files importing the menu/link code) branch 896/896
- ui_lint: 0 new
- probe trees: /home/user/probe = upstream/dev 5d1510840 + probe files, /home/user/probe2 = branch ba41abf67 + probe files; scenario readerb2_test.dart (prbody/btn-links-fix); dev smoke: links submenu 72,801 builds
- running: /tmp/series.sh = interleaved dev/branch x3, normal then weak, --only 'links submenu,commentators submenu' (cmd: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/readerb2_test.dart --cpu normal|weak --runs 1 --count-builds --only 'links submenu,commentators submenu')
next: collect TSVs, app tests on base, prbody/btn-links2-fix
heartbeat: 2026-12-25T08:30:57Z
- branch now e4ef8102e (+ app test commit test/widgets/app_context_menu_long_submenu_test.dart, 3/3 pass)
- FINDING: Linux Flutter app always has semantics enabled -> the gate (today's path when semantics are on) keeps Linux unchanged; measured the windowed path with a LOCAL uncommitted probe2 patch removing the gate (= Windows users without a UIA client)
- first pair normal: links submenu ui_block 716 -> 53 ms, max build 439 -> 32, rss 1020 -> 866 MB; series still running (/tmp/series.sh), base app tests running
next: finish series (weak), base app counts, prbody
heartbeat: 2026-12-25T08:44:20Z normal series 3+3 done; weak running; base app tests 896/896
done: prbody/btn-links2-fix f503e680e (PARTIAL; branch perf/links-submenu-window-btn-links2 e4ef8102e) 2026-12-25T08:54:56Z
