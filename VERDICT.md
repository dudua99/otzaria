READY
6877v2: שתי הבקשות של palmoni5 (CHANGES_REQUESTED על #6915) טופלו בקומיטים נוספים על אותו ענף, בלי force push ובלי הגדרה חדשה.
ענף: feat/find-ref-death-year-order-6877 @ 2f3c376b2 (היה b1db2bb6e). נוספו: בדיקה e7dcc4fd6, תיקון d85358d20, בדיקה 2f3c376b2.
1. זיכרון: BiographiesRepository.catalogAuthorYears מפענחת ב-isolate ומחזירה רק מזהה→שנה; החבילה לא נשמרת ב-_loading; חבילה טעונה משמשת כמות שהיא. מדידה (8 עותקים): לפני ‎+160–167MB, אחרי ‎+48–49MB (heap חולף); נשמרת טבלה של 455 זוגות.
2. החיפוש הראשון: הדיאלוג קורא ל-prewarmDeathYears ב-initState לצד prewarmGlobalAltToc. לא נוסף דירוג מחדש של תוצאות מוצגות (כפי ש-palmoni5 הסתייג) — כתוב ב-BODY.
בדיקות: השתיים של הקומיט הראשון נכשלו על b1db2bb6e. test/find_ref + test/book_common + test/tools + text_reader_responsive: ענף 3591 עברו/25 דולגו/0 נכשלו; b1db2bb6e 3586/25/0.
dart analyze, dart format נקיים; ui_lint — אין הפרות חדשות. מיזוג עם upstream/dev נקי; אין קונפליקט חדש מול 38 ה-PRs הפתוחים.
כותרת ה-PR לא משתנה: "תיקון issue #6877 — באיתור, מפרשים מאותו דור לפי שנת פטירת המחבר".
BODY.md הוא הגוף המלא המעודכן (כולל סעיף "שינויים לפי הסקירה"; סעיף הצילומים נשמר — הסדר הנראה לא השתנה ולכן אין צורך בצילומים חדשים).
פעולה לבעלים: לעדכן את גוף ה-PR ולבקש מ-palmoni5 סקירה חוזרת.
