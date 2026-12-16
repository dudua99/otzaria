## מה השתנה
שלושה קובצי בדיקה ב-`test/widgets/` (ללא שינוי בקוד היישום), שש בדיקות חוזקו, אף בדיקה לא הוסרה:
- `app_top_bar_overflow_test.dart` — בדיקה אחת.
- `work_status_overlay_test.dart` — בדיקה אחת.
- `font_dropdown_display_only_test.dart` — בדיקה אחת שרצה בארבעה סטטוסים.

בכל אחת השם הבטיח התנהגות שההנחות לא בדקו, והבדיקה עברה גם כשההתנהגות נשברה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 8ee9efd34 | app_top_bar_overflow_test.dart:243 "פריטי סיום ופריטי התחלה מקפלים כל צד בנפרד" | `AppTopBar` — `_AdaptiveTopBarLayout.performLayout` (התקציב של כל צד) ו-`AppTopBarFoldingRow`. 25 קריאות ב-lib (הסרגל העליון של המסכים) | בדקה רק שהפריטים הקריטיים (lc, tc) גלויים ובתוך הסרגל — לא מי קופל ומי נשאר | אין (שאר הבדיקות בקובץ משתמשות בצד אחד) | חוזקה: הנמוך שבהתחלה (ll) נשאר, שני הנמוכים שבסיום (tl, tl2) עוברים ל"עוד", כפתור "עוד" אחד. מוטציה: `maxTrailingWidth` בלי `- leadingSize.width` (צד הסיום מתעלם מצד ההתחלה) — הישנה עוברת, החדשה נכשלת |
| 2 | 3cc81bae2 | work_status_overlay_test.dart:451 "כשכל המשימות הוסרו ונוספה חדשה, overlay מוצג שוב" | `WorkStatusOverlay` (work_status_overlay.dart) ואיפוס `isDismissed` ב-`WorkStatusCubit.remove` (work_status_cubit.dart:154). ה-overlay מוצג ממסך הבית (main_window) | בדקה רק את מצב ה-cubit, לא שהכרטיס חזר למסך | :432 "משימה חדשה אחרי dismiss מחזירה את ה-overlay" — תרחיש אחר (משימה במזהה אחר, בלי שהרשימה התרוקנה) | חוזקה: גם הכותרת ולחצן "סגור" מוצגים. (הבדיקה היא היחידה שמכסה את האיפוס בשורה 154, ולכן נשארה.) מוטציה: `buildWhen: (previous, current) => previous.items.isNotEmpty` ב-BlocBuilder — הישנה וכל 21 האחרות עוברות, החדשה נכשלת |
| 3 | 57d4915e2 | font_dropdown_display_only_test.dart:215 "ייבוא שנכשל ($status): הבחירה לא משתנה" (×4) | `FontDropdownField._importFont` — `if (result.succeeded)` (font_dropdown_field.dart:54). בשימוש בהגדרות הטקסט (text_settings_tab.dart:724) ובצורת הדף (page_shape_settings_panel.dart:771) | התוצאה המדומה נבנתה בלי משפחות, ולכן הבחירה לא השתנתה גם בלי בדיקת הסטטוס (ה-`onChanged` מוגן גם ב-`families.isNotEmpty`) | אין | חוזקה: לתוצאה הכושלת יש משפחה ('X'), כך שרק הסטטוס מונע את הבחירה. מוטציה: `if (result.succeeded)` → `if (true)` — הישנות עוברות, ארבע החדשות נכשלות |

## בדיקות
- כל 80 קובצי הבדיקה ב-`test/widgets/` (בלי תת-התיקיות), `tool/flutter_test_in_ram.sh --coverage`: בסיס upstream/dev c9c41a09b — 908 עברו, 0 נכשלו; ענף — 908 עברו, 0 נכשלו.
- כיסוי (`coverage/lcov.info`): אף שורת lib שכוסתה בבסיס לא אבדה.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על שלושת הקבצים: נקי. שינוי רק תחת `test/`.
<!-- SUITE -->
