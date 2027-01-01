READY
tmpdirs0101: שתי תיקיות בשם קבוע ב-/tmp המשותף נכשלות באמת אצל משתמש שני בלינוקס (הוכח עם alice ו-bob): otzaria_db_backup (התקנה או עדכון של ספרייה נכשלים, Permission denied) ו-otzaria_font_faces (מוצג ה-face הראשון באוסף במקום הגופן שנבחר).
נבדקו ונשארו כמו שהן: otzaria_update ו-otzaria_small_update (כבר עוברות לתיקייה פרטית), library-acquisition.lock ו-otzaria_talmud-update.lock (עובדים לשני המשתמשים).
ענף: fix/linux-private-temp-rest @ be4a86ccb, מעל fix/plugin-uploads-private-temp ‏a50f9394f (#8697). 3 קומיטים מעל #8697: בדיקה 94df6a0f4, בדיקה b8f644495, תיקון be4a86ccb.
יש למזג אחרי #8697. ה-PR מכיל גם את הקומיטים של #8697 עד שהוא ימוזג. הקומיט a50f9394f (DafBookLayout.cover) נשאר כל עוד dev ‏1eb40eb62 עדיין לא מתקמפל.
כותרת PR: תיקון: גיבוי ה-DB ומטמון ה-faces של גופנים בתיקיית טמפ' פרטית למשתמש
userTempName עברה מ-plugin_path_safety ל-lib/core/user_temp_name.dart. pluginUserTempDir משתמשת בה, וההתנהגות של התוספים לא השתנתה (diff קטן: ‎+19 ‎-27 ב-lib, וקובץ חדש של 22 שורות).
שחזור של גיבוי יתום מתעלם עכשיו מ-otzaria_db_backup-<uid> של משתמש אחר (בדיקה חדשה).
מבחנים קשורים (27 קבצים, כמשתמש רגיל): ענף ‎+1184 ~4, בסיס ‎+1181 ~4 -3 (רק 3 הבדיקות החדשות).
analyze ו-format נקיים, ui_lint בלי הפרות חדשות. merge-tree מול 78 PRs פתוחים: אין קונפליקט חדש (גם עם #8510).
אין issue, ולכן אין Fixes #. אין הגדרה חדשה. אין שינוי חזותי.
ב-Windows, macOS ו-Android השם לא משתנה.
שאריות של השמות הישנים ב-/tmp לא נמחקות אוטומטית (נמחקות בהפעלה מחדש של המחשב). גיבוי DB ישן של אותו משתמש עדיין משוחזר.
