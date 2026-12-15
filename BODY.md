## מה השתנה

בקובץ `test/shamor_zachor/shamor_zachor_progress_provider_test.dart` בדיקה אחת חוזקה. מספר הבדיקות לא השתנה (204).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `208f2e4fc` | `test/shamor_zachor/shamor_zachor_progress_provider_test.dart:222` — «renameColumn updates only the label, keeping the id» | `ShamorZachorProgressProvider.renameColumn` (`lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart:77`) — שינוי שם עמודה במסך הספר | השם מבטיח «רק התווית», אך נבדקה רק תווית העמודה שהוחלפה, לא שאר העמודות ולא המזהים | — | חוזקה: נוספו טענות שמזהי העמודות ותוויות שאר העמודות נשארו. מוטציה: שינוי תווית בכל העמודות — הישנה עוברת, החדשה נכשלת |

## בדיקות

- בסיס (dev ‏`8e7cad385`) מול הענף — הרצת כל התיקייה: 204 עברו ← 204 עברו. 
- כיסוי (`flutter test --coverage` על התיקייה, בסיס מול ענף): אף שורת קוד ב-`lib/` שהייתה מכוסה בבסיס לא איבדה כיסוי. 
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקבצים ששונו: נקי.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות משיכה פתוחות לא נגע; תגיות issue בבדיקות שהוסרו — אין.

<!-- SUITE -->
