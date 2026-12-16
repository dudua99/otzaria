## מה השתנה
בקובץ `test/tabs/models/searching_tab_test.dart` הוסרו שלוש בדיקות. כל אחת מהן בודקת בדיוק מה שבדיקה אחרת כבר בודקת, באותו מסלול קוד ובאותה מידה או יותר.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 4bdaf79cc | searching_tab_test.dart:61 `toJson/fromJson משחזר distance מיד ב-state של ה-Bloc, בלי תלות בעיבוד events` | `SearchingTab.fromJson` ב-lib/tabs/models/searching_tab.dart (שחזור טאבים, דרך `OpenedTab.fromJson` ב-lib/tabs/models/tab.dart) | שומרת distance=10 ובודקת את `searchBloc.state.configuration.distance` מיד אחרי fromJson. בדיקה מקבילה עושה בדיוק את זה עם distance=4, וגם קוראת את ה-state מיד בלי לחכות ל-events. | searching_tab_json_config_test.dart:82 `שאר קונפיגורציית החיפוש שורדת את השחזור` | הוסרה. מוטציה: ב-fromJson `distanceJson is int` → `false`. נופלות 4 בדיקות שנשארו, וביניהן המקבילה. |
| 2 | 4bdaf79cc | searching_tab_test.dart:82 `toJson/fromJson משחזר searchMode סינכרונית` | אותו `SearchingTab.fromJson` | בודקת רק ש-searchMode=fuzzy חוזר ב-state. המקבילה בודקת searchMode=exact באותו אופן. גם הבדיקה 'fromJson מצמצם מרחק מקורב ישן' משחזרת fuzzy ובודקת אותו. | searching_tab_json_config_test.dart:82, וגם searching_tab_test.dart 'fromJson מצמצם מרחק מקורב ישן לטווח שהמנוע מכבד' | הוסרה. מוטציה: ב-fromJson `SearchMode.values[searchModeIndex]` → `defaultConfig.searchMode`. שתי הבדיקות המקבילות נופלות. |
| 3 | 4bdaf79cc | searching_tab_test.dart:306 `titleNotifier מאותחל עם הכותרת ההתחלתית של הטאב` | הבנאי של `SearchingTab` (`titleNotifier = ValueNotifier(title)`) | בונה טאב ובודקת את `titleNotifier.value`. שתי בדיקות באותו קובץ עושות את אותו הדבר: אחת לכותרת מפורשת ואחת לכותרת נגזרת שמתקצרת. השנייה חזקה יותר, כי היא תופסת גם אתחול לפני הקיצור. | searching_tab_test.dart:44 `כותרת מפורשת ושאילתה שונה נשמרות בבנייה, שכפול ושחזור`, ו-'בנייה וחיפוש חדש מקצרים כותרת נגזרת ומשמרים רווחי שאילתה' | הוסרה. מוטציה: `ValueNotifier(title)` → `ValueNotifier("x")`. נופלות 3 בדיקות שנשארו ב-`test/tabs/models/`. |

כל הבדיקות שמגינות על התנהגויות אלה נשארו. אף אחת מהבדיקות שהוסרו לא נשאה תג issue.

## בדיקות
- `test/tabs/models/` כולה, Flutter 3.50.1: בבסיס (upstream/dev 7ebeda0f2) 281 עברו, 0 נכשלו, 0 דולגו. בענף: 278 עברו, 0 נכשלו, 0 דולגו. ההפרש הוא בדיוק שלוש הבדיקות שהוסרו.
- הוכחות ההסרה הורצו על `test/tabs/models/` ועל כל קובץ בדיקה אחר שמשתמש ב-`SearchingTab.fromJson` או ב-`titleNotifier`: search_dialog_test, word_match_mode_menu_test, search_dialog_long_query_test, tabs_bloc_test.
- כיסוי (`--coverage` על התיקייה): אף שורת lib שהייתה מכוסה בבסיס לא איבדה כיסוי בענף (5916 שורות מכוסות בבסיס וגם בענף).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/.

<!-- SUITE -->
