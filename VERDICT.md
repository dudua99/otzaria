READY
QA בלתי תלוי ל-ta11-4 (סעיף 4 ב-testaudit). לא נדרשו קומיטים.
ענף: test/audit-core-ta11-4, ראש 3eb7c8ee8 (ללא שינוי).
כותרת PR: בדיקות core: הסרת בדיקה כפולה בסגירת חלון
ההסרה (window_listener_close_test "callback שנכשל אינו מונע מהאחרים לרוץ") אומתה:
 - _closeWindowScoped רק קורא ל-PreCloseRegistry.runAll ומחזיר את PreCloseFlushFailure; ההמשך אחרי כשל הוא כולו ב-runAll.
 - מוטציה ב-worktree של dev: break אחרי הכשל הראשון ב-runAll → בהרצת כל 9 קבצי הבדיקה שמשתמשים ב-PreCloseRegistry (בלי הבדיקה שהוסרה) נכשלת pre_close_registry_test "runAll ממשיך לקרוא לכל ה-callbacks גם אם אחד מהם נכשל" (215 עברו, 1 נכשלה).
 - ההחזרה של הכשל לקורא עדיין נבדקת בבדיקה "כשל flush מוחזר לקורא ואינו נבלע" שנשארה.
 - לבדיקה שהוסרה אין תג issue.
test/core/*_test.dart (61 קבצים): dev 1b20b6096 ‏704/5 דילוג/2 כשל; הענף ממוזג עם dev ‏703/5/2. שני הכשלים זהים (app_paths_test, root מתעלם מהרשאת קריאה בלבד).
"מי משתמש היום" נבדק: runAll נקרא רק מ-window_listener.dart:516.
analyze/format נקיים; רק קובץ אחד ב-test/; לא ברשימת PRs פתוחים; merge-tree מול dev נקי.
BODY.md: רק ציון ה-SHA של dev בטבלת הספירות.
אין החלטות פתוחות; אין צורך בבדיקה חזותית.
