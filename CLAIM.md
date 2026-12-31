claim: 2026-12-31T14:15Z worker 00-B
item: speed31d perf (20 tabs: background work)
instructions: notes/dec31.md speed31 + speed31d, notes/round29.md perf29 rules, tool/perf_probe/ACTION_PROBE.md
wip: wip/fix-speed31d f65b183 (measure31d/)
done so far:
- dev baseline normal 3 runs: /root/ap/dev-normal.tsv (container only; summary will go to wip)
- rest with 20 tabs = nothing (0 frames, no builds, no reads)
- branch perf/tabs-3112 (pushed as wip/fix-speed31d-branch @ ef989ac93): 4 commits
  1+2: ToolTabScreen TickerMode dependency -> listener until first show (count test test/tools/tool_tab_visibility_rebuild_test.dart, 3 -> 0)
  3+4: TickerMode.valuesOf inside callbacks (text_book_screen, commentators_tab_screen, search_results_layout, simple_text_viewer) -> getValuesNotifier (count test in text_book_screen_actions_test 'מעבר כרטיסיות', 4 -> 0)
- not changed (decision): hidden text tab list rebuild from cacheExtent TickerMode dependency (37e6429fa, memory) 
next: after-build normal 3 runs (running, /root/logs/fix-normal.log), dev --only 'switch text with side pane to pdf', weak --only switch actions dev+fix, related tests, merge-tree, prbody
heartbeat: 2026-12-31T15:27:39Z
heartbeat: 2026-12-31T15:36:55Z (loop)
takeover: 2026-12-31T17:36:18Z from ecd03e6 (worker 00-D)
progress (00-D 2026-12-31T17:37:37Z):
- fix branch rebased onto upstream/dev 7c7efc06c (4 commits, clean), will push as wip/fix-speed31d-branch2
- container measurements of 00-B were lost (only in /root/ap); redoing dev + fix normal 3 runs with measure31d/tabs20_test.dart
next: build devm/fixm profile, run normal 3 runs each, weak --only switch actions, related tests, merge-tree, prbody
heartbeat: 2026-12-31T18:04:46Z (loop 00-D)
progress (00-D 2026-12-31T18:15:04Z):
- envs: devm = upstream/dev 7c7efc06c + probe overlay (perf/action-probe-btn + measure31 quiet patch + measure31d runner/scenario); fixm = same overlay on wip/fix-speed31d-branch2 (rebased branch)
- dev normal run 1 done (summary pushed to wip/fix-speed31d measure31d/data/), runs 2-3 running
next: fix normal 3 runs, weak --only switch actions, related tests (113 files list in measure31d/data/related.txt), prbody
heartbeat: 2026-12-31T18:19:49Z (loop 00-D)
heartbeat: 2026-12-31T18:34:52Z (loop 00-D)
heartbeat: 2026-12-31T18:49:55Z (loop 00-D)
progress (00-D 2026-12-31T19:04:50Z):
- measurements DONE and pushed to wip/fix-speed31d measure31d/data (dev/fix normal 3 runs, weak 3 runs of 3 actions)
- normal: switch to tool built 7614->4341, build ms 30.4->13.7; close current tab 6339->3066, 20.4->12.8; others same
- weak: same element drop, times dominated by cgroup throttling
- related tests running (fix + dev)
next: test counts, red-check of the two count tests, analyze/format/ui_lint, prbody
heartbeat: 2026-12-31T19:04:58Z (loop 00-D)
heartbeat: 2026-12-31T19:20:01Z (loop 00-D)
done: prbody/speed31d-fix 33f542733 (branch perf/tabs-3112 @ 024412873) 2026-12-31T19:24:54Z
