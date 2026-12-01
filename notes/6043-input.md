# #6043 [דיווח מהתוכנה] הגדרות רוחב לצורת הדף
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

I have the width setting set to a width lower than full width, butwhen I open a ספר in צורת הדף it is very annoying because it looks very weird and I want it to be set to full width. so that there is room for everything.
I think it would be worth it to keep deffirent widths for regular view and צורת הדף

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/fd3e7c5e-5e31-49db-ace1-552dc5149ee3)

<!-- app-report: fd3e7c5e-5e31-49db-ace1-552dc5149ee3 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:51:
### בדיקה טכנית

**סיווג: תוספת קטנה.** נבדק מול `dev` ב-`48c441b8c442`.

הבקשה הממוקדת — רוחב רגיל מצומצם וצורת הדף ברוחב מלא — כבר נתמכת בקוד הנוכחי. בהגדרות צורת הדף קיים מתג ׳החל את רוחב הטקסט׳, וברירת המחדל שלו כבויה. כאשר הוא כבוי _buildPage אינו מחיל textMaxWidth על הדף. לכן יש לבדוק אם המתג הופעל או אם הבנייה המדווחת קדמה למימוש. אין כאן עדיין הגדרה מספרית עצמאית לרוחב צורת הדף; זו הרחבה אפשרית מעבר לפתרון ברוחב מלא.

**ראיות בקוד ובשרשור**

- [המתג בהגדרות צורת הדף](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_settings_panel.dart#L571-L577)
- [ברירת המחדל הנפרדת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/utils/page_shape_settings_manager.dart#L125-L135)
- [החלת הרוחב מותנית במתג](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L1416-L1426)
- [בדיקות הרוחב](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/text_book/view/page_shape/page_shape_text_width_test.dart#L100-L138)

**דרך טיפול**

ראשית לאמת שהמתג ׳החל את רוחב הטקסט׳ כבוי בבנייה עדכנית. אם הדף עדיין צר, לבדוק את הרוחב הזמין לאחר חלוניות הצד ואת עדכון ההגדרה, ולהוסיף שחזור מדויק. אם רוצים שני רוחבים מספריים שונים, להוסיף pageShapeMaxWidth נפרד עם ערך ׳מלא׳ כמחדל, בלי לשנות textMaxWidth של הקריאה הרגילה ועם מעבר ברור מהמתג הישן.

**בדיקות רגרסיה נדרשות**

רוחב רגיל מצומצם, כניסה לצורת הדף עם המתג כבוי/דולק, שינוי בזמן שהדף פתוח, חזרה לקריאה רגילה, שמירה לאחר אתחול, וחלון קטן עם טורי מפרשים.

**ודאות ומגבלות:** גבוהה שהפתרון הבסיסי קיים בקוד; אין אימות UI של דיווח המשתמש. בדיקה סטטית ב-HEAD; בדיקות האפליקציה לא הורצו משום שה-SDK המקומי 3.47.7 ו-HEAD דורש 3.47.9. לא מסומן כנפתר על סמך קיום הקוד בלבד.

<!-- otzaria-issue-audit:2026-11-28:6043 -->

