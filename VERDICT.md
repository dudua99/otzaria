NOT READY
NEEDS REPORT: בעץ הווידג'טים של ae4b89f5 / b5c5a070, מתחת ל-PluginTabPage של otzaria.plugins_directory: האם יש LoadingIndicator גלוי (Visibility visible:true, כלומר _awaitingFirstBoot עדיין true), או רק InAppWebView בלי מחוון? ואם הלוג המקומי זמין אצל המדווח: טבלת plugin_runtime_log ב-DB של מערכת התוספים ("Boot failed" וכו'). WINDOWS-LOCAL-CHECK: ראו למטה.
#7397 (המשך של 7397s15 אחרי עובדות הדוח). אין ענף, אין קוד. upstream/dev 1b20b60960.
מה הקוד מוכיח (בלי ניחוש):
1. המארח לא מציג "לבן" ריק באף שלב שלו. כל עוד סביבת WebView2 נוצרת (FutureBuilder של _resolveWebViewPrerequisites, plugin_tab_page.dart:700-705) מוצג LoadingIndicator. אחרי שה-InAppWebView נבנה, buildPluginTabBody (שורות 146-188) מציג מעליו LoadingIndicator כל עוד _awaitingFirstBoot=true. הדגל יורד רק בסוף ה-boot ב-onLoadStop (שורה 994). כשל ב-boot מציג OtzariaErrorState. אחרי 60 שניות בלי onWebViewCreated מוצגת הודעת "הפעלת התוסף מתעכבת".
2. ב-Windows ה-WebView מצויר כ-Texture בתוך עץ Flutter (CustomPlatformView ב-flutter_inappwebview_windows), ולכן המחוון באמת מעליו ולא מוסתר.
3. לכן מסך לבן בלי מחוון אומר שה-boot של המארח הסתיים, והלבן הוא תוכן הדף של החנות עצמה (החנות מחכה לנתונים שלה), או שה-Texture לא מתעדכן. השערת המתאם, יצירה קרה של הסביבה כי ה-prewarm דולג, מראה מחוון ולא לבן, ולכן לבד היא לא מסבירה דקות של לבן. היא כן נכונה עובדתית: prewarm נקרא רק ב-main.dart:827, ואין prewarm כשתוסף מופעל באמצע ריצה.
4. בתיקייה lib/plugins אין שום תלות באינדוקס או במנוע החיפוש (grep על isIndexing/IndexingBloc/TantivyDataProvider/SearchRepository/LibraryAccessGate: 0). לא מצאתי במארח נתיב שמחכה לאיחוד האינדקס.
מה לא היה אפשר לבדוק כאן: קוד החנות (otzaria.plugins_directory 2.14.1) מורד מ-otzaria.org בזמן הבנייה, ו-otzaria.org חסום בסביבה הזו (403), ולכן לא ידוע לאילו API של הגשר או לאיזו רשת היא מחכה ב-boot. WebView2 קיים רק ב-Windows.
WINDOWS-LOCAL-CHECK (build מ-dev, Windows 11):
 א. הגדרות > ספרייה: לבנות את האינדקס מחדש ולחכות לשלב "מסיים ומאחד את קבצי האינדקס" (אפשר לעצור את התוסף לפני כן, כדי שה-prewarm ידלג כמו אצל המדווח).
 ב. להפעיל את חנות התוספים ולפתוח אותה. לבדוק אם יש מחוון טעינה או לבן נקי. ב-build של debug: edge://inspect, ובו Network (בקשות ל-otzaria.org/api) ו-Console. בלוג Flutter לחפש onLoadStop / boot / "Plugin WebView never created".
 ג. אם יש מחוון שלא נעלם: הבעיה במארח (לבדוק איזה await ב-onLoadStop תקוע). אם לבן בלי מחוון ו-Network ממתין: הבעיה בצד החנות או ברשת. אם הדף נטען ב-inspect אבל המסך לבן: Texture שלא מתעדכן בזמן העומס.
אין PR פתוח שמכסה, ואין commit ב-dev עם #7397.
