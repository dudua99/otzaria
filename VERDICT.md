READY
qa-tmpdirs0101: בדיקה עצמאית של fix/linux-private-temp-rest @ be4a86ccb. לא נמצאה תקלה ולא נוספו קומיטים.
כותרת PR: תיקון: גיבוי ה-DB ומטמון ה-faces של גופנים בתיקיית טמפ' פרטית למשתמש
בנוי על #8697 (ה-head שלו, a50f9394f, נמצא בענף). יש למזג אחרי #8697. dev ‏1eb40eb62 הוא הבסיס של #8697.
אין issue, ולכן אין Fixes #. אין הגדרה חדשה. אין שינוי חזותי, ואין צורך בבדיקה חזותית.
שני משתמשים אמיתיים (qalice, qbob): שם קבוע נכשל אצל השני ב-Permission denied. עם userTempName יש תיקייה לכל אחד, והכתיבה מצליחה לשניהם.
מבחנים קשורים (27 קבצים, כ-root): ענף ‎+1182 ~4 -3, בסיס ‎+1179 ~4 -6. ההבדל הוא בדיוק 3 הבדיקות החדשות. 3 הכישלונות המשותפים קורים רק כ-root (chmod ב-library_package_import_bloc_test ו-plugin_bridge_adapter_test, וקובץ העזר library_release_test_support.dart שאינו קובץ בדיקה). המחבר הריץ כמשתמש רגיל: ‎+1184 ~4, 0 נכשלו.
dart analyze ו-dart format על 6 הקבצים: נקיים. ui_lint: אין הפרות חדשות. baseline ו-docs לא השתנו.
merge-tree: נקי מול dev. מול 78 ה-PRs הפתוחים אין קונפליקט חדש. עם #8510 (פיצול empty_library_bloc) העץ הממוזג שומר את userTempName ואת _isOwnDbBackupName.
סעיף 8:
- אין הסקה מתוך רשימה: השם נגזר מה-uid של התהליך.
- חלון שני של אותו משתמש: אותו uid, ולכן אותה תיקייה, כמו קודם.
- עלות: /proc/self/status נקרא פעם אחת, ב-lazy final לכל isolate.
- מצב שהשתנה בזמן סגירה: גיבוי ישן של אותו משתמש בשם הישן (otzaria_db_backup, ‏otzaria_db_backup_<ts>) עדיין משוחזר (נבדק במבחנים הקיימים).
הערות, לא חוסמות:
- ‎_validateReplacementSources (empty_library_bloc.dart:326) עדיין אוסף כל otzaria_db_backup*. זו רק רשימת נתיבים שאסור למקור להיות בתוכם, ולכן הרחבה שלה לא מזיקה.
- תיקיית otzaria_db_backup בשם הישן של משתמש אחר (מגרסה קודמת) עדיין נחשבת "שלנו" בשחזור. ההתנהגות זהה ל-dev, ולכן אין רגרסיה. ההחזרה נכשלת בהרשאות כמו קודם.
