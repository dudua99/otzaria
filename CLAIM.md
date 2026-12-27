claim: fix-re8297
started: 2026-12-27T01:54:50Z
worker: 00-W3
instructions: FIX.md + notes/re8297.md
heartbeat: 2026-12-27T01:56:27Z
wip: wip/fix-re8297 39aa221b0
done so far:
- cherry-picked closed v3 (fix/find-ref-numeral-location-7955-v3 @3d07be796) onto upstream/dev 51519e9ca cleanly
- v44 db: SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001, zstd -d (in /root/v44, not durable)
next: failing tests on v3 for each of Y-PLONI's 4 points (amud order, isExactAlias, alt toc without line, no full alt toc before single toc hit), then fix
heartbeat: 2026-12-27T02:05:18Z
wip: wip/fix-re8297 89475f5bf
done so far:
- e93629f4e failing tests (6 new, all fail on v3 3d07be796); fix 89475f5bf: all 21 tests of find_ref_numeral_tail_location + toc_batch_worker pass
next: wide comparison on v44 dev vs branch with harness from wip/fix-findref-verify (fv_harness_test.dart, FV_DB/FV_Q/FV_OUT), then full related suite branch vs base, merge-tree, prbody
heartbeat: 2026-12-27T02:06:27Z
running: wide comparison, harness fv_harness_test.dart (from wip/fix-findref-verify) copied to test/find_ref/ in worktrees base(dev 51519e9ca), v3(3d07be796), branch; FV_DB=v44 FV_Q=q_all.txt (6515 queries: gen.py 1865 new + findref-verify 3929 + qa 751) FV_TOP=200; queries+gen.py will be in wip/fix-re8297-data
heartbeat: 2026-12-27T02:21:35Z (loop)
heartbeat: 2026-12-27T02:36:37Z (loop)
done: prbody/re8297-fix 4d9d7c0 (branch fix/find-ref-numeral-location-7955-v4 @ 89475f5bf, READY)
