בדיקות attached_libraries: חיזוק הצהרות חלשות בבדיקות האבטחה

## מה נבדק
`test/attached_libraries/*.dart` — 14 קבצים נסקרו (הקבצים בתת-תיקייה update/ בבאצ' נפרד). קובץ אחד שונה: attached_library_security_test.dart — 6 הצהרות חלשות חוזקו; שאר הקבצים KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0662699dc | attached_library_security_test.dart:314 — טבלאות תוסף במסד — העץ נבנה ואין שום התקנה | `DatabaseLibraryProvider.buildLibraryCatalog` (קטלוג המסדים המצורפים) ו-`LibraryProviderManager.getBookText` | השם מבטיח "אין התקנה", אך הצהירה רק `expect(root, isNotNull)` ו-`expect(await readText(library), isNotNull)` | attached_library_probe_test.dart:~110 "טבלאות תוסף אינן משפיעות על הבדיקה" (בדיקת ה-probe בלבד, לא הקטלוג) | נוספו: בדיוק 2 ספרים של המסד בקטלוג; הטקסט מכיל "שורה ב"; טבלאות plugin_installation / plugin_script נשארות במסד הקריאה-בלבד. מוטציה 1: `rows: rows.books` → `rows.books.take(1).toList()` ב-database_library_provider.dart — הישנה עוברת (1/1), החדשה נכשלת (Expected length 2) |
| 2 | 0662699dc | attached_library_security_test.dart:198,308,405,414,487 — `expect(await readText(library), isNotNull)` (5 מקומות) | כנ"ל | טקסט הספר ידוע במדויק מה-fixture; מחרוזת ריקה/שגויה היתה עוברת | — | הוחלף ב-`contains('שורה ב')`. מוטציה 2: `LibraryProviderManager.getBookText` מחזיר `''` במקום קריאה לספק — כל הישנות עוברות (13/13), בחדשות נכשלת לפחות אחת |

המוטציות הורצו על עותק עבודה של lib בענף זמני והוחזרו (`git checkout lib`); אף שינוי ב-lib אינו ב-diff.

## בדיקות
- `test/attached_libraries/*.dart`: בסיס 291 עברו / 0 נכשלו; ענף 291 / 0 / 0 (אין הסרות).
- כיסוי: אף שורה מכוסה בבסיס שאינה מכוסה בענף.
- analyze נקי, format נקי, ה-diff רק test/.

<!-- SUITE -->
