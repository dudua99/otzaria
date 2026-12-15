## מה השתנה
בדיקות `test/semantic_search/` ו-`test/search_feedback/`: חוזקו 3 בדיקות חלשות (בלי שינוי ב-lib ובלי הסרת בדיקות), בשני קבצים. בנוסף קומיט פורמט נפרד לקובץ search_feedback_concurrency_test.dart (ה-formatter משנה בו שורות שלא נגענו בהן).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 831cbe889 | search_feedback_concurrency_test.dart:75 "shared queue caps apply globally across writers" | `SearchFeedbackQueue._enforceCaps` (maxEvents) — search_feedback_queue.dart | `eventCount <= 4` עובר גם כשכל האירועים נמחקו | search_feedback_queue_test.dart:63 (כותב יחיד) | חוזקה: `inInclusiveRange(1, 4)`. מוטציה: `_enforceCaps` מוחק הכול (`eventCount > maxEvents - 100`) — הישנה עוברת, החדשה נכשלת |
| 2 | 78052c5fb | semantic_results_screen_test.dart:1586 "רשימה גדולה בונה רק כרטיסים הנראים במסך" | `SemanticResultCard` — semantic_search_results_screen.dart:970 | `rendered < 30` עובר גם על אפס כרטיסים | אין | חוזקה: `1..29`. מוטציה: הכרטיס מוחלף ב-`SizedBox.shrink()` — הישנה עוברת, החדשה נכשלת |
| 3 | 78052c5fb | semantic_results_screen_test.dart:1597 "חלונית desktop ברוחב 300 מציגה את הכרטיסים ללא גלישה" | אותו קוד | השם מבטיח שהכרטיסים מוצגים, אך נבדק רק `takeException() == null` | אין | חוזקה: נוסף `find.byType(SemanticResultCard) → findsWidgets`. אותה מוטציה |

## בדיקות
- `test/semantic_search` + `test/search_feedback`, ‏`flutter test -j 1` (בסיס = upstream/dev 1b20b6096): בסיס 828 עברו / 1 נכשלה; ענף 828 / 1 — אותם מספרים (לא הוסרו בדיקות). הכשלון הקיים ("מחיקה שנכשלה באמצע משאירה את סימן הבעלות" ב-semantic_models_test) קיים גם בבסיס.
- `dart analyze` נקי; הקבצים עוברים `dart format`; רק קבצי test/ שונו.

<!-- SUITE -->
