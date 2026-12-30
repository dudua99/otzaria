claim: fix-perf30-joinB
started: 2026-12-30T11:30:25Z
worker: 99-U8
instructions: WORKER.md + notes/pal30.md section perf30-joinB + notes/round29.md perf29 rules + FIX.md
wip: wip/fix-perf30-joinB (not yet)
next: build perf/reader-rebuilds-3012 from upstream/dev, cherry-pick load-hidden3 (5) + load-settings (4)
wip: wip/fix-perf30-joinB 934cad95d
done so far (2026-12-30T11:32:50Z):
- branch perf/reader-rebuilds-3012 on upstream/dev fef4b6567 (#8320 merged; #8306 content in dev = isContentCovered)
- 5 commits load-hidden3 clean; load-settings taken from the on-8306 variant (dev has isContentCovered); 1 conflict in didChangeDependencies resolved (keep tickerMode block + WorkspaceScope.of without listen)
next: pub get, analyze, tests fail-on-dev/pass, related suites, measurements
progress 2026-12-30T11:47:05Z:
- DECISION: dialog part of load-settings (2 commits) dropped: open PR #8480 (RouteStatusAnchor, tab views cached) covers the same rebuild for every isContentCovered caller and conflicts with it in content_covered.dart
- final branch: perf/reader-rebuilds-3012b @ 50085c31e (5 load-hidden3 + workspace test + workspace fix). perf/reader-rebuilds-3012 = old attempt, ignore
- new tests: hidden-tab 4 + workspace 1 pass on branch; on dev 5 fail (LoadContent-live passes on dev as documented)
- running: related suites /tmp/runs/run.sh (list = test/text_book test/tabs test/workspaces test/bookmarks + importers), then dev; profile build of joinb-data/joinb_test.dart in worktree /home/user/m (dev side first)
next: measure dev vs branch 3x alternating normal + weak, compare_action_probe.py; BODY/VERDICT/TABLE
heartbeat: 2026-12-30T12:35:13Z measurements normal x3 done (wip joinb-data/r), weak runs ending; suites paused (SIGSTOP pgid 32248)
heartbeat: 2026-12-30T12:50:24Z (loop)
heartbeat: 2026-12-30T13:05:26Z (loop)
heartbeat: 2026-12-30T13:20:29Z (loop)
done: prbody/perf30-joinB-fix da7688b (branch perf/reader-rebuilds-3012b @ 50085c31e) 2026-12-30T13:25:23Z
