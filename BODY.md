## מה השתנה

הסרת כפילות (1). קבצים: test/tools/gematria/gematria_search_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | gematria_search_test.dart:6, 'Gematria path extraction keeps chapter in Tanach results' | GimatriaSearch.extractPathFromTocEntries — ראו 'קוד מת' | תת-קבוצה של הבדיקה שבשורה 32 ושל בדיקות gematria_shared_regexp | gematria_search_test.dart:32, 'keeps nested TOC hierarchy' | הוסרה. מוטציה: `current = null` ב-_TocPaths._formatPath — הבדיקה הנשארת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

`GimatriaSearch.extractPathFromTocEntries` אין לה קורא בקוד הייצור; היא קיימת רק לבדיקות (השימוש האמיתי: `_TocPaths` ב-gematria_search.dart:351). לא שונה כאן.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 4 → 3.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.

<!-- SUITE -->
