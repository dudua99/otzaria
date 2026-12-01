# #6045 [דיווח מהתוכנה] Leftover Files
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

I have a file .seforim-update-temp in my books folder, that has all the patches of the updates, which should be probably be automaticlaly deletes. I din't know if that has to do with the program or the offline updater.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/5bf0e69b-aaab-44cd-9bea-3c1da03fd35a)

<!-- app-report: 5bf0e69b-aaab-44cd-9bea-3c1da03fd35a -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:53:
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** הצילום השני מראה שלושה קובצי ‎patch-*.db.lock ושני קובצי מדידת אימות — אין בו קובצי patch ‎.db או ‎.zst. אלו אינם כל העדכונים שנשארו: בחבילת updater הנעולה ב-pubspec, קובץ הנעילה נשאר בכוונה אחרי שחרור הנעילה, כדי למנוע שני בעלי נעילה על קבצים שונים באותו נתיב. גם בדיקת downloader מצפה שיישארו רק קובצי lock ריקים. שני קובצי verify משמשים לחיווי התקדמות בעדכון הבא.

**דרך טיפול:** אין למחוק את כל התיקייה מתוך finally: מחיקת קובץ נעילה בזמן שעדכון אחר משתמש בו שוברת את ההדדיות. HEAD כבר מוחק patch מחולץ ב-finally ומנקה patch-ים של תוכניות קודמות. אם יש בפועל קבצים גדולים שאינם מופיעים בצילום, לאסוף שם+גודל+זמן ותוצאת העדכון ולבדוק אותם בנפרד. התיקייה המצולמת היא ‎.seforim-update-tmp, בעוד המסלול המקוון הנוכחי משתמש ב-library_update_cache; יש לברר איזו גרסת מעדכן יצרה אותה לפני כל ניקוי היסטורי.

**בדיקת רגרסיה / השלמת אימות:** לוודא שלא נשאר payload לאחר הצלחה/כשל apply ושיש חידוש תקין לאחר כשל רשת. להפעיל שני מעדכנים במקביל ולוודא שאחד בלבד זוכה בנעילה, כולל שחרור ופתיחה מחדש. למדוד נפח של הקבצים המצולמים; עצם קיום תיקייה אינו עדות לדליפת GB.

**ראיות:**

- [iD6AaaLVq3qFLKl5J2VDrRu7jpVWY7AJ](https://otzaria.org/api/app-reports/images/iD6AaaLVq3qFLKl5J2VDrRu7jpVWY7AJ)
- [patch_downloader.dart#L2199-L2225](https://github.com/Otzaria/otzaria_library_updater/blob/e873c68795b7fb99a3367f2aa040017ec50ea953/lib/src/services/patch_downloader.dart#L2199-L2225)
- [streaming_patch_downloader_test.dart#L192-L219](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/library_update/streaming_patch_downloader_test.dart#L192-L219)
- [library_update_repository.dart#L525-L531](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library_update/repository/library_update_repository.dart#L525-L531)
- [library_update_repository.dart#L671-L689](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library_update/repository/library_update_repository.dart#L671-L689)
- [library_update_repository.dart#L811-L830](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library_update/repository/library_update_repository.dart#L811-L830)

**רמת ודאות ומגבלות:** גבוהה לגבי הקבצים שבצילום והתנהגות הנעילות; זהות המעדכן שיצר את הנתיב הישן אינה מוכחת. נבדקו שתי התמונות, קוד האפליקציה והתלות ב-SHA המדויק. לא נבדק הדיסק של המדווח ולא הורצו הבדיקות הקיימות.

<!-- otzaria-issue-audit:2026-11-28:6045 -->

