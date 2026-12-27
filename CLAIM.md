claim: fix-load-library3
started: 2026-12-27T07:54:04Z by worker 00-A
instructions: QUEUE.md row "load-library3 perf" + prbody/load-library2-qa direction (c) + notes/round24.md + FIX.md
wip: wip/fix-load-library3 c2f59b6d3 (branch perf/writable-dir-cache-load-library3 = same commits)
done so far:
- test commit b548cf4be (app_paths_test group "בדיקת כתיבה של תיקיית המסדים נזכרת" + resolver test "שתי פתיחות...") fails on dev: 5 probes for 2 opens, 2 for twice-resolve
- fix c2f59b6d3: static Set _writableDatabaseDirectories in AppPaths, only success remembered; targeted tests pass (2 root-only chmod failures also on dev)
next: wait for related suites (/tmp/branch_tests.log, /tmp/base_tests.log; cmd: flutter test -j 1 on 290 files from git grep app_paths|user_books_database_holder|directory_writability|personal_notes_database|book_database_resolver in test/), then prbody/load-library3-fix. analyze/format/ui_lint clean; merge-tree vs 50 open PRs clean
heartbeat: 2026-12-27T08:03:08Z
heartbeat: 2026-12-27T08:17:40Z
done: prbody/load-library3-fix dd56bf6 (2026-12-27T08:37:02Z)
