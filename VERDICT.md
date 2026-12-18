READY
בדיקה עצמאית של ענף test/audit-text-book-view-ta1-14, ראש 241e88eb0 (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות text_book/view: חיזוק בדיקת הודעת הריק בסינון סוגי מפרשים והסרת כפילות בניווט קטעים
חיזוק (commentary_list_base_external_type_selection_test): מוטציה "תמיד SizedBox.shrink במקום ההודעה" (תנאי effectiveTypes.isEmpty || true, commentary_list_base.dart:2311) — הקובץ מ-dev 9/0, הקובץ מהענף 8/1. (המוטציה שבטבלה, החלפת OtzariaEmptyState ב-SizedBox, שקולה.)
הסרה (commentators_tab_nav_test:335): book זהה ל-twoChapters ([0,1,2],[0,1]), שתי הקריאות זהות ל-:194 ול-:201. 3 המוטציות שוחזרו: neighbor.first בשני הכיוונים (4 נכשלות), neighbor.last (3 נכשלות), השכן אחורה = הפרק הנוכחי (7 נכשלות).
105 קבצי השורש של test/text_book/view: בסיס 1464/0/0, ענף 1463/0/0 — שוחזר.
כיסוי: commentary_list_base.dart 1138 ו-commentators_tab_screen.dart 575 בשניהם — שוחזר. בהשוואה שלי חסרות בענף 2 שורות ב-lib/core/app_paths.dart — שונות בין הרצות מאותו סוג שה-BODY מתאר (קבצים שלא שונו); אין קשר לשתי הבדיקות ששונו.
analyze/format נקיים; רק test/ השתנה; אין תגיות issue בשורות שהוסרו; הקבצים לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
BODY.md ללא שינוי מגרסת התיקון.
