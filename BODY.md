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

commit נפרד: השורה האחת ב-`test/tzurat_hadaf/daf_selection_actions_test.dart` ‏(`cover` במקום `pairs`, שהוסר ב-#8577), כי dev לא מתקמפל בלעדיה. להשמיט אם #8584 או #8690 ימוזגו קודם.

## ממצא באפליקציה (לא תוקן)
אותו חלון קיים גם באפליקציה: ריצת אינדוקס שמתחילה רגע לפני עדכון ספרייה, ומגיעה לפתיחת המנוע בזמן שהעדכון מחזיק את seforim.db, נגמרת ב-`IndexingError` ("Bad state: seforim.db is held for an external write") ולא בביטול. עדכון הספרייה אינו משהה את האינדוקס (`withIndexingSuspended` משמש רק בהחלפה מלאה). זה מרוץ אמיתי, ולכן לפי ההוראות אין כאן תיקון, רק דיווח.

Refs #5216

## בדיקות
- מקור: ה-runs של Otzaria/otzaria וההערות של הבוט ב-#5216 לא נגישים מהסשן (API ו-web חסומים). במקומם: 29 ריצות Flutter Tests בפורק מ-25.12 (2 כשלים, שניהם הבעיה הידועה של `daf_selection_actions_test`, אין run_attempt 2), ו-891 תוצאות prbody מאז 25.12.
- עומס (4 ליבות, 8 לולאות CPU, ‏8 עותקים של הקובץ עם `-j 8`): ב-dev הבדיקה נכשלה 1 מתוך 24. בענף 0 מתוך 32. (המספרים קטנים; ההוכחה העיקרית היא הדטרמיניסטית למעלה.)
- `flutter test -j 1 test/search/seforim/library_index_life_test.dart`: בענף ‎+44 -2, ב-dev ‏(1eb40eb62) ‎+44 -2. אותם שני כשלים בשניהם ("an update that failed is reported, and offered again", "an index that could not be removed has to be reset again"): הרצה כ-root, כמו שתועד ב-fix8445 וב-tests0101.
- `daf_selection_actions_test`: ‎+37 בענף (ב-dev לא מתקמפל).
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקי. אין שינוי ב-lib.

<!-- SUITE -->
