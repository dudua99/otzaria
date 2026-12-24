claim: fix-btn-settings2b
time: 2026-12-24T22:14:00Z
worker: 99-U8
what: btn-settings2b perf per notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-settings2 + prbody/btn-settings2-fix
wip: (none yet)
done so far:
next: setup env, read rules
heartbeat: 2026-12-24T22:14:58Z
done so far:
- worktree /tmp/w/base on upstream/dev 6bd20bed1, branch perf/settings-dialogs-btn-settings2b; probe files from origin/perf/action-probe-btn f1509e686 (uncommitted)
- running in background: flutter 3.50.1 -> /opt/flutter; setup_linux_probe_env.sh; fetch_real_library.sh --with-index
next: write integration_test/action_probe/settings2b_test.dart (base: wip/fix-btn-settings1 settings1_test.dart) for shortcuts editor, library setup dialog, report dialog, backup/export/reset, update check; read code meanwhile
heartbeat: 2026-12-24T22:32:18Z (loop)
heartbeat: 2026-12-24T22:33:46Z
wip: wip/fix-btn-settings2b ceeb51e
done so far:
- env ready (flutter /opt/flutter, probe env, library v44 + index), profile build OK
- trial normal 1 launch (wip trial1-normal.tsv): books list open cold block 103 ms (warm 30); report dialog cold reaction 717 ms vs warm 186 (UI not blocked -> async wait); text-field caret keeps app non-quiet (drawing only); dynamic shortcut / reset dialog fine
next: finder fixes verified (trial2), then 5 launches normal --count-builds, then weak; investigate books list initState (7k _BookRow.fromBook) and report dialog cold latency
heartbeat: 2026-12-24T22:47:20Z (loop)
heartbeat: 2026-12-24T23:02:23Z (loop)
heartbeat: 2026-12-24T23:03:08Z
done so far:
- before-normal (5 launches, wip before-normal.tsv): shortcut change 11,825 widgets (tab 5,981 + reader ~1,529 + library/chrome ~4.3k), block 49-58 ms; books list open 5,671; report dialog 5,120
- before-weak (3 launches, running): by max_build_ms all actions of the area within budget (shortcut change 28-34 ms build); report dialog FIRST open reaction ~565 ms weak / 414 normal vs warm ~240/162, UI thread idle -> async wait
next: local timestamps (uncommitted) in app_report_dialog.dart to find the cold wait; then ledgers + prbody (likely PARTIAL/SCOUT)
done: prbody/btn-settings2b-fix 988f006 (PARTIAL: all measured actions inside the weak budget; next N1-N3 in VERDICT)
