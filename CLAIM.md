time: 2026-12-31T18:27:15Z
worker: 00-C
what: split33 refactor (split long files after split32c)
instructions: notes/dec31.md split31d + split32 + baseline.json rule, notes/round29.md split29 rules, FIX.md
wip: wip/fix-split33 (not yet)
files: lib/plugins/view/plugin_webview_host.dart (1087), lib/search_feedback/search_feedback_service.dart (889), lib/services/direct_error_report_service.dart (879) — longest lib files not in 77 open PRs, not in our refactor/perf/wip branches, not in split29-32c, no baseline.json entry
branch: refactor/split33 from upstream/dev 7c7efc06c (worktree /home/user/s33)
next: read files, plan subjects, one commit per new file
heartbeat: 2026-12-31T18:31:25Z
wip: wip/fix-split33 66674a000c
done so far: 4 move commits (search_feedback_service 889->816: consent persistence + network block files; direct_error_report_service 879->818: delivery result file; selection_fill_text 868->357 + part selection_fill_paragraph 514). skipped plugin_webview_host (one mixin), about_settings_tab (baseline entries).
next: split_check.py, reference counts, analyze whole project, related tests branch vs dev, fork CI probe, merge-tree, Xvfb start, TABLE/VERDICT
heartbeat: 2026-12-31T18:38:03Z
