## מה השתנה
בקובץ `test/tzurat_hadaf/daf_source_coverage_resolver_test.dart` חוזקה בדיקה אחת. לא הוסרה ולא נוספה אף בדיקה.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת מספיק כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | eea19075e | `daf_source_coverage_resolver_test.dart:364`, a repository retired between content and protection reads never permits output | `resolveDafSourceProtection` (`lib/tzurat_hadaf/repository/daf_source_coverage.dart:104`). אין לה קורא בקוד הייצור (`git grep` ב-lib מוצא רק את ההגדרה); בפועל האימות עובר דרך `DafOutputPolicy.verifySource`. ראו "קוד מת" | `throwsA(anything)` מתקבל מכל שגיאה, גם מכשל שאינו קשור לשחרור המסד | אין | חוזקה: נדרשת `StateError` שההודעה שלה מכילה `was released` (השגיאה של מסד שהוחלף, `database.dart`). מוטציה: זריקת `StateError` אחרת לפני קריאת טבלאות ההגנה — הבדיקה הישנה עוברת, החדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)
- `resolveDafSourceProtection` ב-`lib/tzurat_hadaf/repository/daf_source_coverage.dart:104`: אין לה קורא ב-`lib/`. הקוראים של `DafOutputPolicy` (`talmud_daf_locator.dart`, `talmud_daf_strategy.dart`, `daf_source_coverage.dart:343`) מעבירים `resolve` אופציונלי או לא מעבירים כלום, ואז `DafOutputPolicy` מאמת בעצמו (`_verifyDafSource` + `_readTables`). הפונקציה נבדקת רק בקובץ הזה. האם להשאיר אותה (ואת הבדיקות שלה) או להסיר — להחלטת המתחזקים.

## בדיקות
- הקובץ: 12 בדיקות בבסיס ו-12 בענף, כולן עוברות.
- התיקייה `test/tzurat_hadaf` כולה (`flutter test -j 1`) על dev ‏46dd7454f: ‏165 עברו, 3 דולגו, 0 נכשלו; אותה תיקייה עם הקובץ מהענף: 165 עברו, 3 דולגו, 0 נכשלו.
- מוטציה (נבדקה מחדש): `throw StateError('MUTATION unrelated failure')` לפני `readFreshBookProtectionTables` — הגרסה הישנה של הבדיקה עוברת, החדשה נכשלת (`Expected: throws <StateError> with message: contains 'was released'`).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- ההבדל מול dev הוא קובץ בדיקה אחד בלבד, בלי שינוי ב-lib. `git merge-tree` מול dev נקי.

<!-- SUITE -->
