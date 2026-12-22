NOT READY
WINDOWS-LOCAL-CHECK: ה"לבן" הוא כנראה שלד הטעינה של החנות עצמה (ניגודיות כמעט אפסית), שמחכה לתשובות RPC של המארח. צריך Windows כדי למדוד איזו קריאה מתעכבת בזמן איחוד האינדקס. השלבים למטה.
7397z (worker 99-U8, 22.12). אין ענף ואין קוד. נבדק על upstream/dev f4a5074dc, ועל קוד החנות הציבורי Otzaria/otzaria-plugins-store @ 5f4f6a6 (2.16.1). אצל המדווח הייתה 2.14.1 (2e1d6f3).
חדש לעומת 7397r3/s15/s15b:
1. החנות לא מציירת דף ריק בשום שלב. #loading (שלד של שישה כרטיסים) גלוי מההתחלה ב-index.html:1211, בלי class hidden. הוא נשאר עד ש-reload() מסתיים או נכשל.
2. השלד כמעט בלתי נראה: כרטיס ‎--color-surface #fff8f4‎, פסים ‎--color-surface-container-high #f3e6da‎, ואנימציית pulse של 2 שניות (index.html:655-667, 18-22). על מסך רגיל זה נראה "מסך לבן". זה מתאים ל-7397s15b: אין מחוון של המארח, כלומר ה-boot הסתיים, ומה שרואים הוא הדף של החנות.
3. לפני הציור הראשון, loadPlugins() (index.html:1911-1953) מחכה ברצף ל-app.getTheme, ‏app.getLocale, ‏app.getInfo ול-storage.get פעמיים, ואחר כך ל-reload(): ‏Promise.all של network.fetchStream ×2 ו-plugin.listInstalled. ל-RPC רגיל יש timeout של 30 שניות (plugin_bridge_handler.dart:430-449), ולכן חמש קריאות איטיות לפני reload יכולות להחזיק את השלד עד כ-2.5 דקות בלי שום הודעת שגיאה. fetchStream מנהל timeout משלו (hasOwnTimeout).
4. storage.get ו-plugin.listInstalled קוראים ממסד התוספים דרך Isolate.run, ופותחים את קובץ ה-SQLite בכל קריאה (plugin_system_database.dart:1509-1517). זו הנקודה היחידה בנתיב שתלויה בדיסק. איחוד האינדקס הוא כתיבה כבדה לאותו דיסק. זה מועמד שצריך למדוד, לא סיבה מוכחת.
5. 2.16.1 (palmoni5, 21.12, בגלל #7886) משנה רק את מה שמוצג אחרי כשל (timeout מוצג עם "נסו שוב"). המתנה ארוכה בלי כשל עדיין מציגה את אותו שלד.
מה לא אפשרי כאן: WebView2 קיים רק ב-Windows, ו-otzaria.org חסום בסביבה (403), אז אי אפשר להריץ את החנות מול השרת.
WINDOWS-LOCAL-CHECK (build מ-dev, Windows 11, חנות 2.16.1):
 א. הגדרות > ספרייה > בניית אינדקס מחדש, ולחכות ל"מסיים ומאחד את קבצי האינדקס".
 ב. לפתוח את חנות התוספים. ב-edge://inspect, ב-Console, להריץ:
    for (const m of ['app.getTheme','app.getLocale','app.getInfo','plugin.listInstalled']) { const t=performance.now(); await Otzaria.call(m,{}); console.log(m, Math.round(performance.now()-t)); }
    ואת אותו דבר עם storage.get ‏{key:'x'}. ב-Network לבדוק את הבקשות ל-otzaria.org/api/plugins.
 ג. לחזור על ב' אחרי שהאיחוד הסתיים, להשוואה.
 ד. פענוח: storage.get או listInstalled איטיים רק בזמן האיחוד = עומס דיסק על פתיחת מסד התוספים, והתיקון במארח. getTheme או getInfo איטיים (לא נוגעים בדיסק) = ה-isolate הראשי או ה-platform channel תקועים בזמן האיחוד. בדיקת Timeline ב-DevTools. הכול מהיר, אבל fetchStream לא מחזיר = רשת או מסירת ה-chunks ל-WebView. הכול מהיר ועדיין לבן = Texture של WebView2.
 ה. בכל מקרה כדאי לבקש מצוות החנות שלד בניגודיות גבוהה יותר או טקסט "טוען..." גלוי. זה שינוי UX ב-repo של החנות ולא תיקון באוצריא.
אין PR פתוח שמכסה, אין commit ב-dev שמזכיר #7397, ואין החלטת מתחזק. התגובה של mmichaelush (17.12) על "תוסף אחר" מפנה לתמונה שאינה זמינה כאן.
