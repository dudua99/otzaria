READY
בקרה בלתי תלויה של ענף test/audit-search-dups-ta6-7 — ראש fb2ef40a8 (ללא קומיטים נוספים; לא נדרש תיקון).
כותרת PR: בדיקות חיפוש: הסרת בדיקות כפולות (9)
כל 9 ההסרות נקראו מול הבדיקות המקבילות — אותו מסלול קוד, ציפייה שווה או חזקה יותר.
מוטציות שהורצו מחדש (10), בכל אחת הבדיקות הנשארות נכשלות:
- akuo: return query → 4 נכשלות; UpdateFilterQuery אסינכרוני (5ms) → הבדיקה שנשארה נכשלת
- דגש לא מוסר ב-removeVolwels → 3 נכשלות; topicsToPath עם '|' → 4 ב-book_facet_database_test
- NavTreeTile.book / NavTreeTile.category זורקים כשיש ספירה → בדיקות book_filter / external_bucket נכשלות
- הסרת textDirection מה-TextPainter → 2 נכשלות; כפתור עצירה תמיד → הבדיקה שנשארה נכשלת
- freshness: התראה גם על ספר טרי בלי bloc (המסלול של הבדיקה שהוסרה) → 3 נכשלות
הערה: מוטציה ב-_isNikudMark לא נתפסה — אבל היא לא במסלול של removeVolwels (הפונקציה שבה השתמשה הבדיקה שהוסרה), כך שזה לא משנה את המסקנה.
book_facet: השם ("categoryPath בפורמט /a/b") לא תאם את הקלט (topics בלבד); נרמול categoryPath נבדק בבדיקות הסמוכות באותה קבוצה, והקלט זהה ל-book_facet_database_test:230 — ההסרה מקובלת.
"מי משתמש היום": נבדק ב-git grep (layout_fix_suggestion_banner, full_text_facet_filtering:88, indexing_repository/pdf_search_screen) — נכון.
test/search כולה: בסיס 1615/0/4 → ענף 1606/0/4 (ההפרש = 9 ההסרות).
כיסוי: בלי אובדן בקבצי הקוד שהבדיקות שהוסרו נגעו בהם; ההפרשים שנמדדו בקבצי הדפסה ותצוגה מקדימה הם רעש תזמון (אותו קוד, הרצה נפרדת: 582 מול 589). הפסקה ב-BODY תוקנה בהתאם (המפיק תיאר הפרש אחר).
analyze/format נקיים (7 קבצים); רק test/search; אין חפיפה עם קבצים של PR-ים פתוחים; אין תגיות issue בשורות שהוסרו; merge-tree מול dev נקי.
בדיקה חזותית: לא נדרשת.
