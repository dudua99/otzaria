# #6339 [דיווח מהתוכנה] חיפוש לא עובד
filed: 2026-11-29 by app/otzaria-bot | labels: from-app,performance,platform:windows | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בחיפוש שני עם @ נתקע ולא עובד גם בלי הגבלה
(חיפוש ראשון עבד מצוין

| פרט | ערך |
|---|---|
| סוג | ביצועים |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/20d5a851-6a39-4d66-8329-d1e0b0262c83)

<!-- app-report: 20d5a851-6a39-4d66-8329-d1e0b0262c83 -->
<!-- app-labels: from-app, performance, platform:windows -->

## Comments
**dudua99** 2026-11-30T11:35:
לפי הדוח, הדיווח נשלח מגרסה 0.9.98.3 (מ-2.11), ובחיפוש נרשם `TimeoutException` אחרי דקה. תקיעה כזו של חיפוש נוסף תוקנה ב-#4390 ("תקיעת חיפוש מקביל", מוזג ב-7.11, וראו גם #5116), כלומר אחרי הגרסה הזו. התיקון יגיע בגרסה הבאה.

אם זה יקרה גם אחרי העדכון, נשמח לדיווח חדש מהתוכנה.

