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
