claim: fix-dbbackfix0101 by worker 00-B, 2027-01-01T12:13:01Z
task: dbbackfix0101 bug — backup of seforim.db next to the library, not in temp. Branch fix/db-backup-next-to-library.
instructions: notes/jan01.md section dbbackfix0101 + prbody/dbbackup0101-fix; FIX.md
2027-01-01T12:17:17Z heartbeat
wip: wip/fix-dbbackfix0101 03a81eb55 (branch fix/db-backup-next-to-library on upstream/dev b06af8482)
done so far: test commit 52c623cd5 (2 tests fail on dev); lib fix (dbBackupDirFor(dir) = <dir>/.otzaria_db_backup, rename only, _moveFile removed, no temp scan, skip in promoteStagedImport) +25/-92
decision: leave old temp orphans (no passage code)
next: update tests that use dbBackupDirPath (empty_library_bloc_test orphan group, access_gate, package_import, raw_import), run test/empty_library, then squash wip into fix commit
2027-01-01T12:22:42Z heartbeat: branch fix/db-backup-next-to-library @ a08af13f9 pushed (test 52c623cd5, fix 930d20b8f, test updates a08af13f9); related tests branch +1569~4-5 (root-only); base run in ../base_db running; next: analyze, merge-tree, prbody
done: prbody/dbbackfix0101-fix 136927e36 (2027-01-01T12:25:19Z); branch fix/db-backup-next-to-library @ a08af13f9
