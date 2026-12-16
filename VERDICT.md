NOT READY
NOT REPRODUCED: צורת הדף אינה בולעת את Ctrl+Shift+Tab — 170/170 הצלחות באפליקציה האמיתית (Linux, מקשים אמיתיים ב-xdotool), 9/9 גם בבדיקת widget.
WINDOWS-LOCAL-CHECK: הצירוף שעוד לא נבדק הוא תוסף (WebView2) בלשונית 1 + שו"ע או"ח בצורת הדף בלשונית 2 ב-Windows. עם ספר רגיל בלשונית 2 זה עבד 12/12 (16.12). בלינוקס, עם ספר בלשונית 1 וצורת הדף בלשונית 2, זה עבד 170/170.
סביבה: upstream/dev 832400ee1, Flutter 3.50.1, Linux debug על Xvfb+openbox, ספרייה v43-20261212161059 (seforim.db).
לשונית 1 = תהילים בתצוגה רגילה. לשונית 2 = שולחן ערוך, אורח חיים (index 2000) בצורת הדף: משנה ברורה משמאל, ביאור הלכה מימין, שער הציון למטה (3 מפרשים נבנו בכל סבב).
מטריצה (מעבר עם Ctrl+Tab ללשונית 2, ואז Ctrl+Shift+Tab; הצלחה = חזרה ללשונית 0):
- ריצה 1: בלי קליק 10/10, קליק בטקסט הראשי 10/10, קליק בכל מפרש (3) 30/30, גרירה בראשי 10/10, גרירה בכל מפרש 30/30.
- ריצה 2 (קליק במרכז החלונית, עם שם המפרש ביומן): בלי קליק 10/10, Ctrl מוחזק לאורך Tab ואז Shift+Tab 10/10, קליק במשנ"ב/ביאה"ל/שעה"צ 30/30, גרירה בכל אחד 30/30.
בכל סבב: ה-KeyDown של Tab עם Ctrl+Shift הגיע ל-HardwareKeyboard ול-late handler של KeyboardShortcuts (‏late:c1s1), ו-primaryFocus היה PageShapeContentFocus. אף צומת בעץ הפוקוס של צורת הדף לא טיפל במקש.
ניתוח קוד: KeyboardShortcuts מטפל ב-Ctrl+Tab כ-late handler. בצורת הדף, _onContentKeyEvent מוותר כש-Shift לחוץ, ו-_handleCommentaryKeyEvent מחזיר true רק להעתקה, הוספת הערה ודיווח טעות. RtlSelectionShortcuts ו-Shortcuts(Ctrl+C) אינם כוללים Tab.
בדיקה בתוסף אמיתי לא אפשרית כאן (אין "עיון ההלכה" ואין WebView2 בלינוקס).
מה לבדוק ב-Windows: מה GetFocus() מחזיר (FLUTTERVIEW או חלון של WebView2) ומהו primaryFocus ברגע הכשל. השערת 7323r סעיף 4 (פוקוס נייטיבי נשאר ב-WebView המוסתר) עדיין פתוחה לצירוף הזה.
אין ענף קוד. כלי הבדיקה (מקומי, לא ל-PR): wip/7323t 512c6edd8 — integration_test/probe_7323_test.dart, tool/probe_7323/driver.sh ושני היומנים.
claim/fix-7323t.
