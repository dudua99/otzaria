## מה השתנה
בקובץ `test/semantic_search/semantic_release_locator_shared_listing_test.dart` חוזקה בדיקה אחת (ללא שינוי בקוד היישום). נקראו במלואן כל 16 הבדיקות בקובץ והושוו לבדיקות של אותו קוד ב-`test/semantic_search/semantic_release_locator_test.dart`: 15 נשארו כפי שהן, אחת חוזקה, אף אחת לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 2f8df97c3 | semantic_release_locator_shared_listing_test.dart:268 — "שרשרת deltas: תגי הספרייה מהרשימה השמורה, בלי סריקת releases" | `SemanticVectorsReleaseLocator.findDeltaChain` — זריעת סריקת התגים מהרשימה השמורה (`scanned = [...?cached]`, semantic_release_locator.dart:129). משתמש יחיד: `SemanticSearchRepository` (semantic_search_repository.dart:1643) | ה-delta אל v31 לא היה ברשימה ולא פורסם (404 בדף), ולכן `findDeltaChain` החזיר `null` עוד לפני שחיפש תג ספרייה כלשהו — `tagOf` לא נקרא, והשם ("תגי הספרייה מהרשימה השמורה") לא נבדק. `expect(github.apiRequests, 0)` עבר גם כשהרשימה השמורה לא שימשה לתגים | אין: בדיקות השרשרת ב-semantic_release_locator_test.dart:810–926 רצות בלי רשימה שמורה | ה-delta אל v31 (מ-v30) נמצא עכשיו ברשימה השמורה עם digest תקין, ולכן השרשרת מחפשת את תג v30 — ממנה, בלי סריקת API; ה-delta אל v30 לא פורסם (404 בדף) — `null`, 0 בקשות API, ורשימת הבקשות המדויקת (הורדת המניפסט ו-HEAD לדף). מוטציה: `<dynamic>[...?cached]` → `<dynamic>[]` בשורה 129 — הבדיקה הישנה עוברת, החדשה נכשלת (`apiRequests` 1 במקום 0); שאר בדיקות התיקייה עוברות עם המוטציה |

שתי ההבטחות של הבדיקה הישנה נשמרו: delta שלא פורסם נבדק בדף שלו ולא ב-API (עכשיו עבור v30), והתוצאה `null` בלי בקשות API.

## בדיקות
- `test/semantic_search/` (כל התיקייה): בבסיס 700 עברו, 1 נכשלה; בענף 700 עברו, 1 נכשלה. הכישלון זהה בשניהם ואינו קשור: `semantic_models_test.dart` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות" נכשלת כשהבדיקות רצות כ-root (הרשאות קבצים).
- הקובץ ששונה: 16 עברו בבסיס ו-16 בענף.
- כיסוי (`--coverage` על `test/semantic_search/`, בסיס מול ענף): 0 שורות שכוסו בבסיס ולא בענף.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי.
- השינוי רק תחת `test/`.

<!-- SUITE -->
