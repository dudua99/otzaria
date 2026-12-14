READY
QA עצמאי ל-7278s14. ענף fix/heading-section-scroll-keeps-mark-7278 @ 6b48dcb65 (מעל upstream/dev aa2dcb38d), בלי קומיטים חדשים מה-QA.
כותרת PR: תיקון issue #7278 — גלילה לא מבטלת את סימון הקטע של כותרת. Closes #7278.
שורש: אומת. 0fd503836 (#2892) הוסיף selectedHeadingSectionEnd; _onScroll מ-e50257dd9 (+01ac31048) בודק רק את שורת העוגן. התיקון בודק את כל הטווח, שורה אחת — אותה התנהגות. section.end כולל (headingSectionRange), והעוגן = תחילת הקטע, לכן הטווח נכון.
אין תאומים: שני ה-UpdateSelectedIndex(null) האחרים (combined_book_screen:3263, simple_text_viewer:3767) הם ביטול בלחיצה, לא בגלילה. מפרשים מתחת (ExpansionTiles) — _onScroll יוצא מוקדם, לא מושפע. בחירת Ctrl מרובה — ללא שינוי (sectionEnd=null).
ביצועים: any על visibleIndices (רשימת השורות הנראות, ~10–20) בכל אירוע גלילה — זניח.
בדיקת אימות על lib של dev: 1 עוברת, 1 נכשלת (נשלח UpdateSelectedIndex(null)); על הענף 2/2.
75 קבצי בדיקה של CombinedView: ענף +974 -0, בסיס +973 -1 (הבדיקה החדשה). (+קובץ fixture שאינו בדיקה נכשל ב-loading בשניהם.)
analyze/format נקיים בקבצים שנגעו; ui_lint 86 = בסיס. merge-tree נקי מול dev ומול 52 PRs פתוחים — אין קונפליקט חדש.
אפליקציה אמיתית (Linux/Xvfb, ספרייה v41, ברכות "דף כו:", מפוצל + רש"י): לפני — אחרי 3 גלילות selectedIndex=null; אחרי — נשאר 1241 עם 16 שורות; גלילה עד שהקטע כולו יוצא — מתבטל כמו קודם. צילומים: qa-shots/7278-real (ההבדל: פס 4x800 בצד ימין).
לא נבדק: ראשונים (הקוד משותף לכל ספר עם כותרות בתצוגה מפוצלת); Windows.
