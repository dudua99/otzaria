claim: 2026-12-25T07:59:07Z
worker: 00-G
instructions: FIX.md + notes/in/8211.md
plan: hide link-target report for personal books
heartbeat: 2026-12-25T08:03:22Z
branch: fix/hide-link-report-personal-books-8211 (local)
done so far:
- decided gate: ContextMenuUtils.linkTargetReportAction returns null when linkContext.sourceBook.isUserBook (all callers funnel through it; attached-source reports are explicitly tested as supported, so only user_books.db)
- test added in test/book_common/report_menu_entry_test.dart
next: run test on base (fail) + branch (pass), commit, regressions
done: prbody/8211-fix 68cb5f134 (fix branch fix/hide-link-report-personal-books-8211 @ 84c34e27b) 2026-12-25T08:23:40Z
heartbeat: 2026-12-25T08:26:11Z (loop, running related tests branch+base: /tmp/runtests.sh)
heartbeat: 2026-12-25T08:41:14Z (loop, running related tests branch+base: /tmp/runtests.sh)
done: prbody/8211-fix 68cb5f134 (fix branch fix/hide-link-report-personal-books-8211 @ 84c34e27b) — final, heartbeat loop stopped 2026-12-25T08:49:06Z
