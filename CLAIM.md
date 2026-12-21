claimed: 2026-12-21T11:07:03Z by worker 99-U1
what: fix-7877
instructions: FIX.md + notes/7877.md + notes/in/7877.md
wip: wip/fix-7877 (not yet)
next: read notes
progress 2026-12-21T11:09:44Z: v44 DB at /root/lib44/seforim.db (release v44-20261218123905, seforim-schema7.db.zst.part-000/001); dev a1ec75174 worktree, Flutter 3.50.1. Code: app never closes the index writer after an in-app run (only on engine dispose, tantivy_data_provider.dart _closeEngine); ProcessInfo.maxRss = PEAK not retained.
next: flutter test harness (test/ only, not committed) running IndexingRepository.indexAllBooks on v44 with /proc/self/status VmRSS sampling before/during/after + after writer close
running 2026-12-21T11:20:36Z: full v44 indexing probe (app path IndexingRepository.runIndexing, writer left open like the app) with VmRSS sampling: harness /root/dev/test/probe7877/index_rss_probe_test.dart (local, not committed; copy is in the prbody when done), log /root/probe_full.log. 30-book smoke: RSS 469->656MB peak, writer close/dispose do not lower RSS (glibc), close 1ms/dispose 7ms.
next: read full log; then BODY/VERDICT
done: prbody/7877-fix 03e313c55fe8f967cee238aa3bd06f0882be4504 2026-12-21T11:33:39Z (NOT READY — external + NEEDS REPORT; full v44 indexing RSS measurements)
heartbeat: 2026-12-21T11:35:41Z (loop)
heartbeat: 2026-12-21T11:50:44Z (loop)
heartbeat: 2026-12-21T12:05:47Z (loop)
heartbeat: 2026-12-21T12:20:50Z (loop)
heartbeat: 2026-12-21T12:35:53Z (loop)
heartbeat: 2026-12-21T12:50:56Z (loop)
heartbeat: 2026-12-21T13:05:59Z (loop)
heartbeat: 2026-12-21T13:21:02Z (loop)
