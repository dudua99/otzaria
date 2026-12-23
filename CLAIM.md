claim fix-7372w
worker: 99-U7 (same worker as 7976s)
started: 2026-12-23T12:58Z
instructions: notes/linkrep.md stages C+D; site contract = prbody/7976s-fix (patches + CONTRACT §2.6.1)
wip: wip/7372w (app). C = feat/link-report-problem-field-7976s 3e90198ed (tests) + 87fd20538 (code) on origin/feat/link-report-no-target-7976 1cb4b407b
done so far:
- C done + tests (contract 107 dart tests; service/dialog flutter tests green)
- D in progress: LinkTargetReportContext.missingLink, dialog mode (no choice, optional target), menu 'דווח על שגיאה' > 'קישור חסר כאן' in main reader (combined_book_screen), saved-report edit; tests in link_target_report_dialog_test + report_menu_entry_test pass
- env: apt libgtk-3-dev etc needed for flutter test
next: (running) linux debug build in /tmp/w/lshots for shots (harness integration_test/shots_7372_test.dart, from 7976c harness); tests base/C/D running; then BODY/VERDICT
