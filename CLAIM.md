claim: fix-hang-build by worker 99-U7 (started 2026-12-29T16:02Z)
instructions: FIX.md + notes/hang29.md (rules + section hang-build) + notes/in/<N>.md
wip: wip/fix-hang-build 02908fdace (test/perf_hang/*, results/HB.tsv)
done so far:
- reporter build 4630305394; reproduced: far jump into unloaded lines mounts 36040 el/901 rows (regular), 29733/901 (page shape), 30123/907 (page shape+4 commentators, partial = #8288); jump back/close unmounts 30-36k (#8302 pattern)
- dev: 4797/117, 1876/134, 1484/166; reporter + 2605770176 + 5289d278d6 only: 2010/134, 1474/134, 7694/192 => those two commits fix it
- continuous: 30 el in both. loaded page shape+4: 16.4k (rep) vs 10.9k (dev) over 2 frames, bounded
next: write prbody/hang-build-fix (NOT READY: covered by dev). Open: split view + 4 commentators, restore of 3 tabs, v44 real text, CPU-throttled timing
heartbeat: 2026-12-29T16:33:35Z
done: prbody/hang-build-fix 8e47f4c (NOT READY: covered by dev via 2605770176 + 5289d278d6, proven by element counts on 4630305394 vs dev vs 4630305394+2 commits)
2026-12-29T16:35:52Z
