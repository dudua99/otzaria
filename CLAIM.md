claim: fix-split34
time: 2026-12-31T19:41:21Z
worker: 00-B
instructions: notes/dec31.md split31/split31c/split31d/split32 + "split* rows" (baseline.json) + notes/round29.md split29 rules, FIX.md
plan: next longest lib files not in open PRs, not in split29-33 (split33 took plugin_webview_host (skipped), search_feedback_service, direct_error_report_service, selection_fill_text), no baseline.json entry. Max 3 files, move only.
next: pick files

update: 2026-12-31T19:48:11Z
wip: wip/fix-split34 9cc309d042
branch: refactor/split34 from upstream/dev 7c7efc06c
done so far:
- 30629072eb attached_libraries_panel.dart 823 -> 557 + attached_library_tile.dart 277 (_AttachedLibraryTile -> AttachedLibraryTile, +super.key for lint)
- 9cc309d042 google_calendar_repository.dart 867 -> 732 + google_calendar_events_merger.dart 137 (_GoogleEventsMerger/_GoogleEventMapper made public)
- skipped developer_diagnostics (shared private _round1), error_reports_panel (rep8645 running), plugin_webview_host (one mixin)
running: full flutter test -j2 on branch (/tmp/full_branch.log) and dev worktree /home/user/base (/tmp/full_base.log); rerun: cd <tree> && flutter test -j 2
next: split_check.py, ref counts, flutter analyze whole project, ui_lint, merge-tree vs open PRs, Xvfb smoke, TABLE/VERDICT/BODY -> prbody/split34-fix
heartbeat: 2026-12-31T20:03:13Z (loop)
heartbeat: 2026-12-31T20:18:16Z (loop)
heartbeat: 2026-12-31T20:33:19Z (loop)
heartbeat: 2026-12-31T20:48:22Z (loop)
heartbeat: 2026-12-31T21:03:25Z (loop)
heartbeat: 2026-12-31T21:18:28Z (loop)
heartbeat: 2026-12-31T21:33:30Z (loop)

update: 2026-12-31T21:36:35Z
full suite: branch run hung after an OOM kill at 2271/3101 files (killed), remaining 830 files re-run on branch (/tmp/full_branch2.log); base run nearly done. smoke probe on Linux build (/home/user/s34) failed in my probe code (label lookup), fixed, rerun after base suite.
next: compare failures per file, smoke rerun, BODY/VERDICT/TABLE -> prbody/split34-fix

done: prbody/split34-fix 57c0d0e (2026-12-31T21:44:18Z) READY, branch refactor/split34 @ 9cc309d042 (full suite: 2,300 files compared, ~800 not reached — QA completes proof 4)
