NOT READY
MAINTAINER DECISION: דיווחים ידניים שהשרת מחזיר עליהם issuePending:true (בלי issueUrl) נשמרים בהיסטוריה בלי כפתור "פתח ב-GitHub" ואין לתוכנה דרך לקבל את הקישור אחר כך. להחליט: (א) נקודת קצה בשרת לשאילתת סטטוס/קישור ועדכון ההיסטוריה, או (ב) רק הסבר בשורת הדיווח ("ה-issue ייפתח לאחר בדיקה"), או (ג) להשאיר כך (בכוונה).

ממצאים (upstream/dev 46dd7454f):
- lib/settings/panels/app_reports_panel.dart:229-260 — הכפתור מוצג רק כש-report.issueUrl לא ריק. הלוגיקה הזו לא השתנתה מאז ae0c85b85 (17.9); אין commit ב-dev שהסיר כפתור (git log על הפאנל, report_panel_widgets, app_report_service, החוזה).
- lib/app_report/services/app_report_service.dart:651-662 — issueUrl/issueNumber נלקחים מתשובת ה-POST בלבד; issuePending נשמר ברשומה (_sentRecord) אבל אף מקום ב-UI לא משתמש בו, ואין בקוד ובחוזה (packages/otzaria_report_contract) שום בקשת GET/סטטוס מאוחרת.
- הסיבה הסבירה לשינוי ב-99 היא בצד השרת: דיווחים ידניים עוברים עכשיו בדיקה (triage) לפני פתיחת issue — ה-issue הזה עצמו נפתח ע"י app/otzaria-bot עם הערת triage. את התנהגות השרת לא ראיתי ולא אימתתי (קוד השרת לא זמין כאן).
- לא קיים PR פתוח/ממוזג על זה; אין החלטת צוות בשרשור (רק הערת הבוט שמבקשת החלטה אנושית).

אין ענף, אין commits. מוכן לממש את (ב) — שינוי קטן בפאנל + בדיקת ווידג'ט — או את (א) אחרי שתוגדר נקודת קצה בשרת.
