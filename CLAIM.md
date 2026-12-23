claim fix-7372w
worker: 99-U7 (same worker as 7976s)
started: 2026-12-23T12:58Z
instructions: notes/linkrep.md stages C+D; site contract = prbody/7976s-fix (patches + CONTRACT §2.6.1)
wip: wip/7372w 3a565223e (C 3e90198ed+87fd20538 on 1cb4b407b; D ee5b12d72+010e6f36f)
done so far:
- C done + tests (contract 107 dart tests; service/dialog flutter tests green)
- D in progress: LinkTargetReportContext.missingLink, dialog mode (no choice, optional target), menu 'דווח על שגיאה' > 'קישור חסר כאן' in main reader (combined_book_screen), saved-report edit; tests in link_target_report_dialog_test + report_menu_entry_test pass
- env: apt libgtk-3-dev etc needed for flutter test
next: shots done (before 87fd20538, after 010e6f36f, harness /tmp/w/env/shots_7372_test.dart = from prbody/7976c-shots REPORT); final test run D; push qa-shots/7372w-real + prbody/7372w-fix
