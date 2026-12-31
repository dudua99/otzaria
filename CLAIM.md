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
