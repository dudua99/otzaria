## מה השתנה

בקובץ `test/shamor_zachor/shamor_zachor_progress_provider_test.dart` בדיקה אחת חוזקה. מספר הבדיקות לא השתנה (204 בתיקייה).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `208f2e4fc` | `test/shamor_zachor/shamor_zachor_progress_provider_test.dart:222` — «renameColumn updates only the label, keeping the id» | `ShamorZachorProgressProvider.renameColumn` (`lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart:77`) — שינוי שם עמודה במסך הספר (`lib/tools/shamor_zachor/screens/book_detail_screen.dart:1001`) | השם מבטיח «רק התווית», אך נבדקה רק תווית העמודה שהוחלפה, לא שאר העמודות ולא המזהים | חלקית: `test/shamor_zachor/mishnah_progress_test.dart:573` («older records use legacy columns until their first column edit») בודקת את כל התוויות אחרי שינוי שם, אבל רק במסלול של עמודות ישנות שמורות יחד עם הוספת עמודה. אין בדיקה אחרת למסלול עמודות ברירת המחדל | חוזקה: נוספו טענות שמזהי העמודות ותוויות שאר העמודות נשארו. מוטציה: שינוי התווית בכל העמודות במקום באחת — הישנה עוברת, החדשה נכשלת (`['תוספות','תוספות','תוספות']` במקום `['לימוד','חזרה 2','חזרה 3']`) |

## בדיקות

- כל התיקייה `test/shamor_zachor`, בסיס (dev ‏`1b20b6096`) מול הענף: 204 עברו / 0 נכשלו ← 204 עברו / 0 נכשלו.
- מוטציה (בעותק נפרד של dev): הבדיקה הישנה עוברת, החדשה נכשלת.
- כיסוי: נוספו רק טענות לבדיקה קיימת, ולכן הכיסוי של `lib/` לא יכול לרדת.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי.
- `git diff --stat upstream/dev...HEAD`: קובץ אחד תחת `test/` בלבד; אין התנגשות עם dev ואף הצעת משיכה פתוחה לא נוגעת בקובץ.

<!-- SUITE -->
