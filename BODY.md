## מה היה שבור
הבדיקה `test/search/seforim/library_index_life_test.dart` ‏"an update while the first build runs is built too" נכשלת לפעמים במחשב עמוס (‏QA של fix8445 ראה אותה נכשלת ב-dev ועוברת בהרצה אחרת). השגיאה:
`Bad state: seforim.db is held for an external write`, מ-`SeforimBackend._openNow` דרך ה-`index()` הראשון של הבדיקה (`_buildLibraryIndex` ← `_untilSearchable`).

## הסיבה (בבדיקה)
הבדיקה משהה את האינדוקס, קוראת ל-`index()` ומיד אחר כך ל-`library.update`, בלי לחכות שהבנייה באמת התחילה. `library.update` סוגר את המסד לכתיבה חיצונית (`closeForExternalWrite` ← `holdForExternalWrite`).
- במחשב מהיר העדכון מסתיים לגמרי לפני שהריצה מגיעה לפתיחת המנוע, והבדיקה עוברת (כלומר היא בכלל לא בודקת עדכון "בזמן הבנייה").
- במחשב עמוס הפתיחה נופלת בתוך חלון הכתיבה, והפתיחה מסרבת.

הוכחה דטרמיניסטית (עותק מקומי, לא נכלל בשינוי): כתיבה חיצונית שנמשכת שנייה אחת במקום `library.update` המהיר. ב-dev: נכשלת 4 מתוך 4, עם אותה שגיאה בדיוק. עם ההמתנה של התיקון: עוברת 3 מתוך 3, גם עם הכתיבה האיטית.

## התיקון (בבדיקות בלבד)
לפני העדכון הבדיקה מחכה ש-`collectDiagnostics()['libraryJob']` יהיה `build`, כלומר שהבנייה פתחה את המנוע ומושהית באמצע. כך העדכון מגיע תמיד בזמן הבנייה, כמו שאומר שם הבדיקה. אין retry, אין timeout חדש ואין דילוג.
אם הריצה נגמרת לפני שהבנייה התחילה (למשל הפתיחה נכשלה), הלולאה מפסיקה לחכות, והבדיקה נכשלת מיד עם השגיאה האמיתית של הריצה, ולא אחרי 30 שניות עם `Test timed out`.

commit נפרד: השורה האחת ב-`test/tzurat_hadaf/daf_selection_actions_test.dart` ‏(`cover` במקום `pairs`, שהוסר ב-#8577), כי dev לא מתקמפל בלעדיה. להשמיט אם #8584 או #8690 ימוזגו קודם.

## ממצא באפליקציה (לא תוקן)
אותו חלון קיים גם באפליקציה: ריצת אינדוקס שמתחילה רגע לפני עדכון ספרייה, ומגיעה לפתיחת המנוע בזמן שהעדכון מחזיק את seforim.db, נגמרת ב-`IndexingError` ("Bad state: seforim.db is held for an external write") ולא בביטול. עדכון הספרייה אינו משהה את האינדוקס (`withIndexingSuspended` משמש רק בהחלפה מלאה). זה מרוץ אמיתי, ולכן לפי ההוראות אין כאן תיקון, רק דיווח.

Refs #5216

## בדיקות
- מקור: ה-runs של Otzaria/otzaria וההערות של הבוט ב-#5216 לא היו נגישים מהסשן. במקומם: 29 ריצות Flutter Tests בפורק מ-25.12 (2 כשלים, שניהם הבעיה הידועה של `daf_selection_actions_test`, אין run_attempt 2), ו-891 תוצאות prbody מאז 25.12.
- הוכחה דטרמיניסטית (שינוי מקומי שלא נכלל: השהיה של שנייה אחרי `closeForExternalWrite` ב-`test/support/small_seforim_library.dart`): ב-dev ‏(1eb40eb62) הבדיקה נכשלת 3 מתוך 3 עם `Bad state: seforim.db is held for an external write`; בענף עוברת 3 מתוך 3.
- ריצה שנכשלת לפני הבנייה (מסד מוחזק לפני `index()`, שינוי מקומי): בלי התנאי `ended` הבדיקה נתקעת עד `Test timed out after 30 seconds`; עם התנאי נכשלת תוך שנייה עם השגיאה האמיתית.
- עומס (4 ליבות, 8 לולאות CPU, 8 עותקים של הקובץ עם `-j 8`): ב-dev הבדיקה נכשלה 1 מתוך 24, בענף 0 מתוך 32.
- `flutter test -j 1 test/search/seforim/library_index_life_test.dart` כמשתמש רגיל (לא root): בענף ‎+46, ב-dev ‎+46, הכול עובר. כ-root: ‎+44 -2 בשניהם, אותם שני כשלים ("an update that failed is reported, and offered again", "an index that could not be removed has to be reset again"), שתלויים בהרשאות קבצים ש-root עוקף.
- `test/tzurat_hadaf/daf_selection_actions_test.dart`: בענף ‎+37; ב-dev לא מתקמפל (`Member not found: 'pairs'`).
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקי. אין שינוי ב-lib.

<!-- SUITE -->
