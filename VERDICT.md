NOT READY
NEEDS REPORT: בדוחות ae4b89f5-ae10-4625-b1b4-c93d3731d331 ו-b5c5a070-38c7-4e30-9a46-2a522077267e (אותו מדווח, Windows 11 Build 26300, 0.9.98+99803) — לחפש בלוג האפליקציה סביב פתיחת "חנות תוספים" (otzaria.plugins_directory 2.14.1): (1) "Plugin WebView never created (silent blank)" מה-watchdog של plugin_tab_page.dart (60 שניות ב-Windows) — אם קיים, ה-WebView2 לא נוצר בזמן האינדוקס; (2) שורות onWebViewCreated / onLoadStop / "network policy error" / lastAttachError לתוסף; (3) בקשות ה-custom scheme של נכסי התוסף (servePluginResource) והזמן ביניהן; (4) מצב האינדוקס בזמן הלחיצה (IndexingBloc: "מסיים ומאחד את קבצי האינדקס") — והאם יש קפיאה של ה-UI/platform thread (frame timings) בזמן האיחוד; (5) ב-errors.txt / minidump משהו מתהליך msedgewebview2 בזמן הזה.
#7397 (sweep 15.12 D): חנות התוספים נפתחת למסך לבן בזמן אינדוקס; לפי תגובת הבוט (01:34Z) הלבן נמשך עד שאיחוד האינדקס הסתיים, ואז החנות נפתחה מיד.
מה בדקתי בקוד (upstream/dev 1b20b6096):
- המסלול היחיד בקוד שמחזיר במכוון משטח ריק לפני יצירת ה-WebView הוא `if (contentBlockers == null) return const SizedBox.shrink();` (plugin_tab_page.dart:782-783), שמחכה ל-networkPolicy (שאילתות registry) ול-PluginFileServer.ensurePort. אבל ב-Windows `pluginNetworkUsesContentBlockers` = false (plugin_content_blockers.dart:10-11), ולכן הרשימה היא [] מיד — זה לא הגורם ב-Windows.
- לא מצאתי בקוד תלות ישירה של פתיחת תוסף במנוע החיפוש / באיחוד האינדקס. הקשר לאינדוקס ידוע רק מהטקסט, ולכן כל סיבה שאציע (עומס דיסק/CPU על WebView2, חסימת ה-platform thread, נעילת SQLite) תהיה ניחוש.
- #4476 (מסך לבן בתוסף מתחת לדיאלוג) נסגר בלי commit מזוהה; אין ראיה שזה אותו מקרה (אין דיאלוג בתיאור).
- אין PR פתוח שמכסה, לא תוקן ב-dev (אין commit שמזכיר #7397), אין החלטת מתחזק.
אין ענף ואין PR. אחרי שהממצאים מהדוח יהיו בידינו — לתור מחדש עם הסיבה.
