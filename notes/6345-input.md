# #6345 [דיווח מהתוכנה] תוספים בגירסא ניידת
filed: 2026-11-29 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

משום מה תוספים לא עוברים ממחשב למחשב בגירסא ניידת.
[הכפתור נשאר אך התוסף לא עובד].

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/2f39793c-0c68-4522-8712-a075b10fb804)

<!-- app-report: 2f39793c-0c68-4522-8712-a075b10fb804 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**dudua99** 2026-11-29T21:53:
האבחון אימת שהכפתור נשאר אך `plugins_host.db` שומר `install_path` מוחלט שאינו משוכתב כשהגרסה הניידת עוברת שורש; הוכן תיקון מקומי עם רגרסיה לנתיבים פנימיים/חיצוניים.
חסם: Flutter 3.47.9 אינו יכול להשלים dependencies (`device_info_plus 13.3.0` חסר במטמון ו־pub.dev חסום), ולכן אין commit/PR עד שהבדיקה וה־analyze ירוצו.

