claim: 2026-12-31T14:15Z worker 00-B
item: speed31d perf (20 tabs: background work)
instructions: notes/dec31.md speed31 + speed31d, notes/round29.md perf29 rules, tool/perf_probe/ACTION_PROBE.md
wip: wip/fix-speed31d f65b183 (measure31d/)
done so far:
- env ready, worktree /home/user/wd = upstream/dev aa70ad07f + probe tools; scenario measure31d/tabs20_test.dart on wip/fix-speed31d
- normal run 1 (dev): rest with 20 tabs = 0 frames, 10 ms CPU / 10 s, no builds, no reads (same as 0 tabs). Background blocs emit nothing on switch.
- switch text->pdf rebuilds the HIDDEN text tab's whole visible list (~54 items, ~3000 widgets): cause TickerMode.valuesOf in combined_book_screen.dart:2891 (cacheExtent 0 for hidden tab, 37e6429fa) + reading_extent_estimation.dart:77 dependency.
next: finish 3 normal + 3 weak runs on dev; experiment build without the TickerMode dependency to size it (builds, ui_cpu, rss)
heartbeat: 2026-12-31T14:44:36Z
heartbeat: 2026-12-31T14:51:42Z (loop)
heartbeat: 2026-12-31T15:06:47Z (loop)
heartbeat: 2026-12-31T15:21:51Z (loop)
