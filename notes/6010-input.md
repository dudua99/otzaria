# #6010 [דיווח מהתוכנה] Still cant downlaod library
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

I am getting the same error when trying to install the library

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/8da5a691-fbc7-4315-ac24-ebbde8a5c5a7)

<!-- app-report: 8da5a691-fbc7-4315-ac24-ebbde8a5c5a7 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:54:
### בדיקה טכנית

**סיווג: חסרים פרטים להכרעת סיבת הבאג.** נבדק מול `dev` ב-`48c441b8c442`.

הדיווח אומר ׳אותה שגיאה׳ אך אינו כולל את ההודעה, מספר דיווח קודם או שלב הכשל. נבדק המסלול הנוכחי: דיאלוג ההתקנה שולח DownloadLibraryRequested, ואילו הורדה מחדש לספרייה קיימת משתמשת במסלול נפרד עם גיבוי ושחזור. EmptyLibraryBloc מתעד חריגה ו-stack ב-errors.txt ומציג הודעת כשל. לפיכך אין די נתונים להכריע בין הורדה/רשת, מקום בדיסק, חילוץ, הרשאות או החלפת מסד; בחירת אחד מהם תהיה ניחוש.

**ראיות בקוד ובשרשור**

- [בחירת מסלול התקנה או הורדה מחדש](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/dialogs/library_setup_dialog.dart#L498-L510)
- [טיפול בהתקנה ובשגיאות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/empty_library/bloc/empty_library_bloc.dart#L1370-L1425)
- [רישום שגיאה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/empty_library/bloc/empty_library_bloc.dart#L131-L143)
- [גיבוי והתאוששות בהורדה מחדש](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/empty_library/bloc/empty_library_bloc.dart#L675-L715)

**דרך טיפול**

להשלים הודעת שגיאה מלאה והבלוק האחרון של Library Download Error או Library Redownload Error מהדוח, נתיב היעד, האם זו התקנה ראשונה, ובאיזה שלב/אחוז נעצר. לאחר מכן לתקן את השלב שנכשל: retry/resume כשמדובר בניתוק, בדיקת המקום ביעד וב-cache כשמדובר בקיבולת, או rollback/הודעה ממוקדת במקרה של חילוץ/גישה. אין בסיס להורות כרגע למחוק ספרייה או להתקין מחדש.

**בדיקות רגרסיה נדרשות**

לפי החריגה שתתקבל: ניתוק והמשך, הורדה חלקית מגרסה אחרת, חוסר מקום ב-cache וביעד, קובץ נעול, ארכיון פגום, ביטול פעולה; ספרייה קיימת נשמרת או משוחזרת ולא נותר מצב ׳הותקן׳ על נתונים חלקיים.

**ודאות ומגבלות:** נמוכה לגבי שורש התקלה; גבוהה לגבי נקודות האבחון ומסלולי הטיפול. בדיקה סטטית בלבד; בדיקות האפליקציה לא הורצו בשל פער בין SDK 3.47.7 המקומי לדרישת 3.47.9. לא הייתה גישה לתכולת דוח המנהלים המקושר; גוף ה-issue חסר את פרטי השגיאה.

<!-- otzaria-issue-audit:2026-11-28:6010 -->

