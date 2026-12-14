## מה השתנה
קובץ אחד: `test/find_ref/find_ref_line_level_test.dart` — חוזקו 2 בדיקות (הוספת שורת `expect` אחת לכל אחת). לא הוסרה אף בדיקה ולא שונה קוד מחוץ ל-`test/`.

נבדקו בתיקייה `test/find_ref` (ובנוסף חלק מתיקיות החיפוש) הבדיקות החשודות כריקות או חלשות: בדיקות בלי assertion, בדיקות עם `isNotNull`/`findsWidgets` בלבד, ובדיקות של `.every(...)` שעוברות גם על רשימה ריקה. כל השאר נשארו כפי שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת מספיק כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 2e84c1206 | test/find_ref/find_ref_line_level_test.dart:215 — רכיב יחיד ("ישעיהו לב") נשאר ברמת TOC | `FindRefRepository.findRefs` — קוראים: מסלול החיפוש של find_ref בכל הפעלה (lib/find_ref/repository/find_ref_repository.dart) | `expect(results.every((r) => !r.isSourceLine), isTrue)` עובר גם כש-results ריקה | אין | חוזקה: נוסף `expect(results, isNotEmpty)`. מוטציה: `findRefs` מחזיר `[]` עבור "ישעיהו לב" — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | 2e84c1206 | test/find_ref/find_ref_line_level_test.dart:318 — מסד בלי מפתחות חלקיים נשאר ברמת ה-TOC | אותו קוד | אותה בעיה: שורת ה-`every` היחידה עוברת על רשימה ריקה, והשם מבטיח "נשאר ברמת TOC" | אין | חוזקה באותו אופן. מוטציה: `findRefs` מחזיר `[]` עבור "טור שט ג" — הישנה עוברת (הבדיקה הזו עצמה), החדשה נכשלת |

## בדיקות
- `test/find_ref/find_ref_line_level_test.dart`: 22 עוברות, 0 נכשלות, 0 דולגו — בענף ובבסיס (מספר הבדיקות לא השתנה).
- כל `test/find_ref` בענף: 1242 עברו, 6 דולגו, 0 נכשלו.
- כיסוי: לא נמדד בנפרד — השינוי רק מוסיף assertions ואינו מסיר הרצה של קוד.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- ההבדל מול dev: קובץ בדיקה אחד תחת `test/`.

<!-- SUITE -->
