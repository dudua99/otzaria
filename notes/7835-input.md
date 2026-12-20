# #7835 [דיווח מהתוכנה] תוסף לא נכלל בגיבוי

- Labels: bug, from-app, platform:windows, area:plugins, area:settings
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-20T00:13:01Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

מאז התקנתי התוסף אנצ' תורני אני מקבל התראה שהתוסף גדול מדי ולא נכלל בגיבוי, אני לא יודע אם זה מצד התוסף או מצד התוכנה, דיווחתי גם לבעל התוסף, אם זה שייך לו אז תסגור.

### שלבים לשחזור

[@-mention of a GitHub user]

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

## Automated triage block in the issue body (verbatim)

**מה תואר:** מאז התקנת התוסף "אנצ׳ תורנית" (`local.hamichlol.torani`, גרסה 0.3.12, מותקן בחבילה ב-15.12) מוצגת התראה שהתוסף גדול מדי ולא נכלל בגיבוי. המדווח לא יודע אם האשם התוסף או האפליקציה.

**מה נמצא:**
- ההתראה והדילוג באים מהאפליקציה, לא מהתוסף. ב-`lib/settings/services/backup_service.dart`, הפונקציה `_backupPlugins`, יש תקרה מצטברת של 500MB לכל התוספים יחד (`maxPluginBytesWithStore`), או 100MB בלי store. תוסף שחורג מהתקרה מדולג ולא נכלל בגיבוי. התוסף אינו ב-`bundled_plugin_ids`, אבל הבעיה במנגנון הגיבוי ולא בתוכן התוסף, ולכן זה לא `plugin_developer`.
- בגרסת המדווח (`src`) כל תוסף שחורג מקפיץ הודעה משלו. ב-dev יש כבר רשימת `oversizedPlugins` והודעה מסכמת אחת מהקורא (`backup_service.dart` שורה 2007).
- issues קודמים באותו נושא נסגרו כמתוקנים: #4402 (כמה הודעות ברצף על תוסף גדול, #4402 הציע גם בדיקת גודל לכל תוסף והחרגת תוספים גדולים) ו-#6026 (אותו מדווח באותה גרסה 0.9.98+99803, נסגר עם הפניה ל-PR #4853). התיקונים רק איחדו את ההודעות.
- הפער שנשאר: התוסף עדיין לא נכנס לגיבוי כשהוא או התוספים כולם חורגים מ-500MB, וההתראה נשארת (עכשיו כהודעה אחת). לא בדקתי את גודל התוסף בפועל.

**החלטה:** `needs_human`. זו לא כפילות מדויקת, כי הדיווח עוסק בכך שהתוסף עצמו נשאר מחוץ לגיבוי. כדאי להחליט אם להחריג תוסף גדול בצורה שקטה, לבדוק גודל לכל תוסף במקום תקרה מצטברת, או לגבות רק את רשימת התוספים ולא את קבציהם. כדאי לבדוק גם למה התוסף גדול כל כך (נתוני התוסף או ההתקנה).

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

None.

## App report (sanitized summary)
- App 0.9.98+99803 (installed 2026-11-03), Windows 10 Pro build 19045 x64, library v43, offline mode.
- Diagnostics were collected 2026-12-18 16:52Z. Same machine as #7834.
- errors.txt has no backup entries. Same unrelated entries as #7834.

## Classification: DUPLICATE/COVERED
The "plugin too large, not included in backup" notice comes from the app, not the plugin: `lib/settings/services/backup_service.dart` has a cumulative plugin cap, `maxPluginBytesWithStore` = 500 MB (100 MB without a store). This was reported before in #4402 and #6026 (the latter at the same 0.9.98+99803 version) and fixed by commit 9c43c6edfa (mmichaelush, 15.11, PR #4853, "גיבוי: תוסף גדול מדי אינו כשל, ומדווח בהודעה אחת בגיבוי ידני"). On dev, an auto-backup that excludes an oversized plugin only logs a warning (no popup) and isn't retried. A manual backup shows one summary message (`lib/settings/tabs/system_settings_tab.dart` ~L920). The reporter runs a build from before that fix (0.9.98+99803, offline), so updating to 0.9.99 should stop the repeated notice. By design, the large plugin itself is still not backed up. Whether to back up only the plugin list, or check size per plugin, was suggested in #4402 by a user but never decided by maintainers; that would be a separate decision. Not assigned; no PR.
