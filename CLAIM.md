claim: fix-7676c by worker 00-W6 at 2026-12-17T21:17:05Z
plan: FIX.md + notes/7676c.md — failed getIndexedFilePaths must not be treated as "no index"
wip: wip/fix-7676c (none yet)
instructions: FIX.md + notes/7676c.md
done so far:
- claimed
next: setup upstream/dev + Flutter, write failing test
2026-12-17T21:23:43Z progress: branch fix/indexed-paths-read-failure-7676 from upstream/dev 48208cfd8; Flutter 3.50.1 at /home/user/flutter; apt libgtk-3-dev needed for native build; running first flutter test (native build ~20+ min): flutter test test/data/data_providers/tantivy_data_provider_init_io_test.dart
next: failing test in tantivy_data_provider_init_io_test-style (real engine) for getIndexedFilePaths throwing; fix in TantivyDataProvider._initAll/_loadIndexedFilePaths
2026-12-17T21:28:43Z progress: wip: wip/fix-7676c 5c29eff9f — commit1 test (fails on dev: status 'failed' / no throw), commit2 fix (retry once 500ms, errors.txt 'Search Index Books Read Failure', close engine + throw from _initAll). Root cause 30483f715. New test test/data/data_providers/tantivy_indexed_books_read_failure_test.dart passes.
next: related suites branch vs base (worktree ../base), analyze/format/ui_lint, merge-tree vs open PRs, prbody/7676c-fix
heartbeat: 2026-12-17T21:38:46Z (loop)
2026-12-17T21:44:39Z done: prbody/7676c-fix 52fec96970a2dae9d4af9174df485c6702a9dd41 (branch fix/indexed-paths-read-failure-7676 @ 5c29eff9f)
