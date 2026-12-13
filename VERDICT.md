READY
QA בלתי תלוי (worker 99-U6) ל-7115s13. ענף fix/scrollbar-track-press-grabs-thumb-7115, ראש 3904d3e479efca1615436e480028583f05f653b6. לא נדחפו קומיטים: לא נמצא מה לתקן בקוד.
כותרת PR: תיקון issue #7115 — לחיצה על מסילת ה-PDF תופסת את המחוון לגרירה. Refs #7115, כי פסי Material הכלליים לא שונו (כמו שכתוב ב-BODY).
- **נכשל על הבסיס:** pdf_scrollbar_test.dart של הענף על upstream/dev 6f0668b34: +36 -1. הבדיקה "לחיצה על המסילה מחוץ למחוון תופסת אותו לגרירה" נכשלת. בענף כולן עוברות.
- **סקירת הקוד:** מזהה הגרירה עבר מהמחוון אל כל המסילה, עם DragStartBehavior.down. התחלה על המחוון שומרת את ההיסט בתוך המחוון, כמו קודם (localPosition עכשיו יחסי למסילה, ולכן y-thumbTop). התחלה מחוץ למחוון מצמידה את המרכז. updateThumbDrag ממשיך להשתמש ב-trackBox.globalToLocal, ולכן הקואורדינטות עקביות.
- **לחיצה והחזקה ואז גרירה:** קודם onTapDown, אחרי 100ms, עם קפיצה מונפשת. אחר כך startThumbDrag נצמד בלי אנימציה, ו-_pressNavigated מבטיח ש-onNavigationStarted נקרא פעם אחת.
- **התקנים:** supportedDevices=kScrollbarDragDevices חל עכשיו גם על ההקשה. הוא מוציא רק trackpad, שב-Flutter מייצג מחוות pan/zoom ולא הקשות, כך שבפועל אין שינוי בהקשה.
- **מגע:** גרירה שמתחילה במסילה זזה עכשיו (קודם לא קרה כלום). זה תואם לבקשה.
- **תיקון ב-BODY:** שורש המבנה הוא e4450b101 (13.4), ולא 3be57a3eb כפי שכתב היוצר. 3be57a3eb רק ארגן מחדש את הגרירה.
- **בדיקות:** 46 קבצים שמשתמשים ב-PdfScrollbar או ב-pdf_book_screen. בענף 475 עברו, 0 נכשלו, 0 דולגו. בבסיס 474/0/0. ה-[E] היחיד בשתי הריצות הוא קובץ fixture בלי main (test/pdf_book/support/pdf_reader_position_fixture.dart), שנכנס לרשימה רק בגלל ה-glob שלי.
- **analyze, format ו-ui_lint:** נקיים, בלי הפרות חדשות.
- **קונפליקטים:** merge-tree מול upstream/dev נקי. מול 56 PRs פתוחים אין קונפליקט חדש. אין חפיפה עם 7114b (fix/scrollbar-edge-grabs-thumb-7114 נוגע רק ב-app_scrollbar.dart).
- **בדיקה חזותית:** אין שינוי חזותי. כדאי בדיקה ידנית קצרה ב-PDF ארוך: ללחוץ ולהחזיק במסילה מתחת למחוון ולגרור.
