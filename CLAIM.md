claim: qa-re8297
time: 2026-12-27T02:38:36Z
worker: 00-D
instructions: WORKER.md + QA.md + notes/re8297.md (QA of prbody/re8297-fix, branch fix/find-ref-numeral-location-7955-v4 @ 89475f5bf)
wip: none yet
next: read notes/re8297.md + QA.md, set up flutter, check out branch
heartbeat: 2026-12-27T02:45:05Z
wip: none (QA)
done so far:
- flutter 3.50.1 at /root/sdk/flutter; worktrees /root/qa (branch 89475f5bf) /root/base (dev e0da4da24); pub get ok
- v44 DB downloaded + sha256 verified, at /root/db/seforim.db (SeforimLibrary release v44-20261218123905 parts 000+001, zstd)
next: own query set (amud order, chapter books with ':', shared exact aliases, AltToc books) through harness wip/fix-re8297-data fv_harness_test.dart on dev and branch; SQL check of every added location; tests branch vs base
