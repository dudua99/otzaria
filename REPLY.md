סבב חדש ל-#6965, אחרי הסקירה של #7882. בוצע "מסלול התיקון" מהסקירה: 204 נשאר בשער הבקשות, וה-fork מעביר זיהוי אמין של המסגרת הראשית ומזהה לקישור הביטול.

- **ב-fork (Windows):** ‏`MainFrameNavigationTracker`. רק בקשת `DOCUMENT` שתואמת ל-`NavigationStarting` שבתהליך מסומנת `isForMainFrame: true`. ‏iframe, ‏fetch/XHR (גם של HTML) ומשאבי משנה מסומנים false. ביטול מכוון (204, או ביטול ב-`shouldOverrideUrlLoading`) משויך ל-`NavigationId`, וה-`NavigationCompleted` שלו לא מדווח ל-Dart כשגיאה. ניווט אחר עם id אחר ממשיך לדווח על כשל.
- **באפליקציה:** 204 רק כש-`isForMainFrame == true`, ו-403 ריק לכל השאר. אין `Accept`, אין `_blockedDocumentAt` ואין חלון זמן. ההודעה מוצגת בחלון של הלשונית, עם הגבלת קצב בלבד.
- **בדיקות:** מול הלוגיקה של #7882 נכשלות 2 בדיקות חדשות: בליעת כשל לפי זמן, ו-204 שניתן לפי `Accept`. ל-tracker יש בדיקת C++ עם ASan/UBSan, ו-workflow.
- **מה עוד חסר:** אימות ב-Windows אמיתי. המעבר הישיר, ההפניה, iframe, בקשת HTML כנתונים, ביטולים סמוכים וכשל אמיתי בזמן שחסימה אחרת ממתינה, יחד עם הסדר של `NavigationStarting` מול `WebResourceRequested`. השינוי ב-fork הוא כרגע ענף ב-dudua99. צריך למזג אותו ל-Otzaria/flutter_inappwebview לפני ה-PR באפליקציה.
