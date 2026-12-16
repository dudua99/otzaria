## מה השתנה
בקובץ `test/search/script_boundaries_integration_test.dart` חוזקה בדיקה אחת (קומיט 7875acdb1). לא נמחקו בדיקות.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 7875acdb1 | `script_boundaries_integration_test.dart:34` "בחירה החוצה sup נשארת מעוגנת דרך מפת המקור" | `mapPersonalNoteSourceSelection`, `computeAnchorForSelection` ו-`locateAnchor` ב-`lib/personal_notes/utils/` (יצירת הערה אישית על טקסט מסומן) | בדקה רק `isNotNull` על הבחירה, על העוגן ועל תוצאת `locateAnchor` — עוגן שזז בתו אחד או שאינו מכסה את כל השורה היה עובר | אין | חוזקה: נבדקים הטקסט וההיסט של הבחירה, וגבולות העוגן ושל `locateAnchor` (0 עד אורך השורה הגולמית, כולל תג ה-sup). מוטציה: `start: p.rawIndex[matchStart] + 1` ב-`note_anchor_utils.dart:559` — הבדיקה הישנה עוברת, החדשה נופלת (`Expected: [0, 27] Actual: [1, 27]`) |

## בדיקות
- `test/search` (כל התיקייה) על הענף: 1606 עברו, 4 דולגו, 0 נכשלו. על הבסיס: 1606 עברו, 4 דולגו, 0 נכשלו — אותן ספירות (רק בדיקה שחוזקה, לא נמחקה).
- המוטציה שבטבלה שוחזרה: הבדיקה הישנה עוברת, החדשה נופלת; בלי מוטציה הקובץ כולו עובר (14/14).
- כיסוי (`--coverage test/search`): אין שורת lib שכוסתה בבסיס ולא בענף.
- `dart analyze` נקי; `dart format --set-exit-if-changed` על הקובץ — ללא שינוי.
- שינוי רק ב-`test/`; הענף מתמזג נקי ב-dev העדכני.

<!-- SUITE -->
