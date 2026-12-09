NOT READY
NEEDS REPORT: בדוח 6d77415c צריך לבדוק שלושה דברים:
(1) בצילום המסך: האם ההודעה מוצגת בתוך לשונית התוסף ("ויקי אוצריא"), בעיצוב של דף שגיאה של Edge, או בחלון דפדפן Edge נפרד?
(2) מה הנוסח המדויק? האם הוא "HTTP ERROR 403", כלומר "הגישה אל github.com נדחתה / אין לך הרשאה להציג דף זה"?
(3) מה הטקסט של 2 ה-FlutterError ב-errors.txt? (אין לי גישה אליהם.)
המסלול בקוד (dev ea86a4da0), בלחיצה על קישור <a href="https://github.com/..."> בדף של תוסף:
- הקישור לעולם לא מועבר ל-Edge החיצוני. אין בקוד מסלול כזה.
- shouldOverrideUrlLoading (plugin_tab_page.dart:883) קורא ל-pluginNavigationPolicy (plugin_webview_host.dart:789). אם היעד לא מותר לתוסף (ראו isPluginNetworkAccessAllowed), הניווט מבוטל (CANCEL), בשקט ובלי הודעה של אוצריא.
- המסננת interceptPluginRequest (plugin_webview_host.dart:885) עונה לבקשות http(s) שלא מותרות ב-403 Forbidden בלי תוכן.
- אם ה-403 הזה מגיע למסמך הראשי, WebView2 מציג בתוך הלשונית דף שגיאה מובנה בעיצוב Edge: "HTTP ERROR 403 / אין לך הרשאה להציג דף זה". זה מתאים לנוסח של המדווח.
- ב-Windows, shouldOverrideUrlLoading עובר דרך CDP Fetch, ו-shouldInterceptRequest דרך WebResourceRequested. סדר הקריאה ביניהם במסמך ראשי לא נבדק כאן, כי אין מכונת Windows.
- target=_blank: אין onCreateWindow. ברירת המחדל של ה-fork היא loadUrl באותו WebView, ואחריה אותם שערים.
- ההרשאה "פתיחת קישורים בדפדפן" (app.open_url) חלה רק על הקריאה app.openUrl מה-SDK (plugin_bridge_adapter.dart:1530, launchUrl externalApplication, עם אישור כשהיעד לא מותר). קישור רגיל לא עובר דרכה. זה מסביר למה ההרשאה לא שינתה כלום אצל menase-laazor.
- מצב אופליין לא משנה את המסלול הזה: השער תלוי במניפסט ובהרשאות.
המסקנה לפי התשובה ל-(1):
- אם ההודעה בתוך הלשונית: זה דף ה-403 שאוצריא עצמה מחזירה. התיקון בצד שלנו: ניווט ראשי חסום יציג הודעה של אוצריא ולא 403 ריק (למשל דף HTML קצר: "התוסף אינו מורשה לפתוח את <host>"), או יציע לפתוח בדפדפן דרך אישור כמו ב-openUrl. הבחירה ביניהם היא החלטת מתחזקים/בעלים.
- אם זה חלון Edge נפרד: זה לא מהקוד של התוסף, והתשובה היא הסבר בלבד (מדיניות או סינון במחשב).
לא נדחף קוד ולא נוצר ענף.
