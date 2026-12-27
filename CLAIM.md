time: 2026-12-27T14:52:46Z
worker: 00-W1
plan: load-plugins queue row (measure area, LOADS.tsv normal+weak, best 1-2 fixes over threshold)
instructions: FIX.md + notes/round24.md + notes/load27.md + btn-* VERDICT of the area
wip: wip/fix-load-plugins (not yet)
next: read the three prbody results and PR #8320 branch
heartbeat: 2026-12-27T14:54:27Z
done so far:
- read load27.md, prbody/btn-plugins-fix (partial; otzaria.org blocked -> no bundled archives in cloud; prewarm F1 is Windows/Android only), plugin lines of load-launch/load-net/load-tools ledgers
- base upstream/dev 2eb9b4caa; Flutter 3.50.1 downloading to /opt/sdk
next: code ledger of launch-time plugin work (PluginSystemBloc LoadPlugins + sync steps, seed, timers, listeners); then a counting test with 3 synthetic installed plugins
heartbeat: 2026-12-27T15:25:14Z
- wip: wip/fix-load-plugins d3ae3fb9a (5d2e24275 test fails on dev 2/4, 6957d6fda fix; probes in test/zz_probe on wip only)
- ledger from code (3 bundled plugins, none opened): calendar.event isolate read per book switch = 1.3 ms wall / 1-1.7 ms CPU -> below threshold. Linux protocol registration (raw/FULL bundle, no system .desktop): every launch rewrites otzaria.desktop + 6 shell spawns = ~100 ms wall, ~50 app + ~45 child CPU ms -> FIXED: steady 6-9 ms, 0 child CPU
next: dev baseline repeats, plugin + main related test files, merge-tree vs open PRs, LOADS.tsv + BODY + VERDICT -> prbody/load-plugins-fix
done: prbody/load-plugins-fix f3422d05b (READY, branch perf/linux-protocol-registration-load-plugins @ 887a396fa) 2026-12-27T15:40:56Z
