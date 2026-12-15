## מה השתנה

הסרת כפילות (3). קבצים: test/tools/dictionary/aramaic_dictionary_asset_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | aramaic_dictionary_asset_test.dart, 'אין מפתחות או פירושים ריקים…' | lib/tools/dictionary/dictionary_lookup_repository.dart | אותה בדיקה על אותו קובץ נכס | aramaic_all_dictionaries_test.dart:116 | הוסרה. מוטציה: ערך ריק ב-assets/dictionary.json — הנשארות נכשלות |
| 2 | ראו היסטוריית הענף | aramaic_dictionary_asset_test.dart, 'סוגריים מאוזנים בכל ערך…' | אותו קוד | אותה בדיקה | aramaic_all_dictionaries_test.dart:65 | הוסרה. מוטציה: הסרת ')' מערך — הנשארות נכשלות |
| 3 | ראו היסטוריית הענף | aramaic_dictionary_asset_test.dart, 'הטעינה והאינדקס של הקובץ המלא מהירים ואינם ריקים' | decodeAramaicIndex, dictionary_lookup_repository.dart:1036 | אותה מדידה | aramaic_all_dictionaries_test.dart:149 | הוסרה. מוטציה: השהיה של 5.5 שניות — הנשארת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 16 → 13.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.

<!-- SUITE -->
