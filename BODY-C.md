## מה משתנה (על גבי #8079)

ב-#8079 סוג הבעיה ("זה לא קישור" / "קישור לא נכון") נשלח כטקסט קבוע בשדה היעד המוצע, כי השרת לא הכיר שדה כזה. Y-PLONI עיכב את ה-PR עד שיהיה PR מתאים באתר. ה-PR של האתר מוסיף שדה מובנה `link_problem` (חוזה §2.6.1). כאן התוכנה שולחת את השדה הזה.

- **חבילת החוזה** (`packages/otzaria_report_contract`):
  - ל-`LinkTargetReportData` נוספו `linkProblem` (`target` / `not_a_link` / `wrong_target` / `missing_link`) ו-`proposedTarget` שהוא עכשיו רשות. הוא חובה רק ב-`target`.
  - `toJson()` שולח את השדה רק כשהוא לא `target`. `toDigestMap()` בונה את החתימה לפי §4.2: יעד חסר נחתם כ-`null`.
  - דיווח `target` נשמר, נחתם ונשלח בדיוק כמו קודם. נבדק מול הדוגמה המשותפת הקיימת.
  - לקישור חסר יש בדיקת הקשר משלו: בלי שדות יעד. ול-`ReportServerResponse` נוסף `linkProblemSupported`.
- **דוגמאות משותפות:** `test/fixtures/link_problem_reports_schema2.json` הוא עותק זהה בייט-לבייט של הקובץ באתר. הבדיקה בונה מכל מקרה דיווח, ומשווה את גוף הבקשה, את החתימה ואת ה-canonical.
- **חלון הדיווח ועריכת דיווח שמור:** הבחירה נשמרת כשדה, בלי יעד, במקום הטקסט הקבוע.
- **שליחה:**
  - דיווח עם סוג בעיה מסומן כנשלח רק אם השרת החזיר `link_problem_supported: true`.
  - שרת שעוד לא מכיר את השדה דוחה את הדיווח: 400 `proposed_target_required`, או `digest_mismatch` כשנכתב יעד. במקרה כזה הדיווח נשלח שוב, באותו מזהה, כדיווח יעד רגיל. בשדה היעד יש אז התיאור הקבוע של #8079, או היעד שהמשתמש כתב. זה נמדד מול master של האתר.
  - בהיסטוריה נשמר הסוג שהמשתמש בחר.
  - דחייה אחרת (למשל `invalid_link_context`) לא נשלחת שוב.

אין הגדרה חדשה. אין שינוי בממשק עצמו: חלון הדיווח נראה כמו ב-#8079.

Refs #7976

## בדיקות
- חדשות ומעודכנות:
  - `packages/otzaria_report_contract/test/link_problem_report_test.dart` (5): כל מקרי הדוגמאות המשותפות, דיווח `target` ללא שינוי, יעד חובה רק ב-`target`, הקשר של קישור חסר, דגל האישור.
  - `test/services/link_target_report_service_test.dart` (6 חדשות): השדה נשלח ונקלט רק עם הדגל; שלושה מקרים של fallback מול שרת ישן; דחייה אחרת לא נשלחת שוב.
  - `test/reports/link_target_report_dialog_test.dart`: הבדיקות של #8079 בודקות עכשיו את השדה (`link_problem`, בלי `proposed_target`) במקום הטקסט הקבוע.
  - לפני התיקון קובצי הבדיקה לא עוברים קומפילציה (`linkProblem` לא קיים).
- `dart test` בחבילת החוזה: 107 עברו.
- `flutter test -j 2` על `test/reports test/services test/settings test/book_common`:
  - בסיס #8079 (1cb4b407b): 2293 עברו, 12 דולגו, 2 נכשלו.
  - עם השינוי: 2299 עברו, 12 דולגו, 2 נכשלו.
  - שני הכשלונות זהים בשניהם וקשורים לסביבה: בדיקות של חוסר הרשאת כתיבה שעוברות כשהבדיקה רצה כ-root (`orphan_library_service_test`, `personal_books_import_service_test`).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: יציאה 0.
- מול 32 PRs פתוחים (`git merge-tree`): אין קונפליקט חדש לעומת dev.
<!-- SUITE -->
