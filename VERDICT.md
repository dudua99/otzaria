READY
<!-- REAL SHOTS NEEDED: see the end of BODY.md -->
ענף: fix/report-target-in-menu-previews-8494 @ 033eae2f7032589475c8a064f026cda46f7113ca (3 commits מעל upstream/dev bcaafd11b: בדיקה, פורמט, תיקון)
כותרת ה-PR: תיקון issue #8494 — דיווח על יעד הקישור בהצצות התפריט הימני
סיבה: 76f1dab9d (#7631) חיבר את הכפתור רק לחלונית הצפה. ההצצות של התפריט (buildLinkContextMenuEntry, CommentatorLinksPreview) לא קיבלו את הפעולה. זו לא רגרסיה.
תיקון: הקורא מעביר פעולת דיווח (reportActionForLink) ל"קישורים", "מפרשים", "מעבר למקור", "מפרשים נוספים על …" ולתפריט של קטע מפרש. המקור נכון בכל מקום: הספר הפתוח, או קטע המקור או ספר המפרש. בספר אישי: אין כפתור.
בדיקות: test/text_book/view/context_menu_preview_report_test.dart (7, חדש) ועוד 2 ב-commentator_links_preview_test. ב-dev: לא מתקמפל, ובבדיקה זמנית onReportTarget == null בשתי התצוגות.
בדיקות קשורות (168 קבצים, -j 1): בענף 1954/0/0. ב-dev 1945 עברו ו-1 נכשל (רק הקובץ החדש החסר).
flutter analyze מלא: נקי. ui_lint: 0 חדשות. dart format: נקי (commit פורמט נפרד ל-target_line_links_service.dart).
קונפליקטים: אין חדשים מול 71 PRs פתוחים. בכוונה לא נגעתי ב-PDF (#3036 מזיח את הבלוק), וסידרתי את השינוי ב-commentator_links_preview כך שלא ייגע בשורות של #8114 שלנו.
להחלטה: חיבור תת-התפריט "קישורים" של PDF (כ-25 שורות) אחרי #3036 או לפניו. הפירוט ב-BODY.
צילומים: חסרים צילומים מהאפליקציה האמיתית (מצבים מדויקים בהערה בסוף BODY.md). זה אותו כפתור של #7631, עכשיו גם בהצצות של התפריט.
