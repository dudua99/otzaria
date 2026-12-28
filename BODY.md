## widgets/lists/

## מה השתנה
אין שינוי נטו. הבדיקה היחידה שהוסרה בקבוצה הזו (`test/widgets/lists/items_list_view_test.dart:245` «groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח») הוחזרה, כי היא אינה כפילות.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה הוחזרה | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `36c618ddb` ← `e7d826fd6` | `test/widgets/lists/items_list_view_test.dart:245` — «groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח» | `ItemsListView._buildDisplayRows` (`lib/widgets/lists/items_list_view.dart:286`); קיבוץ בחלוניות הסימניות (`bookmark_screen.dart:510`) וההיסטוריה (`history_screen.dart:444`) | זו הבדיקה היחידה שמעבירה `groupKeyBuilder` בלי `groupTitleBuilder` (פרמטר אופציונלי). «groupTitleBuilder שמחזיר null לא מציג כותרת» (`:279`) מעבירה בונה כותרות שמחזיר null — מסלול אחר בשורה 304 | אין | הוחזרה. מוטציה: ב-`items_list_view.dart:304` ‏`groupTitleBuilder?.call` ← `groupTitleBuilder!.call` (קריסה כשאין בונה כותרות) — רק הבדיקה שהוסרה נכשלת; `test/widgets/lists`, `test/bookmarks` ו-`test/history` בלי הבדיקה — 495 עוברות |

## בדיקות
- `items_list_view_test.dart` בראש הענף (`e7d826fd6`): 33 עוברות, 0 נכשלות — כמו ב-upstream/dev ‏`6e2933a3e`.
- `git diff --stat upstream/dev...test/audit-ta3e`: ריק.

<!-- SUITE -->
