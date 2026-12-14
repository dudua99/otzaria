## מה השתנה
קובץ אחד: `test/attached_libraries/attached_library_security_test.dart`. שש הצהרות חלשות בבדיקות האבטחה של ספריות מצורפות חוזקו; לא הוסרה אף בדיקה ואין שינוי בקוד האפליקציה. שאר הקבצים ברמה העליונה של `test/attached_libraries/` (14 קבצים) נסקרו ונשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0662699dc | `attached_library_security_test.dart:314` — 'טבלאות תוסף במסד — העץ נבנה ואין שום התקנה' | `DatabaseLibraryProvider.buildLibraryCatalog` (עץ הספרייה עם המסדים המצורפים) ו-`LibraryProviderManager.getBookText` (פתיחת ספר) | השם מבטיח שהמסד נקרא כרגיל ושלא קורה דבר עם טבלאות התוסף, אבל הבדיקה הצהירה רק `expect(root, isNotNull)` ו-`expect(await readText(library), isNotNull)` | `attached_library_probe_test.dart:110` (בודק רק את זיהוי המסד, לא את העץ) | חוזקה: בדיוק 2 ספרים של המסד בעץ; טקסט הספר מכיל "שורה ב"; טבלאות `plugin_installation` / `plugin_script` נשארות במסד כמו שהן. מוטציה: `rows: rows.books` → `rows.books.take(1).toList()` ב-`database_library_provider.dart` — הגרסה הישנה עוברת, החדשה נכשלת |
| 2 | 0662699dc | `attached_library_security_test.dart:198, 308, 405, 414, 487` — `expect(await readText(library), isNotNull)` (5 מקומות) | כנ"ל | טקסט הספר ידוע במדויק מהמסד לבדיקה; טקסט ריק או שגוי היה עובר | — | הוחלף ב-`contains('שורה ב')`. מוטציה: `getBookText` מחזיר `''` — בגרסה הישנה נכשלות 2 בדיקות (בגלל הצהרות אחרות בהן), בחדשה 5: נוספו 'VIEW שקורא לפונקציה לא-תמימה נחסם', 'VIEW בשם טבלה מוכרת אינו נקרא' ו-'טבלאות תוסף במסד' |

## בדיקות
- `test/attached_libraries/` (כולל update/): בסיס (dev) 481 עברו, 13 דולגו, 0 נכשלו; ענף 481 עברו, 13 דולגו, 0 נכשלו (אין הסרות).
- הקובץ ששונה: 13 עברו; עובר גם כשמריצים אותו על dev העדכני.
- כיסוי (lcov, הגרסה הישנה מול החדשה של הקובץ על אותו lib): 2550 שורות מכוסות בשניהם, אף שורה לא אבדה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים. השינוי ב-`test/` בלבד; מיזוג מול dev נקי.

<!-- SUITE -->
