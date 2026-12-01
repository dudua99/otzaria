# #5999 [דיווח מהתוכנה] חלון לבן - בהמשך ל5468
filed: 2026-11-24 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

כעת זה קרה לי שוב אני מדווח תוך כדי שהחלון הלבן פתוח

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/46f6fc85-228a-4d34-8e7d-f0694f5bcac7)

<!-- app-report: 46f6fc85-228a-4d34-8e7d-f0694f5bcac7 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:53:
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** החזרה בזמן שהחלון הלבן פתוח היא ראיה חדשה לעומת #5468, שבו התופעה הייתה חד-פעמית. הצילום מאמת משטח לבן מעל החלון הראשי, אבל אינו חושף אם החלון הגיע לפריים ראשון או נכשל בציור לאחר מכן. HEAD כבר מתעד open→firstFrame→revealed או openFailed, ומצרף לדוח מצב חלונות כולל firstFrame, visible ומידות. לכן יש לנתח את הדוח שכבר נשלח בזמן האירוע. Groupy הוזכר בדיווח הקודם כהשערה בלבד.

**דרך טיפול:** לפתוח את windows.open/windows.events בדוח המצורף ולחבר לפי slot: open ללא firstFrame מצביע על bootstrap/גודל view/הרכבת העץ; firstFrame ללא revealed על מסלול reveal; revealed+firstFrame עם לבן מתמשך דורש בדיקת repaint/שטח ה-view/התערבות חלונות. לבדוק באותו Windows עם ובלי Groupy ושינוי גודל. timeout הקיים של20 שניות אמור להרוס חלון שלא השלים פתיחה; אם חלון לבן נשאר מעבר לכך, לבדוק גם אם הוא שייך לרישום הזה. אין לתקן על ידי show מוקדם לפני ציור או להכריז ש-Groupy אשם בלי הלוג.

**בדיקת רגרסיה / השלמת אימות:** חלון חדש מתוך האפליקציה ומשורת המשימות, שחזור שני חלונות לאחר כיבוי, חלון ראשי ממוקסם, מסכים ו-DPI שונים, firstFrame מתעכב/חסר, והופעת תוכן לאחר resize. fixture של timeout צריך להוכיח שהחלון נסגר ושאין מצב שמור פגום.

**ראיות:**

- [5468#issuecomment-6987822243](https://github.com/Otzaria/otzaria/issues/5468#issuecomment-6987822243)
- [BuA46yFyVmkScMUiqxLLjKNDZrZk_vdU](https://otzaria.org/api/app-reports/images/BuA46yFyVmkScMUiqxLLjKNDZrZk_vdU)
- [view_window_opener.dart#L420-L472](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/multiview/view_window_opener.dart#L420-L472)
- [view_window_registry.dart#L149-L171](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/multiview/view_window_registry.dart#L149-L171)
- [app_report_collector.dart#L332-L340](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/app_report/repository/app_report_collector.dart#L332-L340)

**רמת ודאות ומגבלות:** התסמין מאומת בצילום; סיבת הכשל לא הוכחה. נקראו הדיווח, צילום וכל הדיון ב-5468. קובצי דוח המפתחים עצמם אינם ב-GitHub ולא נקראו; אין שחזור Windows. יש להשתמש בדוח שכבר נשלח, לא לבקש אוטומטית דיווח כפול.

<!-- otzaria-issue-audit:2026-11-28:5999 -->

**palmoni5** 2026-11-29T18:30:
דיווח נוסף על אותה תופעה, ממחשב אחר: #6317 (אותה גרסה 0.9.98+99803, ‏Windows 11 Build 26100). כלומר זה לא מקרה בודד אצל משתמש אחד.

מה ידוע מהדוח של #6317:
- בזמן הדיווח היו בתהליך שני views, כך שהחלון הלבן קיים כ-view. גודלו 1920×1008 (כמעט כל המסך). כאן הוא היה 1584×892, ולכן הגודל אינו הגורם המשותף.
- הזיכרון תקין (3GB פנויים מתוך 8GB), העלייה מהירה (489ms), ואין שגיאות בזמן האירוע.
- גם בדוח הזה אין יומן חלונות. הוא נוסף ב-#5475, ולכן נוכל לדעת באיזה שלב החלון נתקע רק מדוח של גרסה חדשה יותר.

