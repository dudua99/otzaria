# #6019 [דיווח מהתוכנה] הרחבת הכרטיסיות במצב צד
filed: 2026-11-25 by app/otzaria-bot | labels: from-app,suggestion,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

היה ממש מועיל אם כאשר הכרטיסיות מופיעות במצב צד, שיפתח בריחוף עם העכבר כמו שיש בכרום.
תודה רבה

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/e360862a-ef54-4e06-a1c6-37c05b8ec4ed)

<!-- app-report: e360862a-ef54-4e06-a1c6-37c05b8ec4ed -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**palmoni5** 2026-11-25T12:10:
יש תקדים ב #5737

**yom-chadash** 2026-11-28T16:53:
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** ההתנהגות המבוקשת כבר קיימת ב-HEAD: ReadingTabsSidePanel מאזין לריחוף עכבר, פותח את העמודה לאחר השהיה ומציג אותה מעל התוכן כשההעדפה הקבועה מכווצת. המקום השמור נשאר ברוחב המכווץ, כך שהספר אינו נדחק בכל ריחוף. לחיצה על כפתור ההרחבה משנה את ההעדפה הקבועה. זה מימוש של כרטיסיות הצד עצמן; #5737 הוא התקדים לחלונית ניווט אחרת.

**דרך טיפול:** אין צורך לממש מנגנון נוסף. לבדוק בבנייה הכוללת את הקוד הנוכחי עם כרטיסיות צד מכווצות; אם זה עדיין חסר, לתעד build/הגדרה/sוג התקן. ההרחבה מופעלת במכוון רק ל-PointerDeviceKind.mouse, ולכן מגע/trackpad הם מקרה נפרד ולא הוכחה שהענף חסר.

**בדיקת רגרסיה / השלמת אימות:** קיימת חבילת reading_tabs_side_panel_hover_test: ריחוף בלי הזזת תוכן ב-RTL/LTR, לחיצות בכותרת וב-X, חזרה לפני סגירה, גרירה לפיצול/סידור ותפריט הקשר. להריץ אותה לצד אימות Windows של אותו build. אין לסגור רק על סמך הדיווח הישן בלי לוודא שהמשתמש קיבל את הבנייה.

**ראיות:**

- [reading_tabs_side_panel.dart#L72-L81](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/navigation/view/reading_tabs_side_panel.dart#L72-L81)
- [reading_tabs_side_panel.dart#L125-L136](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/navigation/view/reading_tabs_side_panel.dart#L125-L136)
- [reading_tabs_side_panel.dart#L165-L180](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/navigation/view/reading_tabs_side_panel.dart#L165-L180)
- [reading_tabs_side_panel_hover_test.dart#L132-L176](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/navigation/reading_tabs_side_panel_hover_test.dart#L132-L176)
- [5737](https://github.com/Otzaria/otzaria/pull/5737)

**רמת ודאות ומגבלות:** גבוהה לגבי המימוש הנוכחי; התאמתו לגרסה שהותקנה אצל המדווח לא נבדקה. נקראו הגוף, התגובה והתקדים. הבדיקות הקיימות נבדקו סטטית ולא הורצו כאן.

<!-- otzaria-issue-audit:2026-11-28:6019 -->

