READY
QA קבוצה (T1, 25.12 19:15Z) של prbody/ta9-g-fix העדכני — ענף test/audit-ta9, ראש 57234e582 (מיזוג upstream/dev 6aa6162c1 + 3 קומיטים חדשים על de5df7477). לא נוספו קומיטים; BODY.md זהה לשל היצרן.
כותרת הקטע: בדיקות ספרייה, עדכון מהכונן ומסד המפרשים: הסרת בדיקות כפולות
שורה 1 (de5df7477) עברה QA ב-10:17Z (הקומיט וקוד ה-lib לא השתנו מאז). כאן נבדקו שורות 2–5 החדשות:
מוטציות (עותק נפרד של הקוד; הבדיקות הישנות מ-dev רצו לצד בדיקות הענף) — בכל אחת בדיקה שנשארה נכשלת:
  grid_items (2 הסרות, 4 מוטציות): כרטיס בלי הכפתור (provider != null) — :241 נכשלת; הכפתור לא נעלם (if (false)) — "נעלם כשאין פעולה זמינה" ועוד 6; התעלמות מ-canDelete (if (!showVersions)) — :241, :689 ועוד 2; canDelete תמיד true — "נעלם כשאין פעולה זמינה" ועוד 6.
  commentators_for_reference (2 הסרות, 4 מוטציות): tocCount > 2 — הלולאה (2 כותרות) ו-:354; level >= 2 בשאילתה — הלולאה (2 כותרות, קר) ו"הוספת כותרת שנייה"; tocCount > 0 — הלולאה (כותרת אחת, קר וחם); ספירת השורש (בלי level != 0) — הלולאה נכשלת והבדיקות שהוסרו עוברות (אין להן שורש), כלומר הלולאה חזקה מהן.
  הבדל קלט שנבדק: בבדיקה שהוסרה בשורה 5 הקישור בשורה 1 ולא 0 — הטווח בתוצאת ספר הוא תמיד 0..maxLineIndex (אותו ענף קוד ל-0 ול-1 כותרות), וקישור בשורה 1 נבדק ב-:457.
"מי משתמש": BookActionsMenuButton — grid_items.dart:877 ו-library_browser; getCommentatorsForReference — find_ref_repository ו-find_ref_db_isolate. נכון.
ספירות שוחזרו: test/library/view + test/migration בסיס 6aa6162c1 ‏1009/3/3 → ענף 1005/3/3 (3 הכשלים זהים בבסיס — הרשאות כ-root: wal_fallback_connection, file_sync_document_formats, file_sync_scan_failures). כיסוי 24562 = 24562.
analyze — אין בעיות; dart format --set-exit-if-changed נקי על 3 הקבצים (גם על תוצאת המיזוג עם dev); רק test/; אין תגיות issue בשורות שהוסרו.
התמזגות: merge-tree מול upstream/dev 0d913ce4e נקי. PR-ים פתוחים (36): אף אחד לא נוגע בקובצי הבדיקה; #8046 ו-#8156 משנים את lib/library/view/grid_items.dart — לא בקבצי הענף, אין התנגשות.
