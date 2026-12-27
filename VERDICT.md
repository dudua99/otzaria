READY
QA בלתי תלוי (T1) של test/audit-ta8d @ 596b770c0 (תוצאת היצרן prbody/ta8d-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות navigation: הסרת קריאה כפולה בבדיקת החלטת האינדוקס בעלייה
הסרה (שורה 1): הקריאה השנייה בבדיקה ב-:99 זהה לגמרי (אותם קלטים, אותה ציפייה checkIndexStatus) לבדיקה ב-:67 'עדכון אוטומטי כבוי -> בדיקת סטטוס בלבד…'. לא הוסר מקרה בדיקה.
מוטציות (2, ההסרה היחידה): `if (hasUnindexedBooks)` במקום `if (autoUpdateIndex && hasUnindexedBooks)` (startup_indexing_decision.dart:52) — 3 נכשלות כולל :67; `: refeedUserDocuments` במקום `: checkIndexStatus` בסוף הפונקציה — 3 נכשלות כולל :67. הקובץ שנשאר תופס את שתיהן.
"מי משתמש היום": decideStartupIndexing נקרא רק מ-lib/navigation/view/main_window_screen.dart:1459 — נכון.
ספירות: test/navigation — בסיס e34af2750 ‏789/0/1 = ענף 789/0/1 (הכישלון: navigation_repository_test 'מסד שאינו קריא…' בשניהם, הרצה כ-root) — זהה למדווח.
כיסוי: 30,437 = 30,437, 0 שורות אבדו.
analyze/format נקיים; רק test/ (קובץ אחד, ‎−9); אף אחד מ-62 ה-PR הפתוחים לא נוגע בקובץ ואינו ב-testaudit-openprs; אין תגי issue בשורות שהוסרו; הענף מכיל את upstream/dev e34af2750.
סעיף 8 של QA.md — לא רלוונטי: שינוי בבדיקות בלבד.
