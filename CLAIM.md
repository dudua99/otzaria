claim: fix-btn-tabs2
time: 2026-12-24T10:50:46Z
worker: 99-U7
instructions: WORKER.md + notes/round24.md + notes/btn.md section 0 + notes/btn-tabs2.md
next: read notes, measure
heartbeat: 2026-12-24T10:56:56Z
done so far:
- env: flutter 3.50.1 at /root/sdk/flutter, probe env (setup_linux_probe_env.sh after apt-get update), library v44 fetched (no index)
- widget test: strip rebuild on switch ≈ 29 widgets per tab (3 tabs 251, 15 tabs 531, 40 tabs 1256), all strip items rebuilt
next: profile build + probe with by-type counter (probe-local.diff from prbody/btn-reader-fix) on tabs_test.dart switch
heartbeat: 2026-12-24T11:10:47Z
done so far:
- debug attribution (local scenario integration_test/action_probe/tabs2_attr_test.dart, debugOnRebuildDirtyWidget roots per frame): warm switch 3 tabs = 2,303 rebuilds in debug; 1,926 (84%) under the main body Builder of main_window_screen.dart (context.select TabsBloc currentTab/activePane for _showChromeOnNewPage, 00ddb62d6); strip 243 (3 tabs) / 511 (15); FocusScope under KeyboardShortcuts 133-157
- fix 1 committed: wip/fix-btn-tabs2 60a865f93 (test 68e9f616d + listener instead of select)
next: re-run attribution with fix; profile before/after (base worktree /root/base, after /root/wt) with tabs_test.dart switch 3/15/40 --count-builds, 5 launches each; then question 2 (strip)
heartbeat: 2026-12-24T11:18:39Z
done so far:
- after fix 1 (debug count, warm switch): 3 tabs 2,303 -> 1,903; 15 tabs 2,187 -> 1,787. Owners of the rest: FG reader list rebuild (cacheExtent 0->N via TickerMode, by design) ~760; strip ~240/470; reader top bar actions rebuilt by TourTargetsScope.enabledOf in text_book_screen _buildReaderActions ~165
- profile binaries: base /root/base (built), after /root/wt (building)
next: profile measure base vs after, 5 launches each, normal (+weak), switch tab 3/15/40; decide Q2 (strip) scope
heartbeat: 2026-12-24T11:36:12Z
done so far:
- wip/fix-btn-tabs2 165d53b40: 4 commits (main body fix + strip memo + TabThumbnailScope notify fix), tests pass locally
- strip widget test: switch with 15 tabs rebuilds 3 items instead of 15
next: related tests branch vs base (63 files), flutter analyze, profile build of /root/wt, measure base vs after (switch tab 3/15), write prbody/btn-tabs2-fix
heartbeat: 2026-12-24T11:46:59Z
done so far:
- related tests (63 files importing title bar/main window/strip/thumbnail): branch 1,443 passed, base 1,437 passed (diff = 6 new tests); analyze/format/ui_lint clean; merge-tree vs #7417 #8104 clean
- measurement running: /root/scen/measure2.sh (alternating base/wt, 5 launches each, switch tab 3/15/40, normal, --count-builds); Q3 scenario /root/scen/tabs3_test.dart (copy kept in wip notes later)
next: weak 2 launches each; Q3 run; prbody/btn-tabs2-fix
heartbeat: 2026-12-24T11:51:05Z measurement running (n-*.tsv in /root/scen); first launch rebuilds after: 3 tabs 3,441 / 15 tabs 2,766 / 40 tabs 3,757
heartbeat: 2026-12-24T12:08:12Z (loop)
heartbeat: 2026-12-24T12:23:14Z (loop)
interrupted: 2026-12-24T12:45Z the 5-hour usage limit stopped the run (12:04Z), its container is gone
next: read the HANDOVER paragraph in notes/btn-tabs2.md (cloud-notes), then continue with what it lists as left
