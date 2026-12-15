## מה השתנה

בתיקיית `test/update/`: בדיקה אחת חוזקה (קראה ל-`Uri.encodeComponent` בעצמה במקום לקוד האפליקציה) ושתי בדיקות כפולות הוסרו. סה"כ 3 קבצים.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `d58e8aad8` | `test/update/installed_release_test.dart:297` — «התג המקורי מקודד ל-URL של ה-API ולא נשלח כ-+» | `fetchUpdatePackageAssets` (`lib/update/differential/differential_update_service.dart:43`) — מביא רשימת נכסי release לעדכון מצומצם; אין לה אף בדיקה אחרת | הבדיקה בנתה בעצמה `Uri.parse(... Uri.encodeComponent(_newTag))` ובדקה אותו — לא נגעה בקוד האפליקציה, כך שהסרת הקידוד מהקוד לא הייתה נתפסת | אין | חוזקה: קוראת ל-`fetchUpdatePackageAssets` עם `MockClient` ובודקת את הכתובת שנשלחה בפועל ואת פענוח הנכסים. מוטציה: `Uri.encodeComponent(releaseTag)` ← `releaseTag` — הישנה עוברת, החדשה נכשלת (`/tags/0.9.98+801`) |
| 2 | `686cb4d2d` | `test/update/differential_update_service_test.dart:379` — «עדכון מצומצם מוכן מותקן ביציאה כמו מתקין שהורד» | `shouldLaunchInstallerOnExit` (`lib/update/my_update_widget.dart:160`), בשימוש `my_update_widget.dart:869` | שתי הטענות (readyToInstall עם קובץ → true, בלי קובץ → false) כלולות במלואן בבדיקה המקבילה, אותה פונקציה ואותם קלטים | `test/update/my_update_widget_test.dart:291` «requires installer file and a completed download state» | הוסרה. מוטציות: הסרת בדיקת `hasInstallerFile`; הסרת `readyToInstall` מהתנאי — הבדיקה הנותרת נכשלת בשתיהן. הוסר גם import שנשאר ללא שימוש |
| 3 | `2c6ebf757` | `test/update/tree_swap_test.dart:279` — «התקנה מערכתית מקבלת deb» | `pickLinuxAssetUrl` (`lib/update/my_update_widget.dart:321`), בשימוש `my_update_widget.dart:1101` | הקלט (deb+rpm+tar.zst, בלי ARM) → deb כלול בבדיקה המקבילה (deb+rpm → deb) | `test/update/my_update_widget_test.dart:656` «DEB first, then RPM, then a Linux zip» | הוסרה. מוטציה: העדפת `.deb` הוחלפה בסיומת אחרת — 3 בדיקות ב-my_update_widget_test נכשלות. בדיקת ההתקנה הניידת באותה קבוצה נשארה (אין לה מקבילה) |

## בדיקות

- בסיס (dev ‏`8e7cad385`) מול הענף — הרצת כל התיקייה: 587 עברו, 5 דולגו, 1 נכשלה ← 585 עברו, 5 דולגו, 1 נכשלה. ההפרש (‎-2) הוא בדיוק שתי הבדיקות שהוסרו; הבדיקה שחוזקה נשארה. הכישלון היחיד זהה בבסיס ובענף: `openpgp_matrix_test` «live gpg every case Dart accepts…» (תלוי בסביבת gpg של מכונת הבדיקה).
- כיסוי (`flutter test --coverage` על התיקייה, בסיס מול ענף): אף שורת קוד ב-`lib/` שהייתה מכוסה בבסיס לא איבדה כיסוי. שורות כיסוי עלו ב-19 (הפונקציה `fetchUpdatePackageAssets` מכוסה עכשיו).
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקבצים ששונו: נקי.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות משיכה פתוחות לא נגע; תגיות issue בבדיקות שהוסרו — אין.
- בדיקת QA בלתי תלויה (dev ‏`1b20b6096`, Flutter 3.50.1, Linux כ-root): התיקייה כולה — בסיס 547 עברו, 44 דולגו, 2 נכשלו ← ענף 545 עברו, 44 דולגו, 2 נכשלו. ההפרש (‎-2) הוא שתי הבדיקות שהוסרו; שני הכישלונות זהים בבסיס ובענף ותלויי סביבה (gpg חי, ובדיקת הרשאות תיקייה שאינה מתקיימת כ-root).
- מוטציות חוזרו בבדיקת ה-QA: (1) הסרת `Uri.encodeComponent` — הבדיקה הישנה עוברת, החדשה נכשלת; (2) הסרת `if (!hasInstallerFile) return false;` — `my_update_widget_test` «requires installer file and a completed download state» נכשלת; (3) העדפת `.deb` הוחלפה ב-`.debx` — בדיקות ב-`my_update_widget_test` נכשלות.
- כיסוי (4 קבצי הבדיקה הרלוונטיים, בסיס מול ענף, קבצי `lib/update/`): אף שורה לא איבדה כיסוי, 19 שורות נוספו.

<!-- SUITE -->
