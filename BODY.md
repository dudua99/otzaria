## מה השתנה
`test/widgets/lists/items_list_view_test.dart`: חוזקה בדיקה אחת (ללא שינוי בקוד היישום). אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 8a77eb999 | :387 "ממיין פריטים לפי הקריטריון לפני הצגה" | `ItemsListView._getSortedEntries` — המיון לפי `itemSortComparator` (items_list_view.dart:161). בשימוש במסך הסימניות (bookmark_screen.dart:480, `itemSortComparator: byDate`); `ItemsListView` משמש גם את מסך ההיסטוריה | בדקה רק ששלושת הפריטים מוצגים (`findsOneWidget` לכל אחד), לא באיזה סדר — כלומר עברה גם בלי מיון | :422 "שומר את originalIndex אחרי מיון" — בודקת את האינדקס המקורי בלחיצה, שהוא 1 גם בלי מיון; גם היא לא תופסת מיון חסר | חוזקה: מיקום הפריטים על המסך (dy) בסדר המיון א < ב < ג, ולא בסדר הקלט (ג, א, ב). מוטציה: מחיקת `entries.sort(...)` — הישנה וכל הבדיקות שמייבאות את `items_list_view.dart` עוברות, החדשה נכשלת |

## בדיקות
- כל 15 קובצי הבדיקה ב-`test/widgets/lists/`, `tool/flutter_test_in_ram.sh --coverage`: בסיס upstream/dev c9c41a09b — 159 עברו, 0 נכשלו; ענף — 159 עברו, 0 נכשלו.
- כיסוי (`coverage/lcov.info`): אף שורת lib שכוסתה בבסיס לא אבדה.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי. שינוי רק תחת `test/`.
<!-- SUITE -->
