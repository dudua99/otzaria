claim: speed88 by worker 00-D at 2027-01-01T19:38:17Z
instructions: WORKER.md + FIX.md + notes/jan01.md sections speed88, speed43-45 rules, 11:10Z, 18:25Z (older TABLE.tsv: personal books, refresh)
done so far: -
next: read older TABLE.tsv about personal books / refresh (speed46 etc), then build a 5,000 files / 300 folders personal folder and count work at start, refresh, library tree
2027-01-01T19:45:56Z progress: branch perf/personalbooks-0101 on dev 0f5df3b1c (local only yet). Flutter 3.50.4 at ~/flutter + apt libgtk-3-dev.
- measure test test/migration/sync/zz_speed88_measure_test.dart (5000 txt in 300 folders, addToDatabase=false): first sync 9.9 s, unchanged rescan 770-870 ms.
- candidate: rescan walks the folder twice (_findNewFiles + UserSidecarSync.applyForFolder dir.list recursive)
next: time each phase of the rescan
