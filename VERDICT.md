NOT READY
MAINTAINER DECISION: the library side panel is built from scratch on every opening (session-per-open, side_panel_host.dart:103-108 + context_overlay_panel.dart:178-190): 6,112 widget builds and a 70-112 ms frame per open on normal, against 8.8-21.8 ms for the old library screen (a KeepAlivePage). Keep the library panel alive between openings, or make the rows lighter? Plus a second regression candidate whose cause is not found yet: opening the workspaces menu lays out all hidden text tabs again (19,1k builds, one 145 ms frame).

Unit: load-panels (notes/new28.md, "After the merge of #8306"). dev 6e2933a3e, real library v44, 15 text tabs open, Linux profile build on Xvfb, action probe of perf/action-probe-btn, normal profile, 1 launch x (cold + warm + builds pass) for all 13 actions + 3 attribution launches. No code change: no branch.
Ledger: LOADS.tsv (10 rows). Raw TSVs, probe lines, attribution, statement log, scenario and the local instruments: wip/fix-load-panels @ 9306e16 (load-panels/).

Against the old screens (dev 5d32e38bf numbers from prbody/load-library-fix, same tool):
| action | old screen | new panel (6e2933a3e) | |
|---|---|---|---|
| open library (from the reader) | react 79-132 ms, max build 8.8-21.8 ms | react 201-655 ms, max build 70-112 ms, 6,112 builds, second open the same | REGRESSION (P1) |
| typing 'שולחן ערוך' letter by letter | 58,798 builds, max build 363-436 ms | 14,853 builds, max build 132-192 ms | 4x better |
| one-shot 'משנה ברורה' | 5,487 builds, max build 18-32 ms | 2,983 builds, max build 14-37 ms | better |
| find-ref open / typing | prewarm ~970 ms once, 30 ms SQL first query | 1,488 ms once (same 490,498 + 43,005 rows), 30 ms | same loads |
| history / bookmarks open | max build 12-27 / 4-5 ms | 8-14 / 6-14 ms | fine (history here ~15 rows, not 200) |
| workspaces open | (modal dialog) | 19,102 builds, max build 111-168 ms | REGRESSION candidate (P10) |

Owners (btn.md §8):
- Library open: the slowest frame is the LAYOUT pass after ContextOverlayPanel builds the deferred child: 106 ms, 2,898 builds, of which 16 LibraryCategoryRow = 66 ms inclusive; the rest is the search field (RtlTextField 1,104 builds over the open, focus animation) and the panel frame. One LibraryCategoryRow = 128 elements (widget test in wip: row_count_test.dart): the info button 60 (M3 IconButton + Tooltip + ink), Material+InkWell+Focus+Semantics wrapper ~25, icon 11, chevron 11. 0 SQL statements and 0 file reads during the open.
- Library typing: slowest frame LAYOUT 150 ms with 7,536 builds = 26 result rows replaced at once (24 LibraryBookRow, ~290 widgets each; BookHoverPreview x24 = 65 ms inclusive), then a 51 ms frame where all rows lay out their texts again (Tooltip x105 from OverflowTooltipText, FutureBuilder<List<bool>> x24 of BookActionsMenuButton). Cause of the second frame not proven.
- Workspaces open: one LAYOUT frame 145 ms with 16,677 builds: BarButton x150 = 15 tabs x 10, AdaptiveSidePane x30, TextBookStateBuilder x30, BlocBuilder<TextBookBloc> x45, LayoutId x105. History and bookmarks open through the same _FlyoutHost and build only ~2,500, so it is something of the workspaces menu (initState sends FlushHistory + LoadWorkspaces); the trigger was not found in the time of this run.
- Close / switch: MainWindowScreen setState in _onSidePanelChanged (main_window_screen.dart:2208-2221): 2,058 builds on close, below the bar; needed for the nav highlight and panel placement.

Checked and fine: no panel or flyout content is built or read while closed (P7), nothing stays alive after close (child disposed after the slide-out), find-ref prewarm is guarded (warm opens 0 SQL), library panel actions read 0 SQL (catalog in memory).
Not measured: the search panel with results and its scope menu (no index of the new engine for v44 in the cloud: the panel shows the index-missing view; 2,293 builds, max build 9-24 ms); the page-size book hover preview (needs a mouse hover in the probe); weak profile (no change to measure; all owners above are UI-thread builds, x4-6 on weak). Every number is one launch: the deterministic parts are the build counts, the SQL counts and the attribution.

Why no fix here: P1 needs either keeping LibraryPanel alive between openings, which reverses the deliberate session-per-open design (side_panels_controller.dart: "משתנה בכל פתיחה, כדי שתוכן החלונית ייבנה מחדש") and moves the per-open parts of LibraryPanel.initState (refocus, contentBack, marks, LoadLibrary, LinkPreviewOverlay.dismiss in dispose) to open/close hooks, or a lighter row (the info button is half of a row), which changes how the row is built and needs the designer. P10 has no proven cause yet.
Suggested next rows: (1) p10: find and fix the workspaces relayout (counting test: opening the workspaces menu builds no TextBookStateBuilder); (2) after the decision, P1 (a) or (b) with a counting test "second open builds < 500 widgets" or "row <= N elements"; (3) P2 second frame of the results.

Reproduce: apply load-panels/action_probe-loadlog-roots.patch to integration_test/support/action_probe.dart of perf/action-probe-btn and load-panels/sq.patch to ~/.pub-cache/hosted/pub.dev/sqlite3-3.9.3/lib/src/implementation/statement.dart (local only), copy loadpanels_test.dart to integration_test/action_probe/, then
  OTZ_LOAD_LOG=/tmp/l.log tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/loadpanels_test.dart --cpu normal --data real --runs 1 --warm 1 --count-builds --out /tmp/p.tsv [--only 'workspaces open']
  python3 load-panels/agg.py /tmp/l.log 'act library' 8
Note for the next unit: tool/ci/prepare_native_build_dependencies.py leaves CMAKE_INSTALL_PREFIX=/usr/local in build/linux/x64/profile/CMakeCache.txt, so the bundle is installed to /usr/local and the probe says "no profile binary"; set it to <repo>/build/linux/x64/profile/bundle and run ninja install.
