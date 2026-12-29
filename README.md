8437s measurement, v44-20261218123905, real worker, FV_RULES=1 FV_TOP=50 (harness: wip/fix-8437r-data fv_harness_test.dart).
branch = fix/find-ref-tractate-initials-after-al-8138e @ 0dd0e9fbc (286166744 + 2 commits).
b5_all = q_all.txt (wip/fix-8437r-data, 17,648); compare: cmp8437.py base.tsv b5_all.tsv q_all.txt sets.txt detail5.txt (stats5.txt).
b5_mine / b5_mid = q_mine.txt / q_mid.txt of wip/qa-8437r; dev = base8458.tsv / mid_base8458.tsv there.
d5_mine = dev 26b643ca2 re-run on this machine: identical to base8458.tsv in all 4,698 queries (timing: dev 14.0 ms median, branch 12.4 ms, sequential, same machine).
newrows.py dev old new: queries with rows not in dev; lost.py dev new: dropped rows that name the query's tractate.
