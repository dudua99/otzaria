claimed: 2026-12-31T14:23:18Z by worker 00-B
item: dead31 (refactor: unused/duplicated code)
instructions: WORKER.md + notes/dec31.md section dead31 + notes/round29.md + FIX.md
wip: wip/fix-dead31 (none yet)
next: setup flutter, scan for dead code
heartbeat: 2026-12-31T14:31:48Z
wip: wip/fix-dead31 de9c6d3db (branch refactor/dead-3112 on upstream/dev df9820af5)
done so far:
- 4 commits: remove sqlite_auto_extension (3 files), RetryableInit, migrationLinesToText, decodePatchToFile
- skipped: isPunctuationOnlyAnchor (note_anchor_utils in open PR), resetPrivateUpdateDirectoryForTesting (my_update_widget in open PR); duplicates of _isInvisible/_isAttachedMark (engine mirror / open PRs)
next: flutter analyze whole project, related tests branch vs dev, TABLE.tsv, prbody/dead31-fix
done: prbody/dead31-fix 049d6f1 (branch refactor/dead-3112 @ de9c6d3db) 2026-12-31T14:42:19Z
