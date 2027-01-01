claim qa-dbbackfix0101
time: 2027-01-01T12:27:30Z
who: worker 00-C
what: independent QA per QA.md of prbody/dbbackfix0101-fix (branch fix/db-backup-next-to-library @ a08af13f9)
instructions: QA.md + notes/jan01.md section dbbackfix0101
wip: wip/qa-dbbackfix0101 (not yet)
next: read QA.md, verdict, branch
heartbeat: 2027-01-01T12:36:39Z
done so far:
- code review of a08af13f9 vs dev b06af8482: no problem found yet (locks, promote skip, startup recovery dir = getDatabaseDirectoryPath consistent with backupPath)
- repro: 2 new tests fail on dev lib (copied test file), pass expected on branch
next: flutter test -j 1 test/empty_library test/library_update test/core/orphaned_backup_startup_test.dart on branch (/home/user/otzaria) and base (../base); needs libgtk-3-dev for native assets
