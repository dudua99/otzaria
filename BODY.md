## מה השתנה

בקובץ `test/data_providers/personal_books_operation_queue_test.dart` הוסרה בדיקה אחת שהייתה כפילות של בדיקה אחרת באותו קובץ. נבדקו קבצי הבדיקה הקטנים והבינוניים של התיקייה; כל שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוכחה) |
|---|---|---|---|---|---|---|
| 1 | 375764fb1 | personal_books_operation_queue_test.dart:54 — busy count is released when an operation throws | `PersonalBooksOperationQueue.enqueue` (lib/data/data_providers/personal_books_operation_queue.dart) — תור הכתיבה לספרים אישיים ב-`DatabaseLibraryProvider.operationQueue` (שימוש אחד בקוד הייצור) | הבדיקה רק מריצה פעולה שזורקת ובודקת `expect(queue.isBusy, isFalse)`; `isBusy` הוא `busyCount.value > 0` | personal_books_operation_queue_test.dart:47 — a failed operation does not block the next operation: מריצה פעולה שנכשלת ופעולה אחריה ובודקת `busyCount.value == 0` | הוסרה — כפילות. הוכחה: ב-`enqueue` הוחלף `finally { busyCount.value--; }` בהפחתה רק בהצלחה — שתי הבדיקות שנשארו (47 והראשונה) נכשלות |

## בדיקות

- test/data_providers: בסיס 621 עברו / 0 נכשלו / 2 דולגו; ענף 620 עברו / 0 נכשלו / 2 דולגו. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי (coverage) של כל התיקייה: אף שורה ב-lib שכוסתה בבסיס אינה לא מכוסה בענף (0 שורות אבדו), כולל `personal_books_operation_queue.dart`.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- השינוי בקובץ אחד תחת test/ בלבד; אין בו תגיות issue.

<!-- SUITE -->
