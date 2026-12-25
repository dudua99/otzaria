READY
ענף: test/audit-ta14b — ראש ea4c7fb6e, קומיט אחד על upstream/dev 52cd389b0.
כותרת הקטע: בדיקות ייצוא הערות: חיזוק בדיקת "בחר את המוצגים" בבחירה ידנית
למה ענף חדש: test/audit-ta14 כבר READY+QA בראש 7b3f4bd8e — לא נגעתי בו כדי לא לבטל את ה-QA שלו.
מה נבדק: בדיקות שנוספו ל-dev אחרי הסקירה הקודמת בקבצים שכבר היו ביומן (git diff 12f37c22c..dev) — personal_notes_export_dialog_test (14 חדשות), app_report_send_operation_test (2), app_report_image_viewer_test (1).
personal_notes/widgets — בדיקה אחת חוזקה (:360); שאר הבדיקות נשארו (קבוצת #8158 מוגנת ואין בה כפילות אמיתית שאינה מוגנת).
מוטציה: personal_notes_export_dialog.dart:297 addAll(shown) → addAll(_rows) — ישנה עוברת, חדשה נכשלת.
אימות: test/personal_notes/widgets בסיס 219/0/2 = ענף 219/0/2; כיסוי 11560 = 11560, 0 אבד; analyze/format נקיים; רק test/.
צריך QA קבוצה (qa-ta14b-g) על ידי עובד אחר לפני שמצרפים ל-PR המשותף.
