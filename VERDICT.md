READY
QA עצמאי ל-dbbackfix0101 (גיבוי seforim.db בעדכון עובר מ-temp אל <תיקיית המסד>/.otzaria_db_backup). לא נמצא מקרה שבו המשתמש מפסיד.
ענף fix/db-backup-next-to-library @ f3be6605f (fast-forward מ-a08af13f9). נוסף commit אחד של QA: בדיקה שחבילה שיש בה .otzaria_db_backup לא דורסת את הגיבוי ב-promoteStagedImport. השורה ב-skip נוספה בלי בדיקה. הבדיקה נכשלת בלי השורה ועוברת איתה.
כותרת PR (ללא שינוי): תיקון: גיבוי seforim.db בעדכון יושב ליד המסד ולא בתיקייה הזמנית. אין issue, ולכן אין Fixes: במקום החצי השני של ‎#8697.
הבדיקה נכשלת על dev: קובץ הבדיקה של 52c623cd5 הועתק ל-worktree של dev ‏b06af8482, ושתי הבדיקות החדשות נכשלו (זמן שינוי null, ומסד שלא חזר).
בדיקות כ-root ‏(-j 1, test/empty_library + test/library_update + orphaned_backup_startup_test): בענף 1,051/4/5, ב-dev 1,051/4/5. אותם 5 כישלונות, בדיקות הרשאות. אותן בדיקות כמשתמש רגיל, ב-4 הקבצים שמכילים אותן: בענף 260/3/0, ב-dev 260/3/0.
analyze ו-format נקיים. ui_lint יצא עם 0. merge-tree נקי מול dev ‏b06af8482. אין התנגשות חדשה מול 69 ה-PRs הפתוחים. ‎#8510 (פיצול empty_library_bloc) מתנגש כבר עם dev, ושם יידרש להעביר את השינוי.
נבדק בקוד:
- מקום השחזור בעלייה (main.dart: getDatabaseDirectoryPath) זהה למקום הגיבוי (backupExistingPath = תיקיית המסד). keyLibraryFolderName נשאר ריק בכל מקום שכותב אותו.
- שני חלונות: השחזור והגיבוי רצים תחת _withLibraryOperationLocks, כמו קודם.
- אף סורק לא נכנס לתיקייה: scanRawLibraryAssets רק בשורש ובתת-התיקייה של המסד. הספרים האישיים נסרקים מתיקייה אחרת. עדכון מלא/דלתא לא סורקים את תיקיית המסד.
- עלות לכולם: העלייה כבר לא סורקת את temp. נשארו שתי בדיקות exists.
- ייבוא מתוך הגיבוי עצמו עדיין נחסם (_validateReplacementSources).
- הפסד ידוע, כתוב ב-BODY: גיבוי ישן ב-temp של גרסה שקרסה לא חוזר אוטומטית אחרי שדרוג מיידי.
לא נבדק כאן: שני כוננים אמיתיים ב-Windows, ו-Android עם keyDbEffectivePath. אין שינוי חזותי ואין הגדרה חדשה.
