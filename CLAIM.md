claim fix-7372w
worker: 99-U7 (same worker as 7976s)
started: 2026-12-23T12:58Z
instructions: notes/linkrep.md stages C+D; site contract = prbody/7976s-fix (patches + CONTRACT §2.6.1)
wip: wip/7372w d79b63747 (C 14676d169+bdd9cb1b4 on 1cb4b407b; D 2f5ef8071+55393a38d)
done so far:
- C done + tests (contract 107 dart tests; service/dialog flutter tests green)
- D in progress: LinkTargetReportContext.missingLink, dialog mode (no choice, optional target), menu 'דווח על שגיאה' > 'קישור חסר כאן' in main reader (combined_book_screen), saved-report edit; tests in link_target_report_dialog_test + report_menu_entry_test pass
- env: apt libgtk-3-dev etc needed for flutter test
next: final suite running (/tmp/w/ft_F.log), then push fix branches + prbody/7372w-fix (BODY-C/BODY-D/VERDICT/REPORT-shots drafted); shots pushed qa-shots/7372w-real 7b62b614a

done: prbody/7372w-fix 46c589380 (branches feat/link-report-problem-field-7976s bdd9cb1b4, feat/report-missing-link-7372 55393a38d; shots qa-shots/7372w-real 7b62b614a)
