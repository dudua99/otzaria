READY
QA בלתי תלוי ל-ta14-4 (notes/testaudit.md סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-app-report-hang-ta14-4 @ 3dbc3143c (קומיט אחד על upstream/dev 04dd3bb51; רק test/app_report/app_hang_report_test.dart, 11 שורות הוסרו).
כותרת: בדיקות app_report: הסרת בדיקת מגבלה כפולה לתקיעה
ההסרה: "always: אותה חתימה פעם שנייה נחסמת במגבלה". המקבילה crash_report_flow_test "תקיעת קוד" (always, נייד=false/true) מריצה את אותו מסלול (CrashReportFlow._handle → throttleKeyFor → _throttle.canReport) עם קביעות שוות ויותר (throttled + דיווח אחד + סוג performance + hangDetails).
ההבדל היחיד: הבדיקה שהוסרה יצרה שני מופעי flow — אבל שניהם על אותו אובייקט throttle מה-setUp, וה-flow עצמו לא שומר מצב מגבלה; לכן אין כיסוי שאבד.
מוטציה 1 (מפתח מגבלה ייחודי לתקיעה ב-throttleKeyFor): נכשלות "תקיעת קוד" always ×2 + "ANR של אנדרואיד" — שוחזר.
מוטציה 2 (תקיעה עוקפת את המגבלה ב-_handle): נכשלות "תקיעת קוד" always ×2 + 7 בדיקות ב-hang_report_regression_test.
אין קובץ מ-notes/testaudit-openprs.txt; לא הוסרו תגי issue.
בדיקות (Flutter 3.50.1, -j 1, test/app_report): ענף 496/0 כשל; בסיס 04dd3bb51 — 497/0 (הבסיס הורץ בפועל; ההפרש = הבדיקה שהוסרה).
dart analyze ו-dart format --set-exit-if-changed נקיים על הקובץ.
merge-tree מול upstream/dev הנוכחי (8e7cad385) נקי; 60 PRs פתוחים — אין קונפליקט חדש.
אין שינוי ממשק.
