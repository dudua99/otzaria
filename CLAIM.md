claim: fix-split35
worker: 00-C
time: 2026-12-31T21:28:52Z
instructions: notes/dec31.md split31/31c/31d/32 + "split* rows" (baseline.json) + notes/round29.md split29 rules, FIX.md
plan: next longest lib files after split34 (00-B: attached_libraries_panel, google_calendar_repository; skipped developer_diagnostics, error_reports_panel, plugin_webview_host) and split33; not in open PRs, no baseline.json entry. Max 3 files, move only.
next: pick files
update: 2026-12-31T21:35:47Z
wip: wip/fix-split35 50889c9ab7
branch: refactor/split35 from upstream/dev 7758b738e (worktree /home/user/s35)
done so far:
- 25a8b4725d plugin_database_service.dart 1086 -> 848 + plugin_database_query_worker.dart 247 (isolate worker; 3 private names made public)
- 50889c9ab7 alt_toc_flat_entry.dart 875 -> 377 + global_alt_toc_selection.dart 512 (old file re-exports moved names; find_ref_db_isolate.dart is in an open PR)
- skipped calendar_location.dart (960, one data table), plugin_webview_host (one mixin)
next: split_check.py, refcounts, flutter analyze whole project, ui_lint, full suite branch vs dev, merge-tree, Xvfb smoke, TABLE/VERDICT/BODY
running: full suite branch (/home/user/s35) and dev (/home/user/base): /root/m/run.sh <tree> = tool/flutter_test_in_ram.sh -j 2 -r failures-only > /root/m/full-<tree>.txt (re-run if interrupted)
update: 2026-12-31T21:46:29Z
done: split_check (MISSING 11 = only the 3 renames, each with its ADDED line; names 40->40); refcounts equal (11 public names + 3 renames); flutter analyze whole project clean; format clean; ui_lint 0 new; merge-tree 0 new conflicts with 76 open PRs; baseline.json untouched
running: full suites (/root/m/full-{s35,base}.txt), flutter build linux --debug (/root/m/build.sh) for Xvfb start
next: compare suites, Xvfb start of the bundle, BODY/VERDICT/TABLE -> prbody/split35-fix
heartbeat: 2026-12-31T21:51:03Z (loop)
update: 2026-12-31T21:55:41Z
done: flutter build linux --debug OK; bundle started under Xvfb 60s (he_IL), no FLUTTER ERROR, only 'no library' messages (no library in this container)
running: full suites still (/root/m/full-*.txt); BODY/TABLE drafts in /tmp/r35
next: compare failures branch vs dev (rerun differing files alone), push prbody/split35-fix
update: 2026-12-31T22:03:56Z
branch pushed: refactor/split35 @ 50889c9ab7
running: fork CI run 53045505860 (Flutter Tests, workflow_dispatch on refactor/split35); local full suites too
heartbeat: 2026-12-31T22:06:05Z (loop)
heartbeat: 2026-12-31T22:21:08Z (loop)
done: prbody/split35-fix 4b525a5e4a (READY, refactor/split35 @ 50889c9ab7, CI 53045505860 green)
