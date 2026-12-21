claim fix-7681a
time: 2026-12-21T06:43:32Z
worker: 99-U7
what: implement option א for #7681 (remember personal-folder scan failures in user_books.db)
instructions: FIX.md + notes/7681.md + prbody/7681-fix + QUEUE line 7681a
wip: wip/fix-7681a (not yet)
next: read notes, fresh branch from upstream/dev
heartbeat 2026-12-21T06:48:11Z
wip: wip/fix-7681a e64253964
done so far:
- test a53525932 test/migration/sync/file_sync_scan_failures_test.dart: 6/6 fail on dev a1ec75174, pass after fix
- fix e64253964: table user_scan_failure (database.dart create scripts) + FileSyncService skip/record/clear/prune
next: related suites branch vs base (/tmp/w/suite.sh with list), analyze/format/ui_lint, merge-tree, prbody/7681a-fix
heartbeat 2026-12-21T07:20:47Z
wip: wip/fix-7681a 1b31210e4 (3rd commit: remember only DocumentConversionException; I/O errors retried; +1 chmod test)
done so far: base suite (150 files) 3747/5/4 (4 = chmod/readonly tests failing as root, same on branch); merge-tree clean vs dev and PRs >7300
next: branch suite rerun on final code (/tmp/w/b7681b.log); non-root run of permission tests (user tst); analyze; prbody/7681a-fix (squash fix commits on final branch)
done: prbody/7681a-fix 5cfbd6f (2026-12-21T07:41:02Z) READY, branch fix/remember-scan-failures-7681 c2cbadd57
