READY
QA לענף test/audit-ta14 — ראש 7b3f4bd8e על upstream/dev 8e3de824c (בלי קומיטים חדשים; אין צורך בתיקון).
כותרת לקטע: בדיקות דיווח תקלה: חיזוק בדיקת ציור הסמן בצילום מסך
שינוי יחיד: test/app_report/app_report_screen_recorder_test.dart (+6 שורות, בדיקה אחת חוזקה, 0 הוסרו).
חיזוק (1 מתוך 1) — המוטציה שוחזרה ב-worktree נפרד: captureScreenshot מעביר null במקום pointerSample (app_report_screen_recorder.dart:176) → הנוסח הישן עובר (5/5), הנוסח החדש נכשל (Actual [240, 240, 240]).
הבדיקה המקבילה שצוינה (app_report_capture_regression_test.dart:80, צילום 4K) נכשלת גם היא באותה מוטציה — הוספתי זאת לטבלה. החיזוק עדיין מוצדק: שם הבדיקה מבטיח ציור של הסמן, והקלט שלה הוא צילום רגיל בלי הקטנה.
"מי משתמש היום": captureScreenshot נקרא מ-app_report_capture_coordinator.dart:106 עם pointerTracker.sample() — נכון.
ספירות (תוקנו ב-BODY): המחבר ספר רק את 29 הקבצים שבתיקייה עצמה (425) וכתב "test/app_report/ (29 קבצים)". כל test/app_report (39 קבצים): בסיס 559/0/0 = ענף 559/0/0.
כיסוי: test/app_report עם --coverage, בסיס = ענף = 8401 שורות lib; 0 אבדו.
dart analyze: אין בעיות; dart format --set-exit-if-changed: נקי. רק test/ השתנה; הקובץ אינו ברשימות ה-PR-ים הפתוחים.
התמזגות: merge-tree מול upstream/dev 8e3de824c נקי; אף ראש PR ב-upstream ממספר 7900 ומעלה (160) לא נוגע בקובץ הבדיקה או ב-app_report_screen_recorder.dart (ה-API של GitHub חסום כאן, לכן נסרקו ראשי ה-PR-ים ב-git).
סעיף 8 של QA.md (החלטות משתמש, רצפים מהירים, חלון שני וכו') לא רלוונטי — שינוי בבדיקה בלבד.
BODY.md הוא סעיף אחד ב-PR המאוחד; אפשר לצרף.
