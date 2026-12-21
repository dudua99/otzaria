claimed: 2026-12-21T11:07:03Z by worker 99-U1
what: fix-7877
instructions: FIX.md + notes/7877.md + notes/in/7877.md
wip: wip/fix-7877 (not yet)
next: read notes
progress 2026-12-21T11:09:44Z: v44 DB at /root/lib44/seforim.db (release v44-20261218123905, seforim-schema7.db.zst.part-000/001); dev a1ec75174 worktree, Flutter 3.50.1. Code: app never closes the index writer after an in-app run (only on engine dispose, tantivy_data_provider.dart _closeEngine); ProcessInfo.maxRss = PEAK not retained.
next: flutter test harness (test/ only, not committed) running IndexingRepository.indexAllBooks on v44 with /proc/self/status VmRSS sampling before/during/after + after writer close
