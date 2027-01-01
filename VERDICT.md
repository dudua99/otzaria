READY
ענף: refactor/func36 @ 3d91531505 (על upstream/dev 0cb9cc1b4), שלושה commits, אחד לכל מתודה:
- e403df0282 performLibraryMove ‏325→281: ‏_saveMovedLocationSettings, ‏_deleteOldLocationAfterMove (+ עדכון בדיקה שקוראת את המקור כטקסט)
- d7e16953e9 PluginFileDownloadService._downloadToPathOnce ‏193→156: ‏_finishUnsatisfiedRange, ‏_verifyDownloadedLength, ‏_discardUnsafePartial
- 3d91531505 PluginFsService.extractZstd ‏167→148: ‏_deleteSourceIfUnchanged
העברה בלבד. אין שם ציבורי חדש, אף שם לא נעלם. כל commit עומד לבדו (analyze נקי, הבדיקות שלו עוברות), כך שאפשר להשאיר אחד מהם בחוץ.
split_check: ‏MISSING code 10, כולן מוסברות ב-BODY (שני איחודי שורות של dart format, sourceDeleted→return true, vectors.from→פרמטר, מחרוזת בבדיקה). NAMES ‏32→34, אף שם לא נעלם.
flutter analyze על כל הפרויקט: נקי. dart format נקי. ui_lint: פלט זהה ל-dev, ו-baseline.json לא השתנה.
בדיקות קשורות, ענף = dev: ‏98/98; ‏+511 ~3 -1; ‏+581 ~1 -1. הכשל זהה בשני הצדדים: plugin_bridge_adapter_test, "כשל באמצע הכתיבה", ריצה כ-root.
בדיקת מוטציה ב-_deleteSourceIfUnchanged: 2 בדיקות zstd נכשלות, כלומר הבדיקות עוברות דרך הקוד שהועבר.
החבילה המלאה: dev ‏+42321 ~452 -28. הענף נעצר אחרי 37,926 בדיקות בגלל הריגת תהליך על חוסר זיכרון (שתי ריצות במקביל): ‏~452 -27, וכל 27 הכשלים נמצאים ברשימה של dev. ה-QA צריך להריץ את החבילה המלאה של הענף עד הסוף.
merge-tree: אין אף התנגשות חדשה מול 79 ה-PR הפתוחים, ולא מול func35, split33, split34, split35 וענפי ה-speed.
Xvfb: לא הורץ, כי אף מסך לא השתנה (כמו ב-func35).
בסיס: func35 עדיין לא הסתיים. לא נגעתי באף מתודה מהרשימות של func32 ו-func35.
כותרת PR מוצעת: ארגון: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func36)
