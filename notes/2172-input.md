# #2172 דפדוף בתוצאות חיפוש בסרגל הימיני
filed: 2026-10-08 by OtzariaBot | labels: from-forum | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

דפדוף בתוצאות חיפוש בסרגל הימיני לא עובד לי (לפחות עכשיו)

---
https://otzaria.org/forum/post/42364

<!-- forum-labels: from-forum -->

## Comments
**Y-PLONI** 2026-11-03T13:04:
**אבחון:** נבדק `5fecad2`. ב[פוסט המקור](https://otzaria.org/forum/post/42364) הכותב הבהיר שהדפדוף מתבצע לאחר דקות — פרט שחסר בגוף ה־issue. במסלול ספר טקסט, [החיצים מעדכנים בחירה ומפעילים גלילה](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/text_book/view/text_book_search_screen.dart#L756-L839) בלי להריץ חיפוש נוסף. מקור ההשהיה בפועל עדיין טעון שחזור.

**דרך פעולה:** נדרשים שם הספר וסוגו (טקסט/PDF), השאילתה, מצב החיפוש, הגרסה ומערכת ההפעלה. יש לברר אם מתעכבים הסימון ברשימת התוצאות, גלילת הספר, או שניהם; לשחזר בלחיצה יחידה עם `--dev-diagnostics=log`, ולתקן את הפעולה המעכבת שתזוהה במדידה. לא אותר PR פתוח ייעודי לתקלה.

**אימות:** [קיימות בדיקות לשינוי הבחירה ולשימור קטעי התוצאות](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/test/text_book/view/text_book_search_result_selection_rebuild_test.dart#L94-L132). יש להשלים בדיקת ביצועים בתרחיש המדווח, קדימה ואחורה ובתוצאה רחוקה. לא הורצו כאן בדיקות Flutter ולא שוחזרה ההשהיה.

<!-- otzaria-issue-audit:2026-11-03:2172 -->

