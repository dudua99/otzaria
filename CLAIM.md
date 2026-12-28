claim: fix-load-panels 2026-12-28T15:57Z worker 00-W2
instructions: WORKER.md + FIX.md + notes/new28.md (After the merge of #8306 + load-panels) + notes/load27.md + notes/btn.md §7-12
base: upstream/dev 6e2933a3e
wip: wip/fix-load-panels (not yet)
done so far:
- setup started: tool/perf_probe/setup_linux_probe_env.sh, fetch_real_library.sh (DB only; new engine index not prebuilt), flutter 3.50.1 in /opt/flutter
- reading code: side_panel_host.dart (child disposed after close via ContextOverlayPanel timer: no STAYS ALIVE there), library_panel.dart
next: count builds / statements per panel action (widget test on real v44 + probe), compare to old screens dev 68c5cad04
- 16:10Z env ready (flutter /opt/flutter, library v44 in ~/.cache/otzaria-real-library, no search index: new engine has no prebuilt index -> search panel shows the index-missing view only)
- scenario + instruments pushed: wip/fix-load-panels 16c685d (load-panels/loadpanels_test.dart, ap.patch on integration_test/support/action_probe.dart of perf/action-probe-btn, sq.patch on pub-cache sqlite3-3.9.3)
- RUNNING: dev 6e2933a3e profile build + 1 run normal with --count-builds: OTZ_LOAD_LOG=/root/wk/dev1.log tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/loadpanels_test.dart --cpu normal --data real --runs 1 --warm 1 --count-builds --out dev-normal.tsv
next: read results; then old screens on 68c5cad04 = numbers from prbody/load-library-fix LOADS.tsv (L16 etc.)
heartbeat: 2026-12-28T16:18:54Z (loop)
heartbeat: 2026-12-28T16:33:57Z (loop)
- 16:50Z dev run done, pushed wip/fix-load-panels 3e18858 (load-panels/dev/: tsv, probe lines, statement log). Findings so far: library panel 0 SQL per action; typing 'שולחן ערוך' 14,853 builds (old screen 58,798), max build 132-192 ms normal (old 384-436); library open 6,112 builds max build 70-112 ms, second open the same (session key rebuilds all); close 2,058 builds; switch library->findref 7,332; findref as before (AltToc prewarm L9 known)
- RUNNING: builds pass with rebuild-root attribution (local probe edit) -> /root/wk/dev-roots.tsv
next: find the owner of library-open / close builds (suspect MainWindowScreen setState in _onSidePanelChanged), fix best 1-2 with counting test
heartbeat: 2026-12-28T16:49:00Z (loop)
- 17:35Z REGRESSION found: library panel open = 6,112 builds, max frame 70-112 ms normal (old library screen 'library open from reader' max build 8.8-21.8 ms, react 79-132 vs 201-655 ms). Cause: SidePanelHost KeyedSubtree(session) + ContextOverlayPanel disposes child after close -> every open builds ~16 visible rows x ~150-180 widgets (frame: LAYOUT 106 ms, LibraryCategoryRow x16 = 66 ms inclusive). 0 SQL. Old screen was a KeepAlivePage.
- typing/filter: big improvement vs old (14,853 vs 58,798 builds). findref: same loads as before.
next: per-row widget composition (test/zz_probe/row_count_test.dart local), decide: lighter row vs keep-alive (maintainer decision: session-per-open is by design)
- 2026-12-28T17:01:45Z done: prbody/load-panels-fix aaf13fd0f (NOT READY / MAINTAINER DECISION: library panel rebuilt per open; workspaces relayout regression candidate). wip/fix-load-panels 9306e16
