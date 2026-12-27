## מה המשתמש עושה

פותח ספר רשמי (או מציג תצוגה מקדימה שלו בספרייה). בכל פתיחה כזו האפליקציה כתבה לדיסק קובץ בדיקה `.otzaria_write_probe` בתיקיית המסדים האישיים, עם `flush` (fsync), ומחקה אותו — **פעמיים**, ובנוסף בדקה פעמיים שהקובץ `user_books.db` קיים. כל זה גם כשהספר נמצא מיד במסד הרשמי ולא היה בו שום צורך.

## הסיבה

`BookDatabaseResolver._loadRepositoryCandidates` (מאז 5442d5d58) בונה את רשימת מועמדי המסדים כולה לפני החיפוש הראשון: רשמי ואז אישי. טעינת המועמד האישי עוברת דרך `AppPaths.resolveUserBooksDbPath` → `_writableDatabasesDirectory` → `isDirectoryWritable`, שיוצרת תיקייה, כותבת קובץ עם fsync ומוחקת אותו (הבדיקה נוספה ב-a2b61009f בשביל אחסון שאינו כתיב, issue #1031 — והיא נכונה לפתיחת מסד אישי, לא לחיפוש ספר שנמצא כבר במסד הרשמי).
בפתיחת ספר טקסט יש שני איתורים כאלה: עץ הכותרות (`getBookTocFromDb`) והעשרת הקטגוריה (`enrichHeCategories`) — ולכן 2 כתיבות לכל פתיחה.

## התיקון

המועמדים הם עכשיו `Stream`: כל מסד נטען רק כשהמועמד הקודם לא מצא את הספר. שלושת הקוראים (`resolveBook`, `BookLocator._findBookInDatabaseByCategory`, `getLinkContentLines`) עוברים עליהם ב-`await for` באותו סדר כמו קודם.

ללא שינוי:
- הסדר: `preferSource` תחילה, אחריו רשמי ואז אישי; מסד מצורף אינו נופל לשאר המסדים (ספר בשם זהה שם הוא ספר אחר).
- `officialOnly` — רק המסד הרשמי.
- שם קודם של ספר רשמי (`resolveLegacyOfficialBook`) נבדק רק אחרי שכל המועמדים לא מצאו, בדיוק כמו קודם.
- `throwIfUnavailable`: המסד הרשמי עדיין נטען (וממתין לכתיבה חיצונית) לפני הבדיקה אם הוא סגור; מסד מצורף רשום שלא נפתח עדיין זורק.
- ספר אישי שלא נמצא ברשמי — נמצא ב-`user_books.db` כמו קודם (בדיקה חדשה).

## מספרים

| פתיחת ספר רשמי (עץ כותרות + העשרת קטגוריה) | dev | ענף |
|---|---|---|
| כתיבות `.otzaria_write_probe` (mkdir + write + fsync + delete) | 2 | 0 |
| בדיקות קיום של `user_books.db` | 2 | 0 |

זמן לבדיקה אחת (מדידה קודמת של סיור load-library, 200 ריצות): Windows 11 SSD מהיר p50 2.8 ms, p90 3.6, max 18; דיסק הענן של לינוקס p50 0.52 ms, max 15.9. בדיסק קשיח או עם אנטי-וירוס זה יקר יותר. כלומר כ-5.6 ms (p50, Windows) נחסכים בכל פתיחת ספר ובכל תצוגה מקדימה, ובעיקר — אין יותר כתיבה לדיסק בפעולת קריאה.

שורות ב-`lib/`: ‎+49 / −47 (נטו ‎+2).

Refs #1692

## בדיקות

- בדיקה חדשה `ספר רשמי שנמצא אינו בודק כתיבה בתיקיית המסדים האישיים` (test/data_providers/book_database_resolver_test.dart): מונה דרך `IOOverrides` את קבצי `.otzaria_write_probe` ואת בדיקות `user_books.db` בזמן `getBookTocFromDb` + `enrichHeCategories` של ספר רשמי, כש-`user_books.db` קיים. על dev: ‏`Expected: <0> Actual: <2>`; על הענף: עובר.
- בדיקה חדשה `ספר שחסר ברשמי עדיין נמצא ב-user_books.db` — עוברת גם על dev וגם על הענף.
- 70 קובצי הבדיקה שמייבאים את book_database_resolver / book_locator / he_categories_enricher / database_library_provider, ‏`flutter test -j 1`:
  - ענף: 1090 עברו, 3 דולגו, 4 נכשלו
  - dev: ‏1088 עברו, 3 דולגו, 4 נכשלו
  - 4 הכישלונות זהים בשניהם (`library_update_repository_test.dart`: תיקייה חסומה / SQLITE_READONLY) — הסביבה רצה כ-root ולכן חסימת הרשאות אינה חוסמת; לא קשור לשינוי.
- `flutter analyze` על כל הפרויקט: נקי. `dart format --set-exit-if-changed` על הקבצים שנגעו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, baseline ללא שינוי.
- PRs פתוחים שנוגעים באותם קבצים: #7939, #8282 (database_library_provider.dart) — שניהם מתמזגים בלי התנגשות.

<!-- SUITE -->
