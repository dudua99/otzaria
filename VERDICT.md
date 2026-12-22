NOT READY
ALREADY FIXED: app 27a12ac3c PR #7187 (dev 13.12; "תקטו" no longer read as ת[שובה] קטו — probe on dev 90016727e passes). Library order: Otzaria/otzaria-library 21fb6365 (palmoni5 17.12, ForDB/book_order.csv sets חלק א/ב/ג = 1/2/3) — NOT yet in any release: v44 was built from ForDB 7c4b06bd / library af8a84aa (both before 21fb6365); v44 patch shows ids 8623-8625 sourceId 17 orderIndex 999. Next library build (v45) should fix #7896 and #7930.
- אין צורך ב-PR באפליקציה ולא בספרייה. אין טלאי (התיקון כבר במקור).
- התיקון באפליקציה: הבדיקה הקיימת של #7187 ("תקמח") ופרוב זמני עם "תקטו"/"קטו" עברו על dev. הבדיקה לא נשמרה.
- הספרייה: SeforimLibrary BookCategoryOrder.kt מחליף את 999 ב-book_order.csv לפי שם הספר ונתיב הקטגוריה. השמות ב-DB זהים לשמות בקובץ.
- לא אומת: נתיב הקטגוריה המלא של 1153 ("שו״ת/ראשונים/רשב״א"). אם הוא לא תואם, השורות מדולגות עם אזהרה (fordb-order-unmatched). לבדוק אחרי v45.
- תיקון לנתונים ב-notes/7896.md (עדכון 11:30): ב-v44 חלקים ב ו-ג קיימים (8624, 8625), וחלק א (8623) הוא sourceId 17 עם orderIndex 999. הוא לא sourceId 1 עם orderIndex 1.
- metadata.json בשורש otzaria-library עדיין null. זה לא משנה, כי book_order.csv גובר. הטלאי מ-#7640 מיותר.
- המלצה: לסגור את #7896 עם הפניה ל-#7187 ול-21fb6365. ‏#7930 הוא כפילות באותה סיבה. לבדוק את הסדר כשספרייה v45 תצא.
