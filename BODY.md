## מה השתנה
בקובץ `test/tzurat_hadaf/daf_source_coverage_resolver_test.dart` חוזקו בדיקות חלשות. לא הוסרה ולא נוספה אף בדיקה; כל הבדיקות הקיימות נשארו.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת מספיק כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | eea19075e | a repository retired between content and protection reads never permits output | resolveDafSourceProtection — מאמת הגנת מקור בדף תצורת הדף | `throwsA(anything)` מתקבל מכל שגיאה, גם מכשל לא קשור | אין | חוזקה: נדרשת StateError עם 'was released'. מוטציה: זריקת StateError אחרת לפני קריאת הטבלאות — הישנה עוברת, החדשה נכשלת |

## בדיקות
- מספר הבדיקות בקובץ זהה בבסיס ובענף (12), כולם עוברים.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- ההבדל מול dev הוא קובץ בדיקה אחד בלבד, ללא שינוי ב-lib, והקובץ אינו ברשימת הקבצים של בקשות משיכה פתוחות.
- לא הורצה השוואת כיסוי כי לא הוסרה אף בדיקה.

<!-- SUITE -->
