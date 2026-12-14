## מה השתנה

בקובץ `test/library/bloc/library_navigation_keeps_search_test.dart` חוזקו שתי בדיקות ונוספה שלישית: הבדיקות כעת שולחות אירועים ל-`LibraryBloc` אמיתי במקום להעתיק ידנית את קריאת ה-`copyWith` של המטפלים. בבדיקת 18 קבצי הבדיקה של התיקייה, זו הבדיקה היחידה שנמצאה חלשה; כל השאר נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | e65be899d | library_navigation_keeps_search_test.dart:13 — NavigateUp/NavigateToCategory מאפסים תוצאות בלבד — השאילתה נשמרת | `LibraryBloc._onNavigateUp` / `_onNavigateToCategory` (lib/library/bloc/library_bloc.dart) — מסך הספרייה שולח את שני האירועים | הבדיקה בנתה `copyWith(searchQuery: null, ...)` בעצמה ובדקה אותו, בלי להריץ את המטפלים — שינוי במטפל לא היה מפיל אותה | library_refresh_keeps_search_test.dart:113 (NavigateToCategory בלבד; NavigateUp אינו נבדק שם) | חוזקה: שלוש בדיקות מול LibraryBloc אמיתי (NavigateToCategory, NavigateUp, UpdateSearchQuery ריק). מוטציה: ב-`_onNavigateUp` הוחלף `searchQuery: null` ב-`searchQuery: ''` — הבדיקה הישנה עוברת, החדשה נכשלת; אותה מוטציה ב-`_onNavigateToCategory` — הישנה עוברת, בדיקת NavigateToCategory החדשה נכשלת |

## בדיקות

- test/library/bloc: בסיס 118 עברו / 0 נכשלו / 0 דולגו; ענף 119 עברו / 0 נכשלו / 0 דולגו (ההפרש: בדיקה אחת שנוספה בפיצול הבדיקה הראשונה).
- כיסוי של `library_bloc.dart`: 430/483 שורות בבסיס ובענף.
- מיזוג מול upstream/dev נקי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- השינוי בקובץ בדיקות אחד תחת test/ בלבד.

<!-- SUITE -->
