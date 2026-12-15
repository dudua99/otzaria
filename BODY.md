## מה השתנה

בקובץ `test/shamor_zachor/screens/book_detail_screen_test.dart` שתי בדיקות שהשם שלהן הבטיח יותר ממה שנבדק חוזקו (נוספו טענות). מספר הבדיקות לא השתנה (50).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `eafbae4d3` | `test/shamor_zachor/screens/book_detail_screen_test.dart:636` — «a complete column with no saved date shows none» | `_buildColumnCompletionDate` (`lib/tools/shamor_zachor/screens/book_detail_screen.dart:845`) — תאריך השלמה מתחת לשם עמודה | השם מבטיח שלא מוצג תאריך; הטענות היחידות: אין חריגה ויש כותרת «לימוד» | — | חוזקה: נוספה בדיקה שאין Tooltip «הושלם…». מוטציה: `getColumnCompletionDate(…) ?? DateTime.now()` — הישנה עוברת, החדשה נכשלת |
| 2 | `b7cb4595c` | `test/shamor_zachor/screens/book_detail_screen_test.dart:577` — «the whole-book footer shows below the per-column dates» | `_buildCompletionFooter` (`book_detail_screen.dart:687`) | השם מבטיח מיקום «מתחת», אך נבדק רק שהטקסטים קיימים | — | חוזקה: השוואת מיקום אנכי של השורה מול תאריך העמודה. מוטציה: העברת השורה לפני `_buildHeader` — הישנה עוברת, החדשה נכשלת |

## בדיקות

- בסיס (dev ‏`8e7cad385`) מול הענף — הרצת כל התיקייה: 50 עברו ← 50 עברו. 
- כיסוי (`flutter test --coverage` על התיקייה, בסיס מול ענף): אף שורת קוד ב-`lib/` שהייתה מכוסה בבסיס לא איבדה כיסוי. 
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקבצים ששונו: נקי.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות משיכה פתוחות לא נגע; תגיות issue בבדיקות שהוסרו — אין.

<!-- SUITE -->
