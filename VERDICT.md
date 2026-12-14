READY
QA עצמאי ל-ta5-2 לפי סעיף 4 ב-notes/testaudit.md. לא הוספתי קומיטים.
ענף: test/audit-utils-ta5-2 @ c8e0377ae (קומיט אחד מעל upstream/dev 85421b55e).
כותרת PR: בדיקות utils: חיזוק בדיקות חלשות ב-html_link_handler
3 שורות FIX-WEAK. בדקתי את האינדקסים מול עץ הבדיקה: אורח חיים=1, סימן א=2, יג=3, יד=4, סימן ב=5, יורה דעה=6. לכן 6, 3/4 ו-2 נכונים.
מוטציה: שורה 505 ב-lib/utils/text/html_link_handler.dart, ‏deepestIndex = match.index + 1.
- הבדיקות הישנות: 17/17 עוברות.
- הבדיקות החדשות: 14 עוברות ו-3 נכשלות (בדיוק שלוש הבדיקות שחוזקו).
"מי משתמש היום" נכון: resolveHeaderPath נקרא מנתיב הקישור ההיררכי (html_link_handler.dart:453).
רק test/ השתנה. הקובץ לא ב-testaudit-openprs.txt, ואף אחד מ-71 ה-PRs הפתוחים לא נוגע בו.
merge-tree מול dev נקי.
17/17 עוברות, לפני ואחרי.
analyze ו-format נקיים.
אין צורך בבדיקה חזותית.
