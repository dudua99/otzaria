## test/shamor_zachor
## מה השתנה
קריאה מלאה של 9 קובצי בדיקה בתיקיות `test/tabs/`, `test/update/` ו-`test/shamor_zachor/` שנוספו בהם בדיקות מאז הסקירה הקודמת (כ-130 בדיקות). השינוי נוגע בקובץ בדיקה אחד:
- בדיקה אחת חוזקה: היא בדקה רק שגובה הדיאלוג אינו ריק, אף שהגובה המדויק ידוע.

כל שאר הבדיקות שנקראו נשארו: כל אחת בודקת מסלול או זרימה משלה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `9d3141986` | `test/shamor_zachor/widgets/add_books_to_tracking_dialog_test.dart:272` — «הדיאלוג על AppDialogFrame בגודל large» | `AddBooksToTrackingDialog` (`lib/tools/shamor_zachor/widgets/add_books_to_tracking_dialog.dart:173`), שנפתח מ-`showAddBooksToTrackingDialog` במסך שמור וזכור (`shamor_zachor_main_screen.dart:283`) | השורה `expect(frame.height, isNotNull)` עוברת עם כל גובה. הגובה ידוע: 85% מגובה החלון (`AppDialogSize.maxHeightFactor`), כדי ששדה החיפוש לא יזוז בזמן ההקלדה | אין | חוזקה: הגובה מושווה לגובה החלון כפול `AppDialogSize.maxHeightFactor`. מוטציה: הגורם 0.95 במקום `maxHeightFactor` — כל הבדיקות הישנות בקובץ עוברות, החדשה נכשלת |

## בדיקות
- `test/shamor_zachor/` כולה, Flutter 3.50.1 על Linux, בסיס upstream/dev ‏`f742cba60` מול הענף:
  - בסיס: 217 עברו, 0 דולגו, 0 נכשלו.
  - ענף: 217 עברו, 0 דולגו, 0 נכשלו.
- כיסוי (`--coverage` על `test/shamor_zachor/`, בסיס מול ענף): זהה — 0 שורות איבדו כיסוי ו-0 נוספו.
- המוטציה בטבלה הורצה בעותק נפרד של הקוד.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי.
- `git diff --stat upstream/dev...HEAD`: רק `test/shamor_zachor/widgets/add_books_to_tracking_dialog_test.dart`; אף PR פתוח לא נוגע בו.

<!-- SUITE -->
