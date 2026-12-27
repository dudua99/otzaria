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
