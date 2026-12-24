claim: fix-btn-nav2
time: 2026-12-24T14:36:36Z
worker: otzaria worker 99-U7 (second unit of the run, ~60 min left: expect a handover)
instructions: QUEUE line btn-nav2 + notes/round24.md + notes/btn.md + prbody/btn-nav-fix FILES.tsv/ACTIONS.tsv
wip: wip/fix-btn-nav2 (not yet)
done so far: nothing
next: read FILES.tsv of prbody/btn-nav-fix, start with the panel open (21,566 widgets): count off-screen
interrupted: 2026-12-24T14:45Z run time budget of the worker (3 h) ends; nothing in lib changed. Free to take over now.
done so far (scout only, base 8baff6110 = btn-nav base, probe perf/action-probe-btn 68c650bb3, real v44, normal, 1 launch --count-builds):
- 'open nav panel' (בראשית) built 14,874 widgets (author's 21,566 was another run/book); 'toc jump' 13,412. Full per-type list: probe-open-nav-panel-builds.log here.
- The TOC tree is NOT the cost: TocViewer uses ScrollablePositionedList.builder (lazy, toc_navigator_screen.dart:611); NavTreeTile=82 rows built.
- The cost is the READER: ReaderLineBlock=166, SmartTextWidget=171, BlocBuilder<SettingsBloc>=171, LayoutBuilder=156 per open. The reader list keeps kReaderCacheExtentScreens = 1.5 screens before AND after (reading_segment_navigation.dart:18, used combined_book_screen.dart:2857/3085, simple_text_viewer.dart:3702) => roughly 3/4 of the 166 rebuilt lines are OFF screen (בראשית ~40 verses per screen; to be counted exactly: log first/last built index vs visible range).
- Each line is wrapped in _inTextColumn (combined_book_screen.dart:3910): LayoutBuilder + BlocBuilder<SettingsBloc> -> a width change (panel opens, reader narrower) rebuilds every built line incl. the cache extent. Open question: is SmartTextWidget rebuilt because of the LayoutBuilder (child instance re-created) or because the whole list rebuilds on the showLeftPane state change? Check with a debug counter: wrap the item builder and count calls on ToggleLeftPane.
next: (1) count visible vs built lines on open nav panel (local log, never committed); (2) find why the line subtree (SmartTextWidget) rebuilds on a pure width change -- if the item builder re-runs on ToggleLeftPane, a buildWhen that ignores showLeftPane in the list BlocBuilder may remove most of it; the width-dependent part must still relayout (equal frames proof); (3) mind #8046/#7939 hunks (toc_navigator_screen.dart, line_scroll_controller.dart). Probe: cd <worktree> && tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/nav_test.dart --cpu normal --runs 1 --warm 0 --count-builds --only 'open nav panel,toc jump' --out x.tsv
takeover: 2026-12-24T15:15:41Z from dd3c7194589f by otzaria worker 99-U9 (new run started 15:14Z)
next: set up probe (perf/action-probe-btn) + real v44 library, then step (1)/(2) of the previous next:
progress 2026-12-24T15:27:59Z (99-U9):
wip: wip/fix-btn-nav2 cbdc97a11 (on upstream/dev 321f6da86): test 9b543ddcb + fix A a64f2b682 (buildOuterList no longer clears _readerItems when only showLeftPane changed) + fix B cbdc97a11 (line item: BlocBuilder<Settings> outside, LayoutBuilder inside wraps the same column -> width change re-wraps, no line rebuild).
done so far: widget count test test/text_book/view/combined_view/side_pane_rebuild_test.dart: dev pane toggle 49 SmartTextWidget builds, width change 49 (20 visible); fix 0 / 0. Fails on dev (2 of 3), passes on branch.
running: probe before-normal (nav2 worktree = upstream/dev + probe files) 'open nav panel,toc jump' 5 runs --count-builds -> /root/work/probe/before-normal.tsv
next: after-normal on wip head (same command), weak before/after, related tests text_book/view, merge-tree vs #8144 #8120 #8114 #7939 #6319 #3036 (combined_book_screen.dart).
heartbeat: 2026-12-24T15:34:44Z (loop)
progress 2026-12-24T15:40:35Z: normal before/after done (5 launches each, m/ here). open nav panel: rebuilds 15,756 -> 12,614 (-20%; SmartTextWidget 204->5, ReaderLineBlock 198->0), ui_cpu 751->607 ms (-19%), reaction 114->109 (noise). toc jump unchanged (13,431).
running: after-weak (nav2 build = branch lib). next: before-weak (revert lib in nav2, rebuild), related tests branch vs base, 'open commentary panel' (commentary_test.dart) before/after = also a reader width change.
heartbeat: 2026-12-24T15:49:46Z (loop)
progress 2026-12-24T15:58:49Z: wip d04065d5c (+ section headings twin). weak before/after (m/): open nav panel rebuilds 21,643 -> 19,584 (-10%), ui_cpu flat; 90 ReaderLineBlock still rebuilt on weak because the scenario does not wait for 'whole book warmed' (loadedLineFlags change clears the item cache inside the action window, dev too).
running: chain.sh = commentary 'open commentary panel' normal before/after.
next: nav_test 'open nav panel' setup + await _warmed(c) (tool repair), re-run weak before/after; tests test/text_book branch vs base; result.
heartbeat: 2026-12-24T16:04:48Z (loop)
progress 2026-12-24T16:10:00Z: commentary 'open commentary panel' normal: rebuilds 9,418 -> 7,054 (-25%), ReaderLineBlock 194 -> 0. BUT ui_cpu/cpu medians higher after (quiet not reached in 3/5 runs) -> suspect background warming in the window (setup did not wait); re-measuring with warmed setup (chain3: before-comm2/after-comm2). Must be resolved before READY (quality rule: idle CPU may not grow).
heartbeat: 2026-12-24T16:19:51Z (loop)
heartbeat: 2026-12-24T16:34:53Z (loop)
progress 2026-12-24T16:36:22Z: weak warmed (before/after-weak2): open nav panel rebuilds 14,912 -> 12,487 (-16%), ReaderLineBlock 168 -> 0; times within noise. commentary warmed (comm2): rebuilds 8,641 -> 6,647 (-23%), lines 163 -> 0; the CPU tail (quiet NONE) appears on BOTH sides (pooled ui_cpu median 485 before / 268 after) -> not a regression.
added probe action 'drag nav panel edge' (m/nav_test.dart; 40 width changes, one per frame). running chain4: drag normal+weak after, then before. tests (91 files importing combined/text_book screen) running on branch, nice 19 core 3.
heartbeat: 2026-12-24T16:49:56Z (loop)
progress 2026-12-24T16:58:22Z: drag nav panel edge normal (5x3 samples): rebuilds 15,008 -> 9,082 (-39%), ReaderLineBlock 488 -> 1, ui_cpu pooled 1,337 -> 811 ms (-39%), frames equal 28. tests (91 files importing reader screens, -j1): branch 1,158 pass / 0 fail; base 1,156 / 2 (the 2 new tests). analyze clean, format clean, ui_lint 0 new. merge-tree vs #8144 #8120 #8114 #7939 #6319 #3036: no new conflict.
running: weak drag before. next: write prbody/btn-nav2-fix (READY), final branch perf/side-pane-reader-rebuild-btn-nav2.
heartbeat: 2026-12-24T17:04:58Z (loop)
