## מה השתנה
בקובץ `test/pdf_book/pdf_search_in_book_routing_test.dart` חוזקה בדיקה אחת. לא הוסרה ולא נוספה אף בדיקה, ולא שונה קוד מחוץ ל-`test/`.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת מספיק כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | a07c0df37 | pdf_search_in_book_routing_test.dart:722, "אפשרות פר-מילה מעבירה למסלול המנוע" | `inBookSearchRequest` (lib/search/in_book_search_settings.dart) — בונה את בקשת המנוע לחיפוש בתוך ספר PDF; נקראת מ-lib/pdf_book/view/pdf_search_screen.dart | `expect(repository.requests, isNotEmpty)` בודק רק שהחיפוש הגיע למנוע, לא שאפשרויות המילה שהוגדרו נשלחו בבקשה | "ברירות מחדל ומפות המילים נשמרות בטאב PDF ובחלונית משוחזרת" (שורה 200) בודקת את אותו שדה, אבל כשהאפשרויות מגיעות מהגדרות הטאב השמורות; הבדיקה הזו מכסה את הכניסה דרך `initialSearchOptions` | חוזקה: `requests.last.searchOptions` שווה למפה שהוגדרה. מוטציה: ב-in_book_search_settings.dart `searchOptions: parameters.searchOptions` ← `searchOptions: const {}` — הגרסה הישנה עוברת, החדשה נכשלת |

## בדיקות
- הקובץ: בסיס 27 עברו / ענף 27 עברו, 0 נכשלו, 0 דולגו (מנוע החיפוש זמין, כך שהבדיקה לא דולגה).
- כל `test/pdf_book/`: dev הנוכחי 1280 עברו; ענף 1279 עברו; 0 נכשלו בשניהם. ההפרש נובע מבדיקות חדשות שנוספו ל-dev אחרי נקודת הפיצול, לא מהשינוי הזה (מיזוג עם dev נקי).
- לא הוסרה בדיקה, ולכן הכיסוי לא השתנה.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים.

<!-- SUITE -->
