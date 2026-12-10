READY
DRAFT: wording/approach for Y-PLONI and Nathaniel-260 — לפתוח כ-PR טיוטה. palmoni5 בחר אפשרות 1 (הודעה של אוצריא, בלי פתיחה בדפדפן) והשאיר את ההכרעה ואת הניסוח ל-Y-PLONI ול-Nathaniel-260.
ענף: fix/plugin-blocked-navigation-message-6965, ראש 13874666f9, 2 קומיטים מעל upstream/dev 2e0e32d561 (בדיקה, תיקון).
כותרת PR: תיקון issue #6965 — קישור בתוסף לאתר חסום מציג הודעה של אוצריא ולא דף שגיאה של Edge. Fixes #6965.
שורש: 403 בלי גוף לכתובת http(s) חסומה ב-interceptPluginRequest (מאז c9f7c23acd, נשמר ב-0677bfc166). על 403 ריק במסמך הראשי WebView2 מציג את דף השגיאה של Edge.
תיקון: 403 עם דף HTML קצר (הודעה + "חזרה") למסמך הראשי; בניווט ראשי חסום הלשונית מציגה UiSnack עם אותו טקסט. בקשת משנה מסומנת ו-iframe: בלי שינוי. ב-Windows ה-fork מסמן כל בקשה isForMainFrame=true (web_resource_request.cpp), לכן שם כל בקשה חסומה מקבלת גוף, עם אותו סטטוס 403.
ניסוח מוצע: "דף התוסף לא יכול לעבור לאתר <host>." (PluginMessages.websiteBlocked). PluginMessages לא בקטלוג התרגום, כמו שאר הודעות התוספים.
בדיקות: קובץ חדש 7/7 בענף; על dev לא מתקמפל, ובגרסה שמתאימה ל-dev 3 עוברות ו-4 נכשלות. סוויטה קשורה 50 קבצים: ענף 730 עברו/4 דולגו/0 נכשלו; dev 723/4 + כשל טעינה של הקובץ החדש.
analyze/format נקיים; ui_lint 86=86. merge-tree נקי מול dev, אין התנגשות חדשה מול ראשי PR (#6700 ומעלה).
אין הגדרה חדשה ואין הרשאה חדשה.
צילומים: לא צולמו. הבאג הוא של WebView2 (Windows), ובלינוקס (WPE) אין את דף השגיאה של Edge. נדרשים צילומים ב-Windows — ראו REAL SHOTS NEEDED ב-BODY.
לא נבדק במכונה אמיתית: סדר השערים ב-Windows, ושקישור javascript:history.back() בדף ההודעה עובד ב-WebView2. מומלץ לבדוק ב-Windows לפני שמוציאים מטיוטה.
