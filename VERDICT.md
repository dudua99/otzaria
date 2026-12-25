READY
ענף: test/audit-ta13d — ראש 9ffd8ef47, קומיט אחד על upstream/dev 52cd389b0.
כותרת הקטע: בדיקות איתור מקורות: הסרת בדיקה כפולה בשאילתת דור עם ספרים אישיים
למה ענף חדש: test/audit-ta13 מוזג (#7810); test/audit-ta13b ו-test/audit-ta13c כבר READY+QA — לא נגעתי בהם.
מה נבדק: בדיקות שנוספו ל-dev אחרי הסקירה הקודמת ב-6 קבצים שכבר היו ביומן (find_ref ×3, semantic_search ×3; git diff 12f37c22c..dev).
find_ref — 1 הוסרה (find_ref_personal_books_test:246 בבסיס, כפולה של :326 שבודקת את הרשימה המדויקת; תג #7973 נשאר בשם הקבוצה). semantic_search — הכל נשאר.
מוטציה: find_ref_repository.dart:1575 מחיקת ...eraResults → 4 בדיקות שנשארו נכשלות, ובהן :326.
אימות: test/find_ref בסיס 1331/0/6 ← ענף 1330/0/6 (‏-1); כיסוי 14202 = 14202, 0 אבד; analyze/format נקיים; רק test/.
חסומים (PR פתוח): indexing_repository_test (#6283, #8213), semantic_search_dialog_test (#8213), core/external_uri_router_test (#3036) — בדיקות חדשות בהם לא נקראו.
צריך QA קבוצה (qa-ta13d-g) על ידי עובד אחר.
