NOT READY
NEEDS REPORT: דוח אפליקציה מווינדוס בזמן הבעיה — אירועי lifecycle (inactive/resumed) ואירועי פוקוס/requestFocus(IfNeeded) של PluginWebViewFocus ו-PluginWebViewFocusRestorer ברגע פתיחת ה-<select> ולחיצה על פריט; גרסת WebView2 Runtime; שם התוסף והאלמנט (select של HTML או תפריט אחר).
סיבה:
- הבאג תלוי בפלטפורמה בלבד: תפריטים קלאסיים (רשימת select נייטיבית) בתוך WebView2 בווינדוס נסגרים מיד בלחיצת עכבר. אין שלבים, אין שם תוסף, ואין דרך להריץ WebView2 בענן (לינוקס) — אי אפשר לשחזר או לבדוק תיקון.
- לפי כלל "אין ניחושים" לא נקבעה סיבה. יש השערות סבירות שדורשות אימות בדוח/במכונת ווינדוס:
  1. חלון ה-popup של ה-select לוקח הפעלה → האפליקציה עוברת inactive/resumed → PluginWebViewFocusRestorer / restoreKeyboardFocusAfterWindowRestore שולחים MoveFocus ל-WebView וה-popup נסגר (lib/plugins/view/widgets/plugin_webview_focus_restorer.dart, lib/plugins/services/plugin_webview_focus.dart).
  2. התנהגות של visual hosting בפורק Otzaria/flutter_inappwebview_windows (קומיט d56dcc4) בהעברת קלט העכבר לחלון popup — אז התיקון שייך לפורק ולא לאפליקציה.
- תיקון קודם קרוב: 0ebe3674b (הסרת WS_EX_LAYOUTRTL — popup של select נפתח במקום שגוי). הבעיה הנוכחית דווחה אחריו (30.11), כלומר שונה.
- הבקשה ב-issue היא גם "פתרון כללי/הדרכה לכל התוספים" — אם הפתרון יהיה ב-SDK (החלפת select ברכיב HTML) זו החלטת מתחזקים.
- issue פתוח, לא משויך, אין PR פתוח שמכסה אותו (נבדק 1.12).
ענף: לא נוצר (אין קוד). אין שינוי ויזואלי. אין הגדרה חדשה.
בדיקה מקומית מומלצת: במכונת ווינדוס — תוסף עם <select> פשוט, לפתוח בעכבר ולבחור; ולבדוק אם השבתת ה-restore של הפוקוס מבטלת את הסגירה.
