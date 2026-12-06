READY
6754f: הניסוח עודכן לפי Y-PLONI ב-PR #6782: "לכל הצרופות" ← "לכלל הקבצים המצורפים" (שאר המשפט לא השתנה).
ענף: fix/attachment-limit-hint-6754, דחיפה רגילה מ-2e4551388 (נבדק עם ls-remote לפני הדחיפה) ל-6ea301af204c668076ec5860ad770f5d16cb821b. בלי force, בלי rebase ובלי מיזוג של dev.
קבצים: app_report_images_section.dart, app_report_result_snack.dart (המקרה 'attachments'), settings_en.arb (המפתח העברי בלבד; האנגלית לא השתנתה), settings_catalogs.g.dart (נוצר מחדש עם המחולל והוא מעודכן), app_report_images_section_test.dart (2 הבדיקות של ה-PR עודכנו, ועדיין בודקות שהמספר 1,048,576 לא מופיע). מחרוזות אחרות עם "צרופות" לא שונו.
בדיקות: 659 עברו, 0 נכשלו, 0 דולגו בענף, וגם בראש הקודם 2e4551388 (test/app_report, test/settings/l10n, test/reports/qa_app_draft_database_test.dart, test/reports/reporting_visual_qa_test.dart).
analyze/format נקי; ui_lint זהה.
קונפליקטים: merge-tree מול upstream/dev 8f1d3850b נקי.
כותרת PR: לא משתנה (תיקון issue #6754 — הסרת משוואת הבתים מהנחיית מגבלת הצרופות).
צילום: לא הופק. בניית Linux נכשלה (CMake: לא נמצא WPEPlatform), כי הספריות מ-lunar שחסרות ל-WPE SDK (libicu72/libavif15/libdav1d6/libjpeg62) נחסמו להתקנה בסשן הזה על ידי מסווג ההרשאות. לכן ב-BODY.md יש הערה <!-- REAL SHOTS NEEDED --> עם המצב המדויק לצילום 6754-after-v2.png. הצילום הקיים 6754-after.png מציג את הנוסח הקודם, ואין לצרף אותו כצילום "אחרי".
BODY.md = טיוטת תגובה קצרה ל-PR. הרכז מחליט אם לפרסם.
