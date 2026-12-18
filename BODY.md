## מה השתנה
בקובץ `test/bookmarks/bookmark_group_test.dart` הוסרה בדיקה אחת שכפולה לשתי בדיקות אחרות באותו קובץ. לא נוספו בדיקות ולא שונה קוד מחוץ ל-`test/`.

נקראו במלואן כל הבדיקות בשלושה קבצים: `test/bookmarks/bookmark_group_test.dart` (17), `test/book_common/selection/selected_text_restore_stress_test.dart` (49, כולל מטריצת 16 צירופי הגדרות) ו-`test/divine_names/divine_name_markers_test.dart` (31). כל אחת הושוותה לבדיקות האחרות שמפעילות את אותו קוד.
- נשארו: 96.
- הוסרה, כי היא כפילות: 1.
- חוזקו או אוחדו: 0.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | c25a5268d | `test/bookmarks/bookmark_group_test.dart:225` 'findSimilarGroup מזהה קבוצה זהה' | `BookmarkBloc.findSimilarGroup` (`lib/bookmarks/bloc/bookmark_bloc.dart:326`). יש לו קורא אחד: `lib/bookmarks/view/save_group_bookmark_dialog.dart:78`, שבודק אם להחליף קבוצה קיימת בשמירה חוזרת. | הבדיקה שומרת קבוצה משותפת (בלי שולחן) עם שלושה ספרים, ומחפשת את אותם שלושה ספרים בהיקף ברירת המחדל. הבדיקה ב-:197 כבר מוצאת קבוצה משותפת עם אותם ספרים בדיוק. גם שם `scope.isVisible(null)` מחזיר true, ולכן זה אותו מסלול. בדיקת חפיפת הרוב ב-:233 בודקת את היקף ברירת המחדל עם קבוצה משותפת. | `bookmark_group_test.dart:197` 'findSimilarGroup מחפש רק בקבוצות השולחן והמשותפות'; `bookmark_group_test.dart:233` 'findSimilarGroup מזהה חפיפת רוב (ספר נוסף נפתח)' | הוסרה. ארבע מוטציות ב-`bookmark_bloc.dart`, וכל אחת מכשילה גם את הבדיקה שהוסרה וגם 3 מהבדיקות שנשארו: (א) `return best;` ← `return null;` (:340). (ב) דילוג על קבוצות משותפות, `workspaceId == null ‖` (:333). (ג) סף `overlap > 1.0` (:335). (ד) `overlap < bestOverlap` (:335). |

מספרי השורות בטבלה הם לפי הקובץ ב-dev.

## בדיקות
- `flutter test test/bookmarks/` (15 קבצים):
  - בבסיס (dev 1ac6201a7): 118 עברו, 0 נכשלו, 1 דולגה.
  - בענף: 117 עברו, 0 נכשלו, 1 דולגה.
  - ההפרש הוא בדיוק הבדיקה שהוסרה.
- `bookmark_group_test.dart` לבד, בכל אחת מארבע המוטציות:
  - בבסיס: 13 עברו ו-4 נכשלו.
  - בענף: 13 עברו ו-3 נכשלו.
  - בלי מוטציה: 17 עברו בבסיס ו-16 בענף.
- כיסוי (`--coverage test/bookmarks/`):
  - `lib/bookmarks/bloc/bookmark_bloc.dart`: מכוסות 154 מתוך 166 שורות, גם בבסיס וגם בענף.
  - `lib/bookmarks/models/bookmark_group.dart`: מכוסות 36 מתוך 37, גם בבסיס וגם בענף.
  - בכל הקבצים: 0 שורות שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ ששונה: נקיים.

<!-- SUITE -->
