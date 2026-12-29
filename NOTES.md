# perf29-idle (worker U10, 29.12)
Base: upstream/dev bcaafd11b. Linux profile build, Xvfb 1400x900 (openbox), library v44 (fetch_real_library.sh, no index),
15 restored text-book tabs (make_session.py writes window_sessions after a first launch), key-auto-index-update=false (set_pref.dart),
phases launch:60,idle:600,hidden:300 (idle_probe.py from wip/fix-btn-idle). Instrumented build: measure/apply.sh adds a Zone that counts
timer callbacks by creation site + FrameTiming count, dumped every 30 s to $HOME/idle_counters.jsonl (LOCAL ONLY, never in a branch).
Note: without auto-index-off the first minute is the tantivy indexer (105 s CPU in 60 s) - not idle.
