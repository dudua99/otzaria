# #5478 [דיווח מהתוכנה] כשעושים חיפוש במסמך הוא נותן את האזור בו התוצאה ולא מסמן את התוצאה
filed: 2026-11-18 by app/otzaria-bot | labels: from-app,suggestion,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

רציתי שיהיה הדגשה על המילה שנמצאה עם אפשרות להגדיר שיהיה הדגשה על כל התוצאות ומעבר בין תוצאות ע"י הקשה על אנטר

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Home" 10.0 (Build 22631) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/3f325a5e-2b2a-4214-b5a9-1a49920ab041)

<!-- app-report: 3f325a5e-2b2a-4214-b5a9-1a49920ab041 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## comments
### otzaria-bot 2026-11-18T18:30
**נשלח מייל למדווח**

נושא: לגבי הדיווחי על תוצאות חיפוש- אוצריא

> נא לצרף צילום מסך ולהסביר מה בדיוק חיפשת ועם איזה פרמטרים

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/3f325a5e-2b2a-4214-b5a9-1a49920ab041)

<!-- app-report-contact: 3f325a5e-2b2a-4214-b5a9-1a49920ab041 -->

### yom-chadash 2026-11-28T19:38
### הדגשת מילים קיימת בשני הקוראים; נמצא פער קטן ב־Enter בחיפוש PDF

ב־`dev@48c441b` מסלול חיפוש הטקסט כבר מעביר את השאילתה ואת אפשרויות ההתאמה [לבניית שורות הקורא](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/reader_line/reader_line_spec.dart#L223-L255), ו[המדגיש מחשב טווחים בתוך המילים שנמצאו](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/smart_text/text_renderer_service.dart#L160-L179). הוא אינו מיועד רק לצבוע את אזור הפסקה. [Enter בשדה חיפוש הטקסט](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/text_book_search_screen.dart#L1295-L1299) כבר מפעיל [מעבר לתוצאה הבאה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/text_book_search_screen.dart#L892-L909).

גם בקורא PDF יש מסלול הדגשה: [הקורא מתקין את callback ציור ההתאמות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_book_screen.dart#L1512-L1524), ובמסלול ההדגשה העמודי [מצוירות כל ההתאמות בעמוד, עם צבע נפרד לנבחרת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/centered_text_search_session.dart#L255-L298). במצב החיפוש הרגיל הציור מועבר למימוש של `PdfTextSearcher`. לכן אין בסיס להוסיף מנגנון הדגשה חדש לפני שיודעים באיזה מסלול ההדגשה נכשלת.

לעומת זאת, **בחיבור שדה החיפוש של PDF נמצא פער ממוקד:** [ה־caller של `SearchPaneBase`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_search_screen.dart#L1548-L1607) אינו מוסר `onSubmitted`. [הרכיב המשותף](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/navigation/search_pane_base.dart#L146-L156) מפעיל רק callback זה ב־Enter ואז מחזיר פוקוס לשדה. כך אין כאן חיבור לניווט הבא כמו בקורא הטקסט, אף ש[פעולת הניווט כבר קיימת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_search_screen.dart#L1136-L1154). קיצורי ה־PDF המוגדרים כברירת מחדל הם [F3 ו־Shift+F3](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/shortcuts/shortcut_validator.dart#L326-L334), ולא Enter.

**התוספת הקטנה האפשרית:** לחבר את Submit של שדה ה־PDF לפעולת הניווט הקיימת, תוך שמירת השאילתה והפוקוס. יש להפעיל אותה רק כשהתוצאות שייכות לשאילתה הנוכחית; Enter מיד אחרי הקלדה לא צריך לקפוץ לתוצאה ישנה בזמן החיפוש החדש. אם רוצים בחירה בין ״כל ההתאמות״ ל״ההתאמה הנוכחית״, זו העדפת ציור תחומה: היא צריכה לשנות את הטווחים המצוירים בלבד, בלי למחוק תוצאות או לשנות את סדר הניווט.

**לגבי היעדר ההדגשה עצמו:** עדיין נדרשת הדוגמה שכבר התבקשה ב[תגובה הקיימת](https://github.com/Otzaria/otzaria/issues/5478#issuecomment-6987804940) — שם הספר או קובץ ה־PDF, השאילתה המדויקת ואפשרויות החיפוש, יחד עם צילום של אזור התוצאה. בפרט יש להבחין בין ספר טקסט ל־PDF ובין חיפוש פשוט לחיפוש עם הרחבות. אין צורך לשלוח שוב דיווח כללי. הפער של Enter ב־PDF נמצא בקוד הנוכחי, אך אינו מוכיח שהמסמך שבדיווח אכן היה PDF או מסביר כשלעצמו את היעדר ההדגשה.

**רגרסיה לתוספת:** Enter עם תוצאות מעודכנות מעביר בדיוק פעם אחת, כולל שתי הופעות באותה פסקה/עמוד; בקצוות ובחיפוש ריק אין קפיצה מיותרת. לבדוק שינוי שאילתה בזמן חיפוש, PDF במסלול פשוט ובמסלול עמודי, ופוקוס שנשאר בשדה. שינוי מצב הציור צריך לשמר תוצאה נבחרת, סדר ומספר תוצאות. את בדיקת ההדגשה החסרה יש לבנות על הדוגמה המדווחת לאחר קבלתה.

**גבול ההוכחה:** זו קריאה של ה־caller ושל כל חיבורי ההדגשה/ניווט המתוארים; לא בוצעה הרצת GUI של גרסת `99800` המדווחת או של Windows, ואין הכרזה שהתקלה נפתרה. לא נמצא PR ישיר לפי #5478 ברשימה שנבדקה.

<!-- otzaria-issue-audit:2026-11-28:5478 -->


