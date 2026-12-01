NOT READY
NEEDS REPORT: בדוח 5bf0e69b (צילום המסך השני) — רשימת הקבצים בתיקייה ‎.seforim-update-tmp עם שם, גודל ותאריך שינוי, ואם יש שם קובצי patch-*.db/‎.zst גדולים (ולא רק ‎*.lock ו-verify) — ותוצאת העדכון האחרון בלוג.
סיבה: לפי הבדיקה בקוד, מה שנראה בצילום (לפי תיאור yom-chadash מ-28.11) הוא התנהגות מכוונת ולא באג באפליקציה:
- התיקייה ‎.seforim-update-tmp נוצרת בחבילת seforim_library_updater (‏OfflineLibraryDbRecoveryService.patchTmpDirFor, ב-SHA הנעול e873c687 ב-pubspec), ולא בקוד של otzaria/lib (‏git grep על upstream/dev 9f63ecafc לא מוצא אותה).
- קובצי ‎patch-*.db.lock נשארים בכוונה: ‏_DestinationLock ב-patch_downloader.dart ‏(~2198) מתעד שמחיקת קובץ נעילה משוחרר עלולה לאפשר שני בעלי נעילה על inode שונים.
- קובצי patch ‎.db שנשארו נמחקים כבר בעלייה (_deleteAbandonedPatches ב-recoverIfNeeded), ו-staging של הורדה מלאה נמחק ב-_deleteAbandonedStaging.
- אם בכל זאת נשארים payload-ים גדולים, התיקון שייך למאגר Otzaria/otzaria_library_updater ולא לאפליקציה.
לא נכתב קוד ולא נדחף ענף תיקון. אין הגדרה חדשה.
הנושא פתוח (נבדק 1.12), אין PR פתוח שמזכיר אותו.
