claim: fix-start33
started: 2026-12-31T17:08:59Z
worker: 00-C
task: start33 perf (notes/dec31.md speed31 + start33; notes/round29.md perf29 rules). Branch perf/start-3112. Result prbody/start33-fix with TABLE.tsv.
instructions: FIX.md + notes/round29.md perf29 rules + notes/dec31.md start33
wip: wip/fix-start33 (not yet)
done so far: -
next: read older startup reports / LOADS.tsv, build release linux, measure
progress 2026-12-31T17:26:11Z:
wip: wip/fix-start33 001b1cf (probe tools)
done so far: env ready (setup_linux_probe_env.sh, Flutter 3.50.1, v44 at ~/.cache/otzaria-real-library), release build with probe (probe/apply.py), clean home.base (closed with wmctrl -c; kill -9 base made a false crash flow).
running: run_start.sh dev cold 5 + warm 5 (one core taskset -c 0).
finding: Linux PluginProtocolRegistrationService rewrites otzaria.desktop + ~8 Process.run (which/update-desktop-database/xdg-mime, runInShell) on EVERY launch, 2 s after reveal: ~120 ms sync on UI isolate (probe).
next: table of dev runs; per-thread CPU 30 s after reveal; candidate fix = writeIfChanged for the desktop file + run the commands only when it changed.
heartbeat: 2026-12-31T17:30:22Z (loop)
heartbeat: 2026-12-31T17:45:25Z (loop)
