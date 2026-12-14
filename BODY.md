בדיקות library/view: הסרת כפילויות בחלונית המצב הריק

## מה נבדק
`test/library/view/*.dart` — 52 קבצים נסקרו; 2 קבצים עם מקרים לא-KEEP (3 מקרים, כולם כפילויות). שאר הקבצים KEEP (ללא שינוי).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 024af38fc | library_empty_state_widget_test.dart:31 — מציג את הודעת הטקסט הראשית | `LibraryEmptyStateWidget` — נבנה פעם אחת ב-library_browser.dart | `find.text(msg)` + `findsOneWidget` בלבד | library_empty_state_widget_test.dart:74 "הרכיבים מוצגים בסדר הנכון" — `getTopLeft(find.text(msg))` נכשל בלי התאמה יחידה, ובודקת גם מיקום | הסרה |
| 2 | 024af38fc | library_empty_state_widget_test.dart:38 — מציג לחצן חזור, לחצן בית, הודעת עזר ולחצן פתח חיפוש | כנ"ל | אותם ארבעה טקסטים נדרשים (התאמה יחידה) בבדיקות הלחיצה והסדר | library_empty_state_widget_test.dart:50,58,66,74 | הסרה |
| 3 | a5e49dc04 | library_empty_state_navigation_test.dart:31 — שמירת הטקסט והרמז "לחפש בתיקייה אחרת" מותנים באותו תנאי | `libraryEmptyStateAction` — library_browser.dart (2 שימושים) | לא בודקת את הרמז; רק חוזרת על טבלת האמת (navigateKeepingSearch רק ב-true,true) | library_empty_state_navigation_test.dart:6,13,20 מצהירות על ערך ה-enum המדויק בכל ארבעת התאים | הסרה |

## בדיקות
- `test/library/view` (תיקייה שלמה): בסיס 593 עברו / 0 נכשלו / 1 דולג; ענף 590 / 0 / 1 — ההפרש 3 = המקרים שהוסרו.
- כיסוי: אף שורה מכוסה בבסיס שאינה מכוסה בענף.
- analyze נקי, format נקי, ה-diff רק test/.

<!-- SUITE -->
