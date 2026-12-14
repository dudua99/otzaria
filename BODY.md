## מה השתנה
בקובץ `test/search/script_boundaries_integration_test.dart` חוזקה בדיקה אחת (הקומיט 7875acdb1). הבדיקה לא נמחקה.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 7875acdb1 | בחירה החוצה sup נשארת מעוגנת דרך מפת המקור | computeAnchorForSelection/locateAnchor ב-lib/personal_notes/utils/note_anchor_utils.dart (קוראים: הערות אישיות) | בדקה רק isNotNull על הבחירה, העוגן ו-locateAnchor — לא את הטקסט, ההיסט וגבולות העוגן | אין | חוזקה. מוטציה: start: p.rawIndex[matchStart] + 1 ב-note_anchor_utils.dart:559 — הבדיקה הישנה עוברת, החדשה נופלת |

## בדיקות
- הקובץ המשונה: עובר במלואו על הענף (כל הבדיקות בו ירוקות), ובמוטציה — הישן עובר והחדש נופל.
- `dart analyze` נקי; `dart format` על הקובץ — ללא שינוי.
- השוואת בסיס/ענף של כל התיקייה ודוח כיסוי לא הורצו בסבב הזה.

<!-- SUITE -->
