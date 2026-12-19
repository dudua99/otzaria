claim: qa-7496i by worker 00-C (started 2026-12-19T17:30Z)
task: independent QA per QA.md of prbody/7496i-fix (feat/category-progress-7496 @ e4bf5d3d6)
instructions: QA.md + queue line 7496i + notes/7496p.md
wip: none (no commits yet)
heartbeat: 2026-12-19T17:34:59Z
done so far:
- analyze/format clean on 3 touched files; ui_lint 0 new; merge-tree vs upstream/dev 82a2d5085 clean
- finding: CategoryProgressSection collapsed icon = FluentIcons.chevron_left_24_regular (matchTextDirection:true) → renders pointing RIGHT in RTL; sibling add_books_to_tracking_dialog.dart:306 uses chevron_right (→ left in RTL)
- needs libgtk-3-dev for flutter test native assets (apt-get install libgtk-3-dev)
next: related tests (grep -rl shamor_zachor test, 53 files) branch vs base 13c2e9f95 running via /tmp/runtests.sh; then decide chevron fix
done: prbody/7496i-qa fb4a78cb3 (2026-12-19T17:52:35Z) — READY, no new commits; branch head e4bf5d3d6
