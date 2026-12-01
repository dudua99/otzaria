# #6050 [דיווח מהתוכנה] למה בפאנל המפרשים יש כותרת לפני כל קטע?
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

למה בפאנל המפרשים יש כותרת לפני כל קטע? מצו"ב צילום מסך:

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 22631) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/64834f98-7ac0-43bb-8647-3648c52afe4d)

<!-- app-report: 64834f98-7ac0-43bb-8647-3648c52afe4d -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-25T22:04:
אם זה אותה כותרת בדיוק לא אמור להיות מוצג לכאורה, כמדומה שתוקן לגרסה הבאה

**palmoni5** 2026-11-26T22:53:
#4616

**yom-chadash** 2026-11-28T16:46:
### אבחון קוד — מימוש קיים ב-dev

נבדק מול `dev@48c441b`, לאחר קריאת הדיווח והתגובות.

**הממצא:** הצילום מציג אותה כותרת 'חברותא על יבמות, פרק ראשון… דף יג' לפני מקטעים רצופים. ב-dev כבר יש השוואה של displayReference לפריט הקודם שמסתירה כותרת זהה, וכן כלל להסתרת כותרת החוזרת על המקום הנקרא. זה מכסה את סוג הכפילות שמוצג בצילום; PR #5098 טיפל ב-#4616, והשרשור כבר מפנה אליו. אין צורך למחוק את כל כותרות המפרשים, משום שכותרת משתנה נחוצה כשמקבצים כמה מקורות.

**דרך טיפול:** לא להוסיף תיקון כפול. לאמת את צילום הדיווח מול build המכיל #5098; אם הכפילות נותרת, לבדוק האם displayReference שונה בתווים בלתי נראים/פירוט כתובת או שהמסלול לא מעביר previousLink. PR #6096 גם קיצר את שם הספר שכבר בכותרת הקבוצה — זה שיפור נפרד.

**אימות ורגרסיה:** רצף של שלושה מקטעים עם כתובת זהה, ואחריהם מקטע מכתובת אחרת; הכותרת הראשונה והמשתנה נשארות, החוזרות מוסתרות, והעתקה שומרת מקור נכון. קיימת commentary_item_title_visibility_test; לא הורצה כאן.

**ודאות ומגבלות:** גבוהה לכיסוי בקוד, בינונית לאימות הדוגמה עם המסד. הבדיקה סטטית עם צילום; לא סומן issue סגור ולא בוצע שחזור מלא ב-Windows. בדיקות האפליקציה חסומות כאן: נדרש Flutter ≥3.47.9, וה-SDK הזמין 3.47.7.

**ראיות:**
- [commentary_list_items.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/commentary_list_items.dart#L249-L279)
- [commentary_list_base.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/commentary_list_base.dart#L1738-L1756)
- [PR #5098](https://github.com/Otzaria/otzaria/pull/5098)
- [PR #6096](https://github.com/Otzaria/otzaria/pull/6096)

<!-- otzaria-issue-audit:2026-11-28:6050 -->

