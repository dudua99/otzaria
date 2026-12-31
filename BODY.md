## ארגון קוד: שלוש מתודות ארוכות מחולקות למתודות פרטיות עם שם (func32)

### מה נעשה
מתוך עשר המתודות הארוכות ביותר תחת `lib` שאף PR פתוח לא נוגע בהן (נספרו עם ה-analyzer: מתודות, פונקציות ובנאים, לא רק `build`), חולקו שלוש שבהן יש קטעים סגורים שלא משתפים מצב עם שאר המתודה. העברה בלבד: אותו סדר פעולות, אותן הודעות שגיאה, אותה התנהגות. commit אחד לכל מתודה.

| קובץ | מתודה | שורות לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| `lib/utils/file/cfb_reader.dart` | `CfbFile.parse` | 241 | 184 | `_readDirectorySlots`, `_rootChildrenInOrder` |
| `lib/plugins/services/plugin_packager.dart` | `PluginPackager.packDirectory` | 256 | 176 | `_readManifest`, `_validate`, `_skipDirs`, `_isMetadataDir`, `_isMetadataFile` |
| `lib/plugins/services/plugin_book_correction_service.dart` | `PluginBookCorrectionService.submit` | 212 | 165 | `_loadMatchingSources`, `_selectionStart`, `_mappedCorrection` |

כל המתודות החדשות הן `static` ומקבלות את מה שהן צריכות כפרמטרים. אין שם ציבורי חדש ואין שם ציבורי שנעלם.

### מה לא נעשה, ולמה
- `paginateAllTokens` (568 שורות): הפונקציות הפנימיות משנות משתנים מקומיים משותפים. הוצאתן החוצה דורשת מחלקת מצב חדשה, כלומר רק הזזה של המורכבות.
- `PluginWebViewHost.initPluginHost` (358): רובה callbacks שנמסרים לגשר התוסף. שינוי שם דורש בדיקה דרך מה שנרשם בפועל (#8548), והסיכון גדול מהרווח.
- `DesignSettingsTab.build`, `_OtzariaSearchFieldState._buildField`, `_CategoryBooksGridState.build`, `buildTabContextMenuEntries`: עץ וידג'טים אחד או רשימת פריטים אחת. חלוקה הייתה רק העברה.
- `_PdfScrollbarState.build`: יחידת המהירות של PDF עובדת כרגע על `lib/pdf_book`.

## בדיקות
- `flutter analyze` על כל הפרויקט: אין בעיות. `dart format --set-exit-if-changed` על שלושת הקבצים: נקי. `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות, ה-baseline לא השתנה.
- `scripts/split_check.py upstream/dev HEAD`: מספר השמות ברמה העליונה 9 → 9, אף שם לא נעלם. כל השורות שמסומנות MISSING מוסברות: `skipDirs`/`isMetadataDir`/`isMetadataFile` קיבלו קו תחתון כחברי מחלקה פרטיים, `correction = …` הפך ל-`return …` בתוך `_mappedCorrection`, והערות `//` הפכו להערות תיעוד `///`.
- בדיקות קשורות על הענף: `test/utils/file` ‏1427 עברו, 42 דולגו. בדיקות האורז (packager, packager_cli, extended_validator_startup) ‏143 עברו. בדיקות התיקון מתוסף (service, html, bridge api, end-to-end) ‏94 עברו.
- כל חבילת הבדיקות (`flutter test -j 2`): בענף 42,252 עברו, 450 דולגו, 27 נכשלו. ב-dev ‏7c7efc06c אותם 27 כשלים בדיוק (הרשאות כשרצים כ-root בקונטיינר, סקריפטי שחרור). ההרצה על dev נקטעה ב-9 הבדיקות האחרונות בגלל הפעלה מחדש של הקונטיינר. קובץ אחד שנכשל בטעינה רק ב-dev (`pdf_page_keys_test`) עבר בהרצה נפרדת (35/35).
- בדיקת QA בלתי תלויה: `test/utils/file` + `test/plugins` (406 קבצים, `-j 2`): בענף 6,940 עברו, 59 דולגו, 1 נכשל; ב-dev ‏7c7efc06c בדיוק אותם מספרים ואותו כשל (`plugin_bridge_adapter_test`: "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים", הרשאות root בקונטיינר).
- בדיקה דיפרנציאלית של QA (לא נכנסת ל-PR): כל מסלולי השגיאה שהוזזו (manifest חסר, JSON שבור, JSON שאינו אובייקט, מבנה שגוי, ולידציה בסיסית חוסמת, תמונת מקור לא רציפה, מקור שהשתנה, טווח שגוי, טקסט שלא נמצא, מופע כפול, HTML, כמה פסקאות, ירידת שורה, שורה ארוכה), אריזה של עץ עם כל סוגי קבצי ותיקיות המטא-דאטה ו-`.otzignore` עם `!`, ו-4,000 קבצי CFB משובשים בכוונה (491 תוצאות שונות, כולל 242 חריגות "קובץ פגום"): הפלט זהה בתו ב-dev ובענף.

<!-- SUITE -->

## חפיפה עם PRs פתוחים
אף אחד מ-73 ה-PRs הפתוחים לא נוגע בשלושת הקבצים (נבדק לפי ה-diff של כל ענף), ואף ענף אחר של הסבב הזה לא נוגע בהם. ה-merge-tree מול dev נקי.
