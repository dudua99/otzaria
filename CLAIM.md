claim: perf8419b
time: 2026-12-30T23:05:35Z
worker: 99-U7
instructions: notes/pal30.md section qa3012c (perf8419b) + notes/round29.md perf29 rules + FIX.md
plan: rebase perf/new-2912-after8419 @ 1ddc81017 onto upstream/dev, measure each of 6 commits on dev, drop unneeded.
heartbeat: 2026-12-30T23:15:04Z
wip: wip/fix-perf8419b 858da19bb
done so far:
- pair1 (filters by content) already in dev via #8518 (397d7e548) -> dropped
- pair2 (mark rebuild 48->2) rebased onto dev 87075345d, test fails on dev (48), passes (2). timing (debug test, 1000 books): arrow+frame 240ms -> 41ms
- pair3 (no re-sort on arrow): original cache-in-build breaks _toggleCategory (counts rows before/after setState sync, new in #8419); rewrote as input-validated memo: handler 1.4-2.8ms -> 0.8ms, arrow+frame <15% -> dropped per perf29 rules (diff saved in result)
next: library tests branch vs base, merge-tree vs open PRs, BODY/VERDICT/TABLE
done: prbody/perf8419b-fix 0782e7b; branch perf/new-2912-after8419b @ 858da19bb (2026-12-30T23:26:34Z)
