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

- בדיקה דיפרנציאלית (QA עצמאי): אותו אוסף של 9,403 קלטים הורץ על הענף ועל הבסיס refactor/round-0101 — תוכנית הצהרתית תקינה עם data.map ו-library.resolveBooks, ופרופיל קטלוג תקין, וכל שינוי בודד (מחיקת מפתח או החלפת ערך בכל אחד מ-13 ערכים שגויים) בכל נתיב, ועוד 4,000 שינויים כפולים ומשולשים אקראיים לכל אחד. הפלט (קוד השגיאה וההודעה, או הצלחה) זהה שורה בשורה; 588 מהם תוכניות שמתקמפלות בהצלחה.
- בדיקות ישירות של שלושת הקבצים (8 קבצי בדיקה, כולל zip_extractor_service_test ו-semantic_catalog_panel_test), ‏`flutter test -j 2`:
  - ענף: ‏+164, 0 כישלונות
  - round-0101: ‏+164, 0 כישלונות
- ‏test/plugins, ‏test/semantic_search, ‏test/utils/file, ‏`flutter test -j 4`:
  - ענף: ‏+7832 ~72 -2
  - round-0101: ‏+7832 ~72 -2
  - שני הכישלונות זהים בשניהם, בדיקות הרשאות קבצים שנכשלות רק כ-root ‏(plugin_bridge_adapter_test "כשל באמצע הכתיבה", ‏semantic_models_test "מחיקה שנכשלה באמצע").
- split_check ‏(round-0101 מול הענף): שמות ברמת הקובץ 8 → 8; השורות שחסרות הן רק השורות שהפכו לקריאה למתודה החדשה והפונקציה המקומית `file` שהפכה ל-`_catalogFile`.
- ‏`dart analyze` על שלושת הקבצים: אין בעיות. ‏`dart format --set-exit-if-changed`: 0 שינויים. ‏`ui_lint --check`: 0 חדשות, ‏baseline.json לא השתנה.
- קונפליקטים: merge-tree מול dev ‏1c6c0fe91 נקי. מול 79 ה-PR הפתוחים אין התנגשות חדשה; חמישה PR ישנים (#756, ‏#2487, ‏#3925, ‏#5515, ‏#6540) נוגעים בקבצים האלה אבל מתנגשים כבר עם dev באותם קבצים.

<!-- SUITE -->
