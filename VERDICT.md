READY
QA בלתי תלוי לענף fix/extended-report-queued-message-6752-v2 @ 893b8a32aae22ccfa5087fd6f070327ce2df42c6 — לא נדרשו קומיטי תיקון, לא נדחף דבר לענף.
כותרת PR: תיקון issue #6752 — הודעת דיווח מורחב בתור: בלי אזכור השרת, ורק במצב לא מקוון
Closes #6752 (ה-issue פתוח; #6783 פתוח — לסגור אותו ולפתוח PR מהענף החדש).
range-diff: שני הקומיטים זהים בדיוק לקומיטי #6783 (fix/extended-report-queued-message-6752, a86df953e/1c6579813), שעברו QA קודם (prbody/6752-qa, READY).
הוכחת כשל על הבסיס: קובץ הבדיקה של הענף על upstream/dev הנוכחי — 2 נכשלות (schema 2 מחוץ למצב לא מקוון; מצב לא מקוון בלי "שרת"); בענף עוברות.
אומת: README של otzaria_report_contract — v0.28.0 של תוכנת העדכון אינה אוספת pending_reports_v2 (המגבלה היחידה שנשארה, רלוונטית רק במצב לא מקוון); התנאי זהה ל-_offline ב-app_report_dialog.dart; ReportMessages.extendedReportQueued בשימוש במקום יחיד; serverUpgradeRequired לא שונה. אין הגדרה חדשה.
בדיקות (Flutter 3.50.1, -j 1; app_report, reports, settings/l10n + כל המייבאים): ענף 910/0/0, upstream/dev 909/0/0.
analyze/format נקיים; ui_lint — זהה לבסיס (ההבדל היחיד: מספר שורה ב-search_dialog.dart שלא נגעו בו, כי dev התקדם).
קונפליקטים: merge-tree נקי מול upstream/dev העדכני (6 קומיטים קדימה); 61 PR פתוחים — אין קונפליקט חדש (#3036: אותם קונפליקטים בדיוק גם מול dev).
החלטה פתוחה: ניסוח ההסתייגות על "עדכוני אוצריא" לטעם המתחזקים.
בדיקה חזותית: טקסט snackbar בלבד — לא נדרשת.
