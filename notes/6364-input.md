# #6364 [דיווח מהתוכנה] איני יכול להוריד הספרים
filed: 2026-11-29 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

:HandshakeException: Handshake error in client (OS Error: שגיאה בהורדה
CERTIFICATE_VERIFY_FAILED: unable to get local issuer certificate( .. / .. / .. /flutter/third_party/boringssl/src/ssl/
handshake.cc:320))

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/9688b70e-39f2-4f72-ad5e-485ac4e8353c)

<!-- app-report: 9688b70e-39f2-4f72-ad5e-485ac4e8353c -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**dudua99** 2026-11-29T23:30:
אומת כשל TLS מסוג `CERTIFICATE_VERIFY_FAILED`, אך ב־dev כבר נטענים שלושת bundles של NetFree לפני ההורדה ואין בדוח הציבורי URL/issuer או שלב הכשל.
נא לציין ספק/סינון, האם תעודת השורש מותקנת, URL ושלב ההורדה, ולצרף את בלוק `Library Download Error`; לא נפתח תיקון CA על בסיס השערה.

