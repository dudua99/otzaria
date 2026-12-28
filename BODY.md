## widgets/lists/

## מה השתנה
אין שינוי נטו. הבדיקה היחידה שהוסרה (`test/widgets/lists/items_list_view_test.dart:245` «groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח») הוחזרה אחרי בדיקה בלתי תלויה, כי היא היחידה שמפעילה את `groupKeyBuilder` בלי `groupTitleBuilder` (מוטציה ב-`lib/widgets/lists/items_list_view.dart:304`: ‏`groupTitleBuilder?.call` ← `groupTitleBuilder!.call` נתפסת רק בה).

## בדיקות
- `items_list_view_test.dart` בראש הענף (`e7d826fd6`): 33 עוברות, 0 נכשלות — כמו ב-upstream/dev ‏`6e2933a3e`.
- `git diff --stat upstream/dev...test/audit-ta3e`: ריק.

<!-- SUITE -->
