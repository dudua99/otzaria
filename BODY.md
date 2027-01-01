# func36: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם (העברה בלבד)

המשך של func32 ו-func35, באותם כללים: רק לוגיקה, לא עצי ווידג'טים; רק קבצים שאף PR פתוח ואף יחידת עבודה פתוחה שלנו לא נוגעים בהם; העברה בלבד, בלי שינוי בסדר.

## מה השתנה

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/settings/dialogs/change_location_dialog.dart | performLibraryMove | 325 | 281 | `_saveMovedLocationSettings`, `_deleteOldLocationAfterMove` |
| lib/plugins/services/plugin_file_download_service.dart | PluginFileDownloadService._downloadToPathOnce | 193 | 156 | `_finishUnsatisfiedRange`, `_verifyDownloadedLength`, `_discardUnsafePartial` |
| lib/plugins/services/plugin_fs_service.dart | PluginFsService.extractZstd | 167 | 148 | `_deleteSourceIfUnchanged` |

השורות נספרו ב-analyzer (צומת ההצהרה כולו, כולל הערת התיעוד).

- **`performLibraryMove`**:
  - שלב 2, כתיבת הגדרות המיקום החדש ורישום הנתיב למסיר ההתקנה, עבר ל-`_saveMovedLocationSettings`. השורה `settingsUpdated = true` נשארה לפני הקריאה, באותו מקום.
  - המחיקה במיקום הישן אחרי הרענון (מקור, אינדקס, מסדי נתונים, ווקטורים) והאזהרה אם משהו נשאר עברו ל-`_deleteOldLocationAfterMove`. שחרור ה-WebView וההמתנה של 800ms נשארו בתוך `afterRestart`, לפני הקריאה.
  - בדיקה אחת ב-test/settings/dialogs/change_location_dialog_test.dart קוראת את קוד המקור כטקסט ומחפשת את כתיבת `keyLibraryPath` ואחריה את `recordLibraryPathForUninstaller`. עודכנו בה ההזחה של המחרוזת, ונקודת ההתחלה של החיפוש השני (מהכתיבה והלאה). הבדיקה עדיין נכשלת אם הרישום למסיר ההתקנה יוצא מהשלב הזה.
- **`_downloadToPathOnce`**:
  - הענף של תשובת 416 עבר ל-`_finishUnsatisfiedRange`, והקריאה היא `return await`. לכן חריג מתוכו עובר דרך אותו `catch`/`finally` כמו קודם.
  - בדיקת מספר הבייטים שהגיעו מול מה שהשרת הצהיר עברה ל-`_verifyDownloadedLength`.
  - הניקוי של קובץ חלקי בתוך ה-`catch` עבר ל-`_discardUnsafePartial`. התנאי `if (sink != null)` נשאר במקום.
- **`extractZstd`**: מחיקת קובץ המקור אחרי חילוץ מוצלח עברה ל-`_deleteSourceIfUnchanged`, שמחזירה אם הקובץ נמחק. `sourceDeleted = true` שבסוף הענף הפך ל-`return true`. אחריו לא היה דבר בענף, וכל מסלול אחר השאיר את הערך ההתחלתי `false`. לכן זו אותה התנהגות.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש, ואף שם לא נעלם.

## הוכחות
- `split_check.py upstream/dev HEAD` (SPLIT_CHECK.txt):
  - NAMES: ‏32 → 34. נוספו רק שתי הפונקציות הפרטיות ברמת הקובץ, ואף שם לא נעלם.
  - MISSING code: ‏10 שורות, כולן מוסברות:
    - שני ביטויים ש-`dart format` איחד לשורה אחת, כי הוזזו שתי עמודות שמאלה: `final resumableShortRead = ...` ו-`final partialBytes = ...`.
    - `var sourceDeleted = false;`, `if (sourceParent != null) {` ו-`sourceDeleted = true;`: הפכו ל-`final sourceDeleted = sourceParent != null && await _deleteSourceIfUnchanged(...)` ול-`return true`, כמוסבר למעלה.
    - `deleteSemanticOwnedDirectory(vectors.from)`: בפונקציה החדשה הערך מגיע כפרמטר `oldVectors`.
    - המחרוזת בבדיקה שקוראת את המקור, כמוסבר למעלה.
  - ADDED: רק החתימות של המתודות החדשות, הקריאות אליהן, `return true`/`return false` והערות התיעוד.
- `flutter analyze` על כל הפרויקט: נקי.
- `dart format`: נקי.
- ui_lint: הפלט זהה ל-dev. שלושת הקבצים אינם ב-baseline.json, והוא לא השתנה.
- בדיקות קשורות, בענף מול dev ‏0cb9cc1b4:

  | בדיקות | ענף | dev |
  |---|---|---|
  | change_location_dialog_test + semantic_model_catalog_test (מייבאים את change_location_dialog) | 98 עברו | 98 עברו |
  | 9 הקבצים שמייבאים את plugin_file_download_service | ‏511 עברו, 3 דולגו, 1 נכשל | ‏511 עברו, 3 דולגו, 1 נכשל |
  | 8 הקבצים שמייבאים את plugin_fs_service או בודקים את extractZstd | ‏581 עברו, 1 דולג, 1 נכשל | ‏581 עברו, 1 דולג, 1 נכשל |

  הכשל זהה בשני הצדדים: `plugin_bridge_adapter_test`, "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים". הוא נכשל גם ב-dev, כי הסביבה רצה כ-root וההרשאות של הקובץ לא חוסמות אותו.
  בדיקת מוטציה: כש-`_deleteSourceIfUnchanged` מחזירה `false` אחרי המחיקה, 2 בדיקות של zstd נכשלות. כלומר הבדיקות עוברות דרך הקוד שהועבר.
- החבילה המלאה (flutter_test_in_ram.sh -j 2, שתי ריצות במקביל):
  - dev ‏0cb9cc1b4: ‏42,321 עברו, 452 דולגו, 28 נכשלו.
  - הענף: הריצה נעצרה אחרי 37,926 בדיקות, כי המכונה הרגה תהליך בגלל חוסר זיכרון (שתי ריצות במקביל). עד שם: 452 דולגו ו-27 נכשלו. כל 27 הכשלים נמצאים גם ברשימה של dev (FAILS_BRANCH_PARTIAL.txt מול FAILS_DEV.txt). הכשל ה-28 של dev נמצא ב-plugin_bridge_adapter_test. את הקובץ הזה הרצתי במלואו בבדיקות הקשורות, והתוצאה בענף זהה ל-dev.
  - רוב הכשלים של dev הם בדיקות של תיקייה או קובץ מוגנים מכתיבה, שלא נחסמים כשהבדיקות רצות כ-root. השאר בבדיקות של כלי האריזה והשחרור.
- merge-tree מול כל 79 ה-PR הפתוחים (refs/pull/*/merge): אין אף התנגשות חדשה. ‏#2487, ‏#3036, ‏#3925, ‏#5515, ‏#6220, ‏#6283, ‏#6319, ‏#6540, ‏#756, ‏#8072, ‏#8337, ‏#8339 ו-#8528 מתנגשים כבר עם dev עצמו, באותם קבצים. מול הענפים הפתוחים שלנו (func35, split33, split34, split35, ענפי speed): אין התנגשות חדשה.
- QA בלתי תלוי:
  - החבילה המלאה של הענף רצה עד הסוף (3d9153150, ‏-j 2, ריצה אחת): ‏42,321 עברו, 452 דולגו, 28 נכשלו. אלה בדיוק המספרים של dev ‏0cb9cc1b4.
    - 27 מהכשלים נמצאים גם ברשימה של dev.
    - הכשל השונה, `plain_text_book_off_main_isolate_test`, עבר 3 מתוך 3 ריצות חוזרות גם בענף וגם ב-dev. כלומר הוא נכשל רק תחת עומס.
    - הכשל של dev שלא הופיע בענף (`plugin_bridge_adapter_test`, ‏feedback.report) עבר בשני הצדדים בריצת הבדיקות הקשורות.
  - 17 קובצי הבדיקה שמייבאים את שלושת הקבצים: בענף ‏815 עברו, 3 דולגו, 1 נכשל; ב-dev ‏0cb9cc1b4 אותו דבר. הכשל הוא אותה בדיקת root.
  - בדיקת מוטציה בשירות ההורדה:
    - הענפים של 416 ושל ניקוי הקובץ החלקי נתפסים (2 ו-3 בדיקות נכשלות).
    - המחיקה בתוך `_verifyDownloadedLength` היא מוטציה שקולה: כשהבדיקה זורקת, ה-catch קורא ל-`_discardUnsafePartial`, ושם נמחקים אותו קובץ ואותו קובץ resume. כך היה גם לפני ההעברה.
  - נוספה בדיקה (4b151b8d4): בדיקת הטקסט של מסיר ההתקנה דורשת עכשיו גם ש-`performLibraryMove` יקרא ל-`_saveMovedLocationSettings`. בלי זה היא הייתה עוברת גם אם הקריאה נמחקה. היא נכשלת כשמוחקים את הקריאה.
  - merge-tree מול dev ‏ca66bd5a2: נקי. מול 77 ה-PR הפתוחים ומול 35 ענפי refactor ו-perf שלנו: אין התנגשות חדשה.
  - analyze ו-format נקיים. הפלט של ui_lint זהה ל-dev, ו-baseline.json לא השתנה.

## מה לא נעשה
- `paginateAllTokens`, `initPluginHost` ועצי הווידג'טים: מאותן סיבות של func32.
- מתודות ארוכות בקבצים ש-PR פתוח או יחידה פתוחה נוגעים בהם (find_ref: speed38; plugin_database_service: split35; plugin_bridge_adapter, text_book_bloc, indexing_repository: PR פתוחים).
- מתודות ארוכות נוספות שאין עליהן PR, לסבב הבא: `buildDafPrintPdf` ‏(194), `_fitPageBudgets` ‏(191), `PluginBridgeHandler._dispatchRpc` ‏(164), `DatabaseGenerator.createAndProcessBook` ‏(164), `_readPage` ‏(163) ב-personal_notes_search_sql.
- את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה. השינויים הם בהעברת הספרייה (רק הסדר הפנימי של הקוד), בהורדת קבצים של תוספים ובחילוץ zstd של תוספים.

<!-- SUITE -->
