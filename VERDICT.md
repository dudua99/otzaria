READY
בדיקה עצמאית של ענף test/audit-text-book-page-shape-ta1-12, ראש 8caefa6d0 (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות text_book/view/page_shape: הסרת שתי בדיקות כפולות
שתי ההסרות נקראו מול המקבילות:
- resolveAutoSelection עם בחירה שמורה לא-ריקה — :246 עוברת באותו תנאי עם קלט חזק יותר (קביעת קטגוריה שמורה).
- Shift+חץ — שתי הציפיות זהות אות באות ל-:1899 (KeyDown בלי Shift → true) ול-:1952 (Shift+חץ → false).
הוכחת הסרה, 3 מוטציות — בכל אחת נכשלות בדיקות שנשארו: savedSelection != null && isEmpty (נכשלת :246); if (false && isShiftPressed …) (נכשלת 'Shift+Space'); רק KeyRepeatEvent מטופל (5 נכשלות).
מי משתמש: resolveAutoSelection — pdf_book_screen:3856, pdf_commentators_tab_screen:679; shouldHandlePageShapeNavigationKeyEvent — simple_text_viewer:2051 — נכון.
test/text_book/view/page_shape: בסיס 387/0/0, ענף 385/0/0 — שוחזר. כיסוי: 1773 קבצים, 0 שורות lib אבדו; 38/102, 1557/1956, 34/34 — שוחזר.
analyze/format נקיים; רק test/ השתנה (30-); אין תגיות issue בשורות שהוסרו; הקבצים לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
BODY.md ללא שינוי מגרסת התיקון.
