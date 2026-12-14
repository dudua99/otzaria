## מה השתנה
קובץ אחד: `test/search/external_results_position_test.dart` — חוזקה בדיקה אחת (החלפת assertion אחד). לא הוסרה אף בדיקה ולא שונה קוד מחוץ ל-`test/`.

נבדקו בתיקיית `test/search` הבדיקות החשודות כריקות או חלשות (בלי assertion, `isNotNull`/`findsWidgets` בלבד). כל השאר נשארו כפי שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת מספיק כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 613eca418 | test/search/external_results_position_test.dart:161 — בלי ספק חיצוני פעיל הפקד מסתיר את עצמו | `ExternalResultsPositionControl` (lib/search/view/full_text_settings_widgets.dart) — מקום אחד: סרגל החיפוש במסך החיפוש המלא (lib/search/view/tantivy_full_text_search.dart) | `expect(find.byType(SizedBox), findsWidgets)` מתקיים בכל עץ ווידג'טים (גם MaterialApp מכיל SizedBox) ולכן לא מוכיח שהפקד מוסתר | אין | חוזקה: נבדק ש-`tester.getSize(find.byType(ExternalResultsPositionControl))` הוא `Size.zero`. מוטציה: `SizedBox.shrink()` הוחלף ב-`SizedBox(width: 10, height: 10)` — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות
- `test/search/external_results_position_test.dart`: 5 עוברות, 0 נכשלות, 0 דולגו — בענף ובבסיס (מספר הבדיקות לא השתנה).
- כל `test/search` בענף: 1598 עברו, 4 דולגו, 0 נכשלו.
- כיסוי: לא נמדד בנפרד — השינוי רק מחזק assertion ואינו מסיר הרצה של קוד.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- ההבדל מול dev: קובץ בדיקה אחד תחת `test/`.

<!-- SUITE -->
