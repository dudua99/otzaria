## מה היה שבור
כשקריאת רשימת הספרים המאונדקסים מהאינדקס (`getIndexedFilePaths`) נכשלת בפתיחת המנוע, האפליקציה מתייחסת לכך כאילו אין אינדקס בכלל:
- `TantivyDataProvider._loadIndexedFilePaths` בולע את החריגה ומחזיר `false`, אבל `_initAll` מתעלם מזה ומדליק `isInitialized` עם קבוצה ריקה.
- `isSearchBlockedByMissingIndex` / `resolveIndexingWarningMode` רואים `indexedFilePaths.isEmpty` ומציגים "אינדקס לא קיים, לא ניתן לבצע חיפוש זה ללא אינדקס" על אינדקס תקין שבדיסק.
- האינדוקס הבא (`indexAll`) רואה `isBookIndexed == false` לכל ספר ובונה מחדש את כל האינדקס.
- שום דבר לא נכתב ל-errors.txt, כך שאי אפשר לראות את הכשל בדוח.

## סיבת השורש
30483f715 ("מצב האינדקס נקרא מהאינדקס עצמו במקום מאחסון חיצוני") הוסיף את הקריאה עם `catch` שממשיך באתחול כרגיל. cbe5e8a25 (#6522) הוסיף רק סימון `indexedBooksStatus=failed` באבחון, וההתנהגות נשארה.

## התיקון
- `_loadIndexedFilePaths`: כשל חולף מקבל ניסיון חוזר אחד אחרי 500ms. אם גם הוא נכשל, הכשל נרשם ב-errors.txt דרך `ErrorLogFile.appendInBackground` (כותרת `Search Index Books Read Failure`, שלב ונתיב האינדקס), כמו שאר כשלי האינדקס בקובץ הזה.
- `_initAll`: כשהקריאה נכשלה, המנוע נסגר (`_closeEngine`, משחרר את נעילת הכותב) והאתחול נכשל במקום להדליק `isInitialized` עם קבוצה ריקה. זה החוזה שכבר קיים: כשל ב-`_initAll` מופץ לקורא, ו-`RetryableInit` פותח וקורא מחדש בגישה הבאה (חיפוש, אינדוקס או `reopenIndex`).
- כך כשל קריאה לעולם לא מציג "אינדקס לא קיים" ולא מפעיל בנייה מחדש של כל האינדקס. האינדקס בדיסק לא נוגע, והסנטינל של כשלי הפתיחה לא מושפע (הפתיחה עצמה הצליחה).
- נקודת הזרקה `readIndexedFilePaths` (‏`@visibleForTesting`) לטסט, באותו דפוס של `openFailureLog`.

אין הגדרה חדשה. אין שינוי UI.

Refs #7676 — זה פגם אמיתי שנמצא בבדיקת הדיווח (מסלול ג'), אבל אין ראיה שהוא הסיבה במחשב של המדווח. השאלות למדווח פתוחות ב-issue.

## להחלטת המתחזקים
- בכשל מתמשך (שני ניסיונות) המנוע לא נשאר פתוח, ולכן החיפוש מחזיר שגיאה עד שהקריאה מצליחה בגישה הבאה. החלופה (להשאיר את המנוע פתוח בלי רשימת ספרים) דורשת לחסום את האינדוקס בנפרד ולשנות את כל הצרכנים של `isInitialized`. בחרתי בחוזה הקיים של כשל אתחול.

## בדיקות
- טסט חדש `test/data/data_providers/tantivy_indexed_books_read_failure_test.dart` (מנוע חיפוש אמיתי, לא מדולג):
  - כשל חולף: הקריאה חוזרת פעם אחת, `indexedBooksStatus=loaded`, הספרים נטענו, החיפוש לא חסום, לא נרשמה שגיאה.
  - כשל מתמשך: `reopenIndex` נכשל, `isInitialized=false`, החיפוש לא חסום ב"אינדקס לא קיים", שני ניסיונות בדיוק, נרשם ב-errors.txt עם נתיב האינדקס. אחרי שהקריאה מתאוששת, הגישה הבאה פותחת את אותה תיקייה (לא אינדקס זמני) וטוענת את הספרים.
  - ענף: 2/2 עוברים. על upstream/dev עם נקודת ההזרקה בלבד (קומיט הטסט 38e358ba2): 2/2 נכשלים — `Expected: loaded, Actual: failed`, ו-`reopenIndex` מצליח במקום לזרוק.
- כל 54 קבצי הטסט שמייבאים את `tantivy_data_provider.dart` או `indexing_warning.dart`, `flutter test -j 1` (Flutter 3.50.1, כמו ב-CI):
  - ענף: ‎+1605 ~2 -1
  - בסיס (upstream/dev 48208cfd8, 53 קבצים — בלי הטסט החדש): ‎+1603 ~2 -1
  - הכשל היחיד, זהה בשניהם: `test/support/personal_notes_search_host.dart` — קובץ עזר בלי `main`, לא טסט.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, baseline לא השתנה.

<!-- SUITE -->
