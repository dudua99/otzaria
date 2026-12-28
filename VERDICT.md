NOT READY
QA ‏(T2, 28.12): ההסרה היחידה של הקבוצה הייתה שגויה והוחזרה בקומיט e7d826fd6 על test/audit-ta3e — הענף עכשיו ריק נטו מול upstream/dev 6e2933a3e.
הסיבה: items_list_view_test:245 היא הבדיקה היחידה של groupKeyBuilder בלי groupTitleBuilder. מוטציה groupTitleBuilder?.call ← groupTitleBuilder!.call ב-items_list_view.dart:304 נתפסת רק בה (495 בדיקות אחרות ב-widgets/lists, bookmarks, history עוברות). :279 מעבירה בונה שמחזיר null — מסלול אחר.
החלטה לרכז: אין מה להגיש מהקבוצה הזו — לא לכלול את test/audit-ta3e ב-PR המאוחד.
