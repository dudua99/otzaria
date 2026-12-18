Prepared on the PC (no cloud fixer). Follow-up of #7539 + #7724 (both merged) for issue #7384 (closed, milestone 0.9.99).
Check besides QA.md:
- regression vs #7539: in the page-shape commentary column the link target is still reportable (same action _linkTargetReportAction), and the book-error report still opens with the captured text;
- non-official books: no "על טעות בספר" (onReportBookError null) — what does buildReportMenuEntry show then (only link target? nothing when both null?) — must match the regular commentary menu;
- main text column and notes column unchanged;
- REAL before/after shots (dev vs branch) of the right-click menu in a page-shape commentary column, submenu open; pin image links to a commit SHA;
- final BODY.md: keep it short, Hebrew, Refs #7384.
