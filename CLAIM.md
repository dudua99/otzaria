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
