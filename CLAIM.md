claim: qa-8138b
time: 2026-12-27T06:08:53Z
worker: 00-W4
instructions: WORKER.md + QA.md + QUEUE row 8138b qa
wip: wip/qa-8138b (not yet)
next: checkout fix/find-ref-tractate-initials-after-al-8138-on8298 @ d7c6a14dd, own query set on v44
- 06:11Z qa worktree /tmp/w/qa (branch + f9946d5d6 = revert of 14 format-only hunks, pushed to wip/qa-8138b, NOT yet to the fix branch); base worktree /tmp/w/qabase @ 620bbd115 (#8298 head).
- own queries: /tmp/w/q/gen.py (1807: 101 authors with books on >=2 tractates, initials with/without gershayim, +daf, + SA/Tur/Yerushalmi/siman extras); harness = wip/fix-8138b 8138b-data/fv_harness_test.dart FV_RULES=1 FV_TOP=5, running on both.
next: compare out-qa vs out-qabase, judge changes, related tests base/branch, push f9946d5d6 to the branch, prbody/8138b-qa
heartbeat: 2026-12-27T06:11:07Z
done: prbody/8138b-qa 293f2ca (READY, branch head f9946d5d6) 2026-12-27T06:22:44Z
