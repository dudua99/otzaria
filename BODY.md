## מה השתנה
בקובץ `test/data_providers/personal_books_operation_queue_test.dart` הוסרה בדיקה אחת שהייתה כפילות של בדיקה אחרת באותו קובץ. שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 375764fb1 | personal_books_operation_queue_test.dart:58 "busy count is released when an operation throws" | `PersonalBooksOperationQueue.enqueue` — מופע יחיד `DatabaseLibraryProvider.operationQueue`; `enqueue` נקרא מסריקת הספרים האישיים, ו-`busyCount`/`isBusy` נקראים ב-`grid_items.dart` (מחוון "עסוק" וחסימת פעולות בזמן כתיבה) | מריצה פעולה שזורקת ובודקת רק `isBusy == false`; `isBusy` הוא `busyCount.value > 0` | :47 "a failed operation does not block the next operation" — פעולה שנכשלת ואחריה פעולה נוספת, ובודקת `busyCount.value == 0`; `isBusy` עצמו נבדק בבדיקה הראשונה | הוסרה — כפילות |

### הוכחה שההסרה לא מאבדת בדיקה
- ב-`enqueue` הוחלף `finally { busyCount.value--; }` בהפחתה רק אחרי הצלחה → נכשלת "a failed operation does not block the next operation".
- `isBusy => busyCount.value >= 0` → נכשלת "executes operations serially and counts queued work immediately".

## בדיקות
- `test/data_providers/` (כל התיקייה): בסיס 621 עברו / 0 נכשלו / 2 דולגו; ענף 620 / 0 / 2. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי (lcov של אותה תיקייה): 10165 שורות lib מכוסות בבסיס ו-10165 בענף; אף שורה לא איבדה כיסוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. השינוי בקובץ בדיקה אחד בלבד, ללא שינוי בקוד האפליקציה.

<!-- SUITE -->
