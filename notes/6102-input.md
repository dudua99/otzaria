# #6102 [דיווח מהתוכנה] חיםוש במרחק מילים
filed: 2026-11-26 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

הגדרתי שהגדרות חיפוש יהיו לכל מיילה בנפרד, הגדרת מרחק במילים משום מה ממשיכה להיות על כל המילים
וגם בחלון הנוסף של מרווח למילה הבאה (זה לא חלון מיותר?) ההגדרה שינתה את זה לכל המילים

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/4d996939-9250-4165-b0a0-a93d9aa05666)

<!-- app-report: 4d996939-9250-4165-b0a0-a93d9aa05666 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**YMP112** 2026-11-26T18:49:
@palmoni5 בדקתי: ב-`resolve_gaps` (`rust/src/hebrew_query.rs` במנוע) זוג מילים שאין לו מרווח ידני מקבל את המרווח הידני **הגבוה ביותר**, ולא את המרווח הכללי. זה בדיוק מה שהמדווח מתאר, וזה נעול בבדיקה `missing_custom_spacing_entry_gets_max_custom_value`.
האם זוג בלי ערך צריך לקבל את המרווח הכללי? אם כן, אתקן במנוע ואיישר גם את ההדגשה.

**palmoni5** 2026-11-26T18:52:
כן

