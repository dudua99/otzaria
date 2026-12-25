## test/app_report/

### מה השתנה
נבדקו 3 קובצי בדיקה שנוספו ל-`test/app_report/` מאז הסבב הקודם (31 בדיקות). בדיקה אחת חוזקה בקובץ `test/app_report/app_report_screen_recorder_test.dart`; כל השאר נשארו. אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7b3f4bd8e | `test/app_report/app_report_screen_recorder_test.dart:27` "captureScreenshot produces valid PNG and paints pointer" | `AppReportScreenRecorder.captureScreenshot` (`lib/app_report/services/app_report_screen_recorder.dart:156`), צילום מסך לדיווח תקלה | שמה מבטיח שהסמן מצויר, אבל היא בדקה רק סוג קובץ, שם וחתימת PNG — גם צילום בלי הסמן עובר | `test/app_report/app_report_capture_regression_test.dart:80` (צילום 4K: בודקת את פיקסל הסמן אחרי הקטנה) | חוזקה: התמונה מפוענחת, ונבדקים גודלה (64×48) והפיקסל הלבן במקום הסמן. מוטציה: `captureScreenshot` מעביר `null` במקום `pointerSample` לקידוד — הישנה עוברת, החדשה נכשלת (Actual [240, 240, 240]) |

### בדיקות
- `test/app_report/` (29 קבצים): בסיס `upstream/dev` 8e3de824c — 425 עברו / 0 נכשלו / 0 דולגו; הענף — 425 / 0 / 0.
- כיסוי (`--coverage` על הקובץ ששונה, בסיס מול ענף): 0 שורות אבדו, 0 נוספו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק תחת `test/`.

<!-- SUITE -->
