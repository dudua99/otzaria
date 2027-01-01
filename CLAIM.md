claimed: 2027-01-01T17:14:11Z UTC by worker 00-G
what: stack0101
instructions: WORKER.md + notes/jan01.md section stack0101
progress 2027-01-01T17:15:11Z:
wip: wip/stack0101 463f165f2 (dev b4e7207779 + 17 PRs merged in the notes order)
done so far:
- refs/pull/N/head fetched from upstream; all 17 merges are textually clean (no conflict) in the given order
next: flutter 3.50.1, pub get, flutter analyze on wip/stack0101, full suite -j 2 on stack and failing files on dev b4e7207779; a test that fails only together = finding
heartbeat: 2027-01-01T17:36:38Z (loop: full suite stack+dev running: /tmp/w/suite.sh <dir> <out>, flutter test -j 2 --reporter json)
heartbeat: 2027-01-01T17:51:40Z (loop: full suite stack+dev running: /tmp/w/suite.sh <dir> <out>, flutter test -j 2 --reporter json)
heartbeat: 2027-01-01T18:06:43Z (loop: full suite stack+dev running: /tmp/w/suite.sh <dir> <out>, flutter test -j 2 --reporter json)

progress 2027-01-01T18:50:23Z: full suite of wip/stack0101 almost done (first 1057 files -j2, rest -j4: /tmp/w/suite2.sh). So far every failure is also on dev except library_index_life_test / first_row_of_facet_test which differ run to run -> rerun those on both. next: rerun failing files on stack and dev -j1 twice, write prbody/stack0101-fix

done: prbody/stack0101-fix 907c24161 (2027-01-01T18:55:17Z)
