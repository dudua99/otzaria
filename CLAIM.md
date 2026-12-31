claim: fix-hang8585 by worker 00-F at 2026-12-31T07:05:04Z
instructions: FIX.md + notes/dec31.md section hang8585
plan: prove (1) backfillMissingLineRefIndexes off UI on dev (a2b635ccd5); (2) BookTitleIndex.installTitles / ReferenceBooksCache._loadInternal cost on UI isolate; fix if >50ms.
wip: wip/fix-hang8585 (not yet)
next: setup flutter, read code
heartbeat: 2026-12-31T07:13:55Z
wip: wip/fix-hang8585 06062605e3
done so far:
- part1: only caller of backfillMissingLineRefIndexes is UserBooksDatabaseHolder._initialize via openWritableInBackground(prepare:) (a2b635ccd5, not in any 0.9.98 tag). main.dart opens no user_books before runApp.
- part2: 5912ae63f4 (17.11, not in 0.9.98 tags) moved bookNameMatchForm into the yield loop of _loadInternal; installTitles gets matchTitles precomputed.
- measure test test/zz_measure/backfill_stall_measure_test.dart (works, 2k lines: maxUiGap 5ms)
next: run 1M lines under cgroup /sys/fs/cgroup/cpu/lim25 (25% CPU); then part2 measurement with v44 titles (/tmp/lib44/seforim.db) + 7000 personal
done: prbody/hang8585-fix e457ebc (NOT READY / ALREADY FIXED a2b635ccd5 #5392 + 5912ae63f4 #5297) at 2026-12-31T07:31:29Z
