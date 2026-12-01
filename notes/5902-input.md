# #5902 [דיווח מהתוכנה] תצוגת מפרשים
filed: 2026-11-23 by app/otzaria-bot | labels: from-app,performance,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

המפרשים התחתונים בחלון נוטים לא לזוז עם הספר ממש כמו העליונים רק לפ פרקים

| פרט | ערך |
|---|---|
| סוג | ביצועים |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/45419b84-e3c4-4a44-91f8-0546aec0918a)

<!-- app-report: 45419b84-e3c4-4a44-91f8-0546aec0918a -->
<!-- app-labels: from-app, performance, platform:windows -->

## Comments
**palmoni5** 2026-11-23T17:37:
לא נשמע לי שיש הבדל, לברר מול המדווח באיזה ספרים הוא נתקל בזה

**yom-chadash** 2026-11-28T16:57:
### בדיקה מעודכנת — מסלול הסנכרון נבדק; חסרים הספרים והמעבר המדויק

נבדקו מחדש הדיווח, כל התגובות ומסלול הטורים ב־`dev@48c441b`. הטורים הצדדיים והתחתונים נבנים דרך [אותו `_commentaryPane`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L1275-L1303), ומקבלים את אותו `mainLines`. [ההבדל המפורש של `isBottom`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L3020-L3035) בוחר את הגופן; אין בו תדירות סנכרון נפרדת.

לכל טור יש [מאזין לתנועת הטקסט הראשי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L2008-L2023) ואינדקס קישורים משלו. [בחירת היעד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/utils/commentary_sync_helper.dart#L75-L115) נעשית לפי שורת המקור הקרובה הקודמת; [תנאי התנועה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/utils/commentary_sync_helper.dart#L54-L71) שומר על גלילה ידנית כשהיעד והשורה הנבחרת לא השתנו. זהו החוזה שנבדק בקוד, לא שחזור של ההאטה המדווחת.

**המידע המינימלי החסר:** שם הספר הראשי, שמות המפרשים העליונים והתחתונים, ושתי שורות או מראי מקום שבמעבר ביניהן העליון זז והתחתון אינו זז. גם [התגובה הקודמת](https://github.com/Otzaria/otzaria/issues/5902#issuecomment-7108926301) ביקשה לזהות את הספרים. בשרשור המעודכן עדיין אין את הנתון הזה.

מסד v41 והייצוא המדויק זמינים לבדיקה; בהיעדר שם ספר ומעבר מסוים אי אפשר לבחור מתוכם את רשומות הקישור הנוגעות לדיווח. לאחר קבלת הדוגמה יש להזין את הקשרים האמיתיים למנגנון בחירת היעד ולבדוק את אותו מפרש בטור עליון ותחתון, תוך שמירת הגלילה הידנית. כך אפשר להגדיר תיקון ורגרסיה למקרה עצמו.

**מגבלה:** לא בוצע שחזור של התקלה ולא הוכח שהיא נובעת מרזולוציית הקישורים. אין בסיס בשלב זה לשינוי תדירות, לביטול מנגנון שמירת הגלילה או להכרזה שהדיווח אינו באג.

<!-- otzaria-issue-audit:2026-11-28:5902 -->

