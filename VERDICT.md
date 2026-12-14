READY
QA בלתי-תלוי ל-prbody/ta4-2-fix. ענף test/audit-support-ta4-2, ראש 7a81caa94 (ללא קומיטים חדשים).
כותרת PR: בדיקות support/indexing_progress_capture_test.dart: הסרת בדיקות שלא בודקות דבר (4)
1. הסרה NOOP אומתה: כל 4 הבדיקות מוגדרות skip: output == null; המשתנה OTZARIA_INDEXING_UI_CAPTURE_OUT לא מופיע בשום מקום אחר במאגר (git grep על upstream/dev) — כלומר מעולם לא רצו ב-CI.
2. מוטציות (3) ב-lib/indexing/indexing_work_status.dart — כולן נתפסות ע"י הבדיקות שנשארו:
   'ניסיון חוזר לחילוץ PDF' → נכשל "שלב החזרה מציג מכנה..."; 'חילוץ PDF ברקע' → נכשל "חיווי PDF מציג עמודים..."; 'השהה' → נכשל "שלב הבדיקה...".
   הערה: שינוי ה-title 'אינדוקס ספרים' של indexingWorkStatusItem לא נתפס ע"י אף בדיקה — אבל גם לפני ההסרה (הבדיקה שהוסרה דולגה תמיד), כך שאין אובדן כיסוי. פער קיים, לא חלק מהענף.
3. הבדיקות המקבילות שצוטטו קיימות ובודקות את הקוד (indexing_work_status_test.dart, work_status_overlay_test.dart); הצרכן בייצור indexingWorkStatusItem/WorkStatusOverlay ב-main_window_screen.dart.
4. שינוי ב-test/ בלבד (קובץ אחד נמחק); הקובץ אינו ב-notes/testaudit-openprs.txt; אין תגית issue בשם הקובץ; golden_fonts.dart עדיין בשימוש בקבצים אחרים.
בדיקות (Flutter 3.50.1, כמו CI): test/support — בסיס 2 עברו 12 דולגו; ענף 2 עברו 8 דולגו (תואם את הנטען).
dart analyze test/support נקי; dart format ללא שינויים. merge-tree מול upstream/dev 46dd7454f נקי.
החלטה פתוחה (מהיצרן): להסיר גם את issue2167_global_search_capture ו-semantic_history_capture? — לא נגעתי.
בדיקה ויזואלית: לא נדרשת.
