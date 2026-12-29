NOT READY
NOT REPRODUCED: עם WebView2 אמיתי של תוסף מותקן, באפליקציה האמיתית ב-windows-2025, גם dev לא נתקע. לכן אין הוכחה שהענף מתקן את מה שהמדווח ראה, ולפי ההוראה לא מוסיפים תיקון ניחוש.
מה הורץ: בדיקת integration שמפעילה את app.main עם PerfFixture ומתקינה תוסף אמיתי (index.html עם textarea, manifest עם toolTab). הלשוניות: ספר, ספר, תוסף. המקשים נשלחו ב-keybd_event עם scan code אמיתי (MapVirtualKey), ו-FLUTTER_INAPPWEBVIEW_WINDOWS_FORCE_HWND=0 כמו ב-probe הרשמי. 5 מחזורים לכל תרחיש, dev 26b643ca2 מול הענף fix/ctrl-tab-focus-after-plugin-8442 @ cb517b95c. ריצה 52580068239 (וגם 52576882114 לשני התרחישים הראשונים):
| תרחיש | dev | ענף |
| לחיצה בתוך התוסף ואז Ctrl+Shift+Tab פעמיים, 1.5 שניות בין הקשות | 0/5 נתקע | 0/5 |
| מקלדת בלבד כמו אצל המדווח (ספר ← תוסף ← ספר ← ספר) | 0/5 | 0/5 |
| הקשות מהירות (250ms) מהתוסף והלאה | 0/5 | 0/5 |
- אחרי הלחיצה GetFocus=Chrome_WidgetWin_0 (ה-WebView2 מחזיק את המקלדת), וה-lifecycle הוא inactive. אחרי המעבר לספר GetFocus חוזר ל-FLUTTERVIEW: ב-dev אחרי 98–119ms, בענף אחרי 93–102ms. ההבדל זניח.
- תקלה שמצאתי ב-probe (לא באפליקציה): keybd_event עם scan code 0 נותן e.code ריק בדפדפן, ואז הקיצור fixed:ctrl+shift+tab (codes=Tab) לא מותאם. זה נראה כמו "תקוע" גם ב-dev (ריצות 52569317474 ו-52573060034). מקלדת אמיתית שולחת scan code, ולכן זה לא המקרה של המדווח.
במה המצב שונה מזה של המדווח:
1. תוספים אמיתיים מהחנות (ישלים פרשיותיו, עיון ההלכה) במקום דף פשוט. אם התוכן שמקבל את המקלדת נמצא ב-iframe, ה-keydown לא מגיע ל-window העליון שבו המארח מאזין. אם התוסף עצמו מבטל את Ctrl+Tab (preventDefault), המארח לא מעביר את הקיצור.
2. 15 לשוניות, גרסת הפצה (AOT) 0.9.99+99900 ולא debug מ-dev, Windows 11 Build 26300 ולא Server 2025, וגרסה אחרת של WebView2 Runtime.
3. ייתכן שהספר "השגות הראב"ד" היה בצורת הדף בגרסה בלי #7634 (ההשערה מה-triage).
מה הלאה: לבדוק מקומית עם התוספים "ישלים פרשיותיו" ו"עיון ההלכה" עצמם, או לבקש מהמדווח מצב תצוגה וגרסה. אפשר להריץ את ה-probe (wip/fix-8442c df190b6: integration_test/ctrl_tab_real_plugin_windows_test.dart + qa8442c.yml) עם התוסף האמיתי במקום הדף הפשוט.
הענף fix/ctrl-tab-focus-after-plugin-8442 @ cb517b95c לא שונה, ולא נוצר PR.
⚠️ הענף tmp/qa8442c-1798562367 לא נמחק, כי ה-proxy חוסם מחיקה. צריך למחוק אותו ידנית.
