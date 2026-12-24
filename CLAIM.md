claim: fix-p24-ci
time: 2026-12-24T04:54:40Z
worker: 99-U7
instructions: WORKER.md + notes/round24.md + notes/p24-ci.md
wip: wip/fix-p24-ci (not yet)
next: setup flutter, reproduce per-file test cost on one shard
heartbeat: 2026-12-24T05:04:05Z
done so far:
- pinned SDK (palmoni5/flutter 2289e3eb, tag 3.50.1 locally) at ~/flutter; libgtk-3-dev needed for super_native_extensions hook
- generate_search_index: 'dart' instead of 'dart run' saves ~8s (shard, warm shared cache) but first flutter test then pays ~8s more (14.3 vs 6.3s) -> net 0 in shards. Analyze job: dart test of design tests rebuilds hooks anyway (54s cold) -> net 0 there too. Analyze has no hooks cache step (cold 60s vs 8s warm).
next: per-file cost on 100 files of shard 0, -j4 vs --experimental-faster-testing
heartbeat: 2026-12-24T05:26:49Z running full shards locally (~/p24/run.sh full<i> shard<i>.txt -j 4) to rank test bodies; --experimental-faster-testing: 94s vs 68s on 100 files (one upfront compile ~39s + body x2) -> rejected; -j6/-j8 = -j4
heartbeat: 2026-12-24T05:30:11Z wip: wip/fix-p24-ci 27e199f61
- shard0 local: 595 files 426s wall, sum(load)=638s sum(body)=1035s; top40 files = 565s body
- win 1: test/design_system/ui_lint_pending_test.dart spawns 'dart tool/ui_lint_cli.dart' 3x, each ~10s JIT from source; compile kernel once (4.2s) + dill runs 0.24s each. Also runs in Analyze job (dart test).
next: time ui_lint_pending before/after 5x; finish full1-4 analysis; look at other subprocess tests (swap_recovery_guard, lockfile_workflow, perf_probe report, plugin_bridge_adapter)
heartbeat: 2026-12-24T05:51:52Z
- win1 measured: ui_lint_pending_test flutter test body median 21.3s -> 4.3s (5x each), wall 27.6 -> 10.1; dart test 22.8 -> 5.5; mutation (--check exits 0) caught. wip/fix-p24-ci has the commit.
- win2 measured: Analyze job hook steps (3 dart run + dart test design) cold 77.5s -> 34s with .dart_tool/hooks_runner/shared cache restored (3x each). Plan: add the shards' cache step to Analyze (flutter_tests.yml, 5 lines, separate branch)
- rejected: --experimental-faster-testing (94 vs 68s/100 files), -j6/-j8 (=j4), dart instead of dart run (moves hooks to first flutter test, net 0)
next: branches + prbody/p24-ci-fix
heartbeat: 2026-12-24T05:58:52Z
- branches pushed: perf/ci-ui-lint-compile-once-p24-ci 27e199f61, perf/ci-analyze-hooks-cache-p24-ci af4fba47e (node --test .github/scripts: 354/354, pytest tool/ci 114 passed)
- fork measurement run in progress: tmp/p24-ci-1 (actions run 51521426131), delete the branch after
next: read run numbers, write prbody/p24-ci-fix, delete tmp/p24-ci-1
done: prbody/p24-ci-fix 87efa1020 2026-12-24T06:09:34Z (tmp/p24-ci-1 not deleted: proxy 403 on delete)
