# #6272 [דיווח מהתוכנה] בגלילה על ידי שתי אצבעות בעכבר פתאום מריץ את הגלילה ללא התרעה
filed: 2026-11-29 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

שיגלול לפי תזוזת האצבעות בלוח המגע של העכבר במחשבים ניידים ולא יריץ מהר יותר בפתאומיות

### שלבים לשחזור

זה קורה באופן קבוע בגלילת ספרים

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/d72d9128-d988-4fe8-a479-64e30ee22b02)

<!-- app-report: d72d9128-d988-4fe8-a479-64e30ee22b02 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-29T12:04:
צריך אולי איזה ריפקטור קטן בעניין של הגלילה. בגלגל, בעכבר, ובמגע. התרבו על זה הדיווחים לאחרונה.
@dudua99

**dudua99** 2026-11-29T17:00:
יש חפיפה חזקה ל־[#6241](https://github.com/Otzaria/otzaria/issues/6241), אך אובדן תחילת המחווה שמצאנו מסביר קפיצה/היסוס ולא הוכח כמכפיל מהירות.
נדרש trace פיזי ב־Windows של `PointerPanZoom` מול `PointerScroll` (כולל `panDelta`, offset ו־SmoothWheel remaining); עד אז לא נכון להקצות תיקון או לסמן כפילות.

