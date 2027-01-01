## מה השתנה

ארגון קוד בלבד (func42): ארבע מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם שאומר מה הן עושות. העברה בלבד, באותו סדר, בלי שינוי התנהגות. commit אחד לכל מתודה, וכל commit עומד לבדו.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/plugins/declarative/compiler/declarative_program_compiler.dart | DeclarativeProgramCompiler.compile | 138 | 54 | ‏_requiredVersion, ‏_requiredTriggers, ‏_compileCommand, ‏_validatedOutputs |
| lib/plugins/declarative/compiler/declarative_program_compiler.dart | DeclarativeProgramCompiler._validateCommandArgs | 137 | 84 | ‏_validateMapArgs, ‏_validateResolveBooksArgs |
| lib/semantic_search/models/semantic_model_catalog.dart | SemanticCatalogProfile.parse | 139 | 71 | ‏_supportedQueryPackage, ‏_checkArtifactOrigin, ‏_catalogFile |
| lib/utils/file/zip_extractor_service.dart | ZipExtractorService.checkAndExtractZipIfNeeded | 124 | 76 | ‏_findZipFiles, ‏_extractZip, ‏_deleteZipIfAllowed |

- קומפיילר התוכניות של תוסף הצהרתי: בדיקת הגרסה, בדיקת ה-triggers, הקומפילציה של פקודה אחת ובדיקת ה-outputs יצאו למתודות. ב-switch של הארגומנטים, שני ה-case הארוכים (data.map, ‏library.resolveBooks) יצאו למתודות. אותן שגיאות באותו סדר.
- קטלוג המודלים של החיפוש הסמנטי: בדיקת חוזה המודל מחזירה את חבילת ה-int8; בדיקת כתובת ההורדה יצאה למתודה; הפונקציה המקומית file הפכה ל-‏_catalogFile.
- חילוץ ZIP: איסוף הקבצים, החילוץ עצמו ומחיקת ה-ZIP יצאו למתודות. ה-try/catch של החילוץ נשאר בקורא, והמחיקה עדיין לא מכשילה את החילוץ.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם. אין שינוי במסך ואין הגדרה חדשה.

אין issue. מתאים ל-PR המאוחד של ארגון הקוד (הבסיס הוא refactor/round-0101).

## בדיקות

- split_check ‏(refactor/round-0101 מול הענף): ‏MISSING code 12, כולן מוסברות: השורות שהפכו לקריאה למתודה (`final version = ...`, ‏`final triggers = ...`, ‏`final rawOutputs = ...`, ‏`CompiledDeclarativeCommand(` שנבנה עכשיו במתודה ומוחזר, ‏`_requiredMap(rawCommand, ...)` שהצטרף לשורה אחת), והפונקציה המקומית `file` וחמש הקריאות לה שהפכו ל-`_catalogFile`. שמות ברמת הקובץ 8 → 8. הפלט ב-SPLIT_CHECK.txt.
- בדיקות קשורות (test/plugins, ‏test/semantic_search ועוד 7 קבצים שמשתמשים בשלושת הקבצים, כולל zip_extractor_service_test ו-semantic_catalog_panel_test), ‏`flutter test -j 3`:
  - ענף: ‏+6572 ~30 -2
  - round-0101: ‏+6572 ~30 -2
  - שני הכישלונות זהים בשניהם, בדיקות הרשאות קבצים שנכשלות רק כ-root ‏(plugin_bridge_adapter_test "כשל באמצע הכתיבה", ‏semantic_models_test "מחיקה שנכשלה באמצע").
- ‏`flutter analyze` על כל הפרויקט: שגיאה אחת, והיא קיימת גם ב-dev: ‏test/tzurat_hadaf/daf_selection_actions_test.dart:275 ‏(`DafBookLayout.pairs`). ‏`dart format`: 0 שינויים. ‏ui_lint ‏--check: 0 חדשות, ו-baseline.json לא השתנה.
- קונפליקטים: merge-tree מול dev ‏1c6c0fe91 נקי. מול 71 ה-PR הפתוחים (לפי refs/pull/*/merge): אין התנגשות חדשה. חמישה PR ישנים (#756, ‏#2487, ‏#3925, ‏#5515, ‏#6540, בסיס מאוגוסט) נוגעים בקבצים האלה, אבל הם כבר מתנגשים עם dev באותם קבצים (add/add).
