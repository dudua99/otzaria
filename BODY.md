## מה זה

ניקוי קוד מת ב-`lib/`: שמונה פונקציות/מאפיינים שאף קוד באפליקציה אינו קורא להם עוד — רק הבדיקות שלהם. לכל אחד יש הוכחה מההיסטוריה: ה-commit שבו הוסר הקורא האחרון. אין שינוי התנהגות ואין שינוי בממשק.

Refs #1692

## מה הוסר (commit לכל נושא, כל אחד אפשר להוריד לבד)

| # | מה | הקורא האחרון הוסר ב- | שורות ב-lib |
|---|---|---|---|
| 1 | `LibraryProviderManager.getBookDataSource` ו-`LibraryProvider.sourceIndicator` (ושני המימושים) | 8a608bf73 (palmoni5, #404, 6.6: ה-FutureBuilder בכרטיס הספר ב-grid_items; קורא אחר הוסר קודם ב-516ed85a8, DeveShlomo: "מחיקת אייקון 'DB' — זה היה רק נסיוני"); העטיפה ב-FileSystemData הוסרה כבר ב-779410fdb (#2412) | −37 |
| 2 | `extractReferenceWordsFromLine` (ו-`kReferenceWordsLimit`, `wordPattern` שרק היא השתמשה בהם) | 0d325e332 (gaon-gadol, 8.12.2025: מעבר ההערות ל-DB); העטיפה שקראה לה הוסרה ב-#2347 | −31 |
| 3 | `noteWithinDateRange` | 4dbbd481c (ypl, #6426: הסינון לפי תאריך עבר לשאילתת SQLite) | −11 |
| 4 | `scheduleAfterTwoFrames` ב-main | 079d6274b (palmoni5, #413) | −17 |
| 5 | `restoreCommentaryLineBreaks` | 8e37420cb (ypl: הוחלף ב-`restoreCommentarySelection`) | −23 |
| 6 | `PluginRuntimeDispatcher.isReleasedBy` | f7aafb62b (ypl, #4149) | −12 |
| 7 | `userCommentatorTitles` ו-`loadUserCommentatorTitles` (עטיפות `.keys.toList()`) | 71284528c (ypl, #6726: מעבר לגרסה המפורטת) | −31 |
| 8 | `reorderedBuiltInToolIds` | 80a85bd7e (נתנאל_26: קבוצות גם לכלים המובנים) | −19 |

סה"כ ב-`lib/`: ‎12 קבצים, ‎−180 שורות נטו (0 שורות נוספו). עם הבדיקות: ‎−601 / ‎+33.

פירוט מלא (מי יצר, מתי, ומה הוסר) נמצא בהודעת כל commit. תיקון להודעה של ה-commit הראשון: הקורא האחרון הוסר ב-8a608bf73 (#404) ולא ב-516ed85a8, והעטיפה הוסרה ב-#2412 ולא ב-#2617 — הטבלה כאן מעודכנת.

commit נוסף, `פורמט: dart format על שלושה קבצים שהשתנו בענף`: שורה ריקה בין קבוצות ה-import בשלושה קבצים שהענף נוגע בהם (dev לא היה מפורמט שם). בלי זה `dart format --set-exit-if-changed` על הקבצים שהשתנו נכשל.

## למה אין שינוי

- אף אחד מהשמות אינו נקרא מ-`lib/`, מ-`tool/`, מ-`integration_test/`, מ-`packages/` או מ-`docs/`.
- קבוצות הבדיקות שבדקו רק את הקוד שהוסר — הוסרו איתו (21 בדיקות). בדיקות שבדקו דרכו קוד חי הופנו לקוד החי עצמו: שתי בדיקות הניתוב ב-`category_id_routing_test` בודקות עכשיו את `resolveProviderForBook`, ושמונה הקריאות בבדיקות קישורי-המשתמש קוראות ישירות ל-`userCommentatorAvailability` / `loadUserCommentatorDetails` (אותו ערך, אותו סדר).
- `sourceIndicator` הוסר גם מ-40 זיופים של `LibraryProvider` בבדיקות (שורת getter אחת בכל אחד).

## להחלטת המתחזקים (לא הוסר)

- `SearchEngineGateway.getFacetCounts` וארבעת ה-`getFacetCounts*` של `SearchEngineOperations` (~70 שורות): הקורא האחרון הוסר ב-#2617, אבל באותו יום נוסף לה ענף ה-`/…/` (75cf1a50c). אם אין כוונה לחזור לספירת facets — אפשר להסיר.
- `decodePatchToFile`: נשמר במכוון ב-e2ec6c062 ("historical void API").
- `truncateBookCardDescription`: התיאור בכרטיס מוסתר "זמני"; ייתכן שיחזור.

## בדיקות

- `flutter analyze` (כל הפרויקט, גם אחרי מיזוג מקומי עם upstream/dev 4d8293300): No issues found.
- `dart format --set-exit-if-changed` על כל קבצי ה-Dart שהשתנו: נקי. `dart tool/ui_lint_cli.dart --check`: תקין (0 חדשות). `tool/ci/test_timings.json` תקין.
- הבדיקות הקשורות — כל קובץ בדיקה שהשתנה, ובנוסף `test/data_providers`, `test/personal_notes`, `test/book_common/selection`, `test/plugins/services`, `test/user_content_import`, `test/tools` (‎`flutter test -j 4`, לינוקס):
  - ענף (e3701612f): 7,133 עברו, 36 דולגו, 2 נכשלו.
  - בסיס (upstream/dev 136465554): 7,154 עברו, 36 דולגו, 2 נכשלו.
  - ההפרש (21) = הבדיקות שהוסרו יחד עם הקוד (4 + 5 + 1 + 3 + 1 + 7).
  - שתי הנפילות זהות בשני הצדדים ונובעות מהרצה כ-root בסביבת הבדיקה (קובץ "לא קריא" קריא ל-root): `navigation_repository_test` "מסד שאינו קריא נחשב ספרייה ריקה" ו-`plugin_bridge_adapter_test` "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים".
- `git merge-tree` מול 40 ה-PR-ים הפתוחים שנוגעים ב-`lib/`: אין התנגשות חדשה (ארבעה — #3036, #6220, #6283, #6319 — מתנגשים כבר עם dev, באותם קבצים).
- בדיקת מוטציה לבדיקות שהופנו לקוד החי: שבירת המיפוי ב-`resolveProviderForBook` מפילה את בדיקת הניתוב; דילוג על שורה ב-`userCommentatorDetails` מפיל 8 בדיקות בקישורי-המשתמש.

<!-- SUITE -->
