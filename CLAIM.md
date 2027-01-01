claim: fix-cnt0101
time: 2027-01-01T19:18:46Z
worker: 00-F
what: cnt0101 (index build counts lost, errors.txt Processed: 0/0)
instructions: FIX.md + notes/jan01.md section cnt0101 + prbody/firstup0101-fix
heartbeat: 2027-01-01T19:22:11Z
wip: wip/fix-cnt0101 c7bb2ddef
done so far:
- test test/indexing/repository/library_build_counts_test.dart fails on dev (Processed: 0/0), passes with fix
- fix in indexing_repository.dart: onBuilt(total) from _buildLibraryIndex, added in runIndexing; total assignment moved out of null-aware call
next: related tests test/indexing on branch vs dev, merge-tree, prbody
done: prbody/cnt0101-fix b8c288d2d284b79f48537ef8e5246b3d46b12a70 (READY, fix/index-build-counts-0101 @ 8dd0216e8) 2027-01-01T19:31:58Z
