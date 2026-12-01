# #5926 [דיווח מהתוכנה] שגיאה באינדקס
filed: 2026-11-23 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

אין להתייחס לשעה בלוג זה בכונה לא מכוון,
היה אינדקס עם הודעת שגיאה

### שלבים לשחזור

=== Library Update Error (checkForUpdate) 2026-11-03T14:08:13.901370 ===
Version: 0.9.98+99803
Exception: ClientException with SocketException: Failed host lookup: 'api.github.com' (OS Error: No such host is known, errno = 11001), uri=https://api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=1

Stack:
#0      IOClient.send (package:http/src/io_client.dart:227)
<asynchronous suspension>
#1      GithubRateLimitAwareClient.send (package:otzaria/library_update/services/github_rate_limit.dart:32)
<asynchronous suspension>
#2      BaseClient._sendUnstreamed (package:http/src/base_client.dart:93)
<asynchronous suspension>
#3      Future.timeout.<anonymous closure> (dart:async/future_impl.dart:1061)
<asynchronous suspension>
#4      GithubLibraryReleaseClient.fetchReleases (package:seforim_library_updater/src/services/github_library_release_client.dart:59)
<asynchronous suspension>
#5      LibraryUpdateDiscovery.discover (package:seforim_library_updater/src/services/library_update_discovery.dart:69)
<asynchronous suspension>
#6      LibraryUpdateRepository.checkForUpdate (package:otzaria/library_update/repository/library_update_repository.dart:286)
<asynchronous suspension>
#7      LibraryUpdateBloc._onStart (package:otzaria/library_update/bloc/library_update_bloc.dart:253)
<asynchronous suspension>
#8      Bloc.on.<anonymous closure>.handleEvent (package:bloc/src/bloc.dart:226)
<asynchronous suspension>

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/f5098538-dfdb-4300-a99d-2ccee79106df)

<!-- app-report: f5098538-dfdb-4300-a99d-2ccee79106df -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:59:
### אבחון — משמעות הדיווח

נבדק מול `dev@48c441b`, לאחר קריאת הדיווח והתגובות.

**הממצא:** ה־stack שצורף הוא כשל DNS בזמן checkForUpdate של הספרייה: Failed host lookup ל־api.github.com בעת בקשת רשימת releases. הוא אינו שגיאת Tantivy/אינדוקס, אינו מוכיח שאינדקס החיפוש נפגם, ואינו שגיאת זמן/תעודת TLS. בקוד הנוכחי כשל בדיקת עדכונים כששרת העדכון אינו נגיש ממופה ל־LibraryUpdateStatus.disconnected עם הודעה מתאימה.

**דרך טיפול:** לבדוק נגישות ופתרון שם של api.github.com באותו מחשב/רשת, כולל מדיניות סינון או proxy, ולנסות שוב את בדיקת העדכונים לאחר חזרת החיבור. אין הצדקה למחוק או לבנות מחדש אינדקס על בסיס הלוג הזה. אם הופיעה גם תקלה באינדוקס, צריך את הלוג שמכיל את פעולת האינדוקס עצמה. בממשק יש להשאיר הפרדה ברורה בין מצב בדיקת העדכונים לבין מצב האינדקס.

**אימות ורגרסיה:** כשל DNS מלא; אינטרנט פעיל אך שרת העדכונים חסום; חיבור שחוזר; כשל בהחלת עדכון מקומי שנשאר שגיאה אמיתית. קיימות בדיקות למצבי disconnected ולשרת חסום; נקראו בלבד.

**ודאות ומגבלות:** גבוהה לגבי משמעות הלוג. לא אובחנה סיבת ה־DNS הספציפית במחשב המדווח, ולא נשלל כשל אינדוקס נפרד שלא צורף.

**ראיות:**
- [library_update_bloc.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library_update/bloc/library_update_bloc.dart#L328-L362)
- [library_update_bloc_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/library_update/library_update_bloc_test.dart#L1055-L1102)

<!-- otzaria-issue-audit:2026-11-28:5926 -->

