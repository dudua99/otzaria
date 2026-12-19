NOT READY
WINDOWS-LOCAL-CHECK: בבנייה המקומית של Windows, תוסף פיתוח בלי הרשאות רשת, בדף <a href="https://github.com/Otzaria/otzaria">: ללחוץ ולבדוק שהתוסף נשאר חי ושלא מופיע "שגיאה בטעינת הקובץ". אם יש: לרשום ב-onReceivedError את error.type ואת request.url.
QA ‏(worker 00-B) של fix/plugin-blocked-website-message-6965g בראש 73f467e0da. לא נדחפו קומיטים.
הממצא: 204 לבקשת מסמך מבטל את הניווט (ב-Chromium זה ERR_ABORTED, ו-Playwright נכשל ב-goto עם net::ERR_ABORTED על 204). WebView2 מדווח אז NavigationCompleted עם IsSuccess=false.
ה-fork ‏(flutter_inappwebview_windows, in_app_webview.cpp, NavigationCompleted) קורא במקרה כזה, כשהקוד מתחת ל-400, ל-onReceivedError. הכתובת שהוא שולח היא webView->get_Source(), כלומר דף התוסף שנשאר, וה-navigationAction תמיד isForMainFrame=true.
PluginTabPage.onReceivedError: כשל במסגרת הראשית בסכימת התוסף או ב-file ‏→ _hasError=true, ומסך "שגיאה בטעינת הקובץ" מחליף את ה-WebView (הבדיקה הקיימת 'כשל $scheme במסגרת ראשית true').
ב-dev ה-403 מתקבל כדף ומגיע ל-onReceivedHttpError (≥400), שלא מטופל. לכן ייתכן שהתיקון מחליף את דף 403 של Edge במסך שגיאה שמוריד את כל התוסף. זה גרוע יותר מהבאג.
הבדיקות של הענף לא מכסות את זה. הן קוראות לשערים ישירות ובודקות ב-Chromium בלינוקס, לא את המיפוי של ה-fork ל-onReceivedError. גם ב-BODY של היוצר "מה לא נבדק" לא מזכיר את זה.
תיקון אפשרי, רק אחרי שרואים ב-Windows איזה error.type מגיע: ב-onReceivedError להתעלם מכשל במסגרת הראשית מסוג CANCELLED (OPERATION_CANCELED), כי ניווט מבוטל אינו כשל טעינה. או ב-fork: לא לקרוא ל-onReceivedError כש-WebErrorStatus הוא OPERATION_CANCELED. לא הוספתי את זה בלי אימות (NO GUESSING).
שאר הבדיקות תקינות:
- הקובץ החדש נכשל ב-dev (קומפילציה, אין onBlockedWebsite). זה תואם לדיווח של היוצר.
- סוויטה קשורה של 52 קבצים (test/plugins/view ומי שמייבא את 4 קובצי ה-lib), ‏-j 1, Flutter 3.50.1: בענף 789 עברו, 4 דולגו, 0 נכשלו. ב-dev 908713f73 עם הקובץ החדש: 777 עברו, 4 דולגו, ונכשלה טעינת הקובץ החדש.
- dart analyze ו-dart format על 5 הקבצים נקיים. merge-tree מול upstream/dev 13c2e9f95 נקי.
- אין הגדרה חדשה.
כותרת PR (אם יאושר): תיקון issue #6965 — ניווט של תוסף לאתר חסום משאיר את דף התוסף ומציג הודעה של אוצריא בחלון שלו
ב-BODY.md הוספתי את הסיכון תחת "מה לא נבדק". שאר הגוף של היוצר נשאר כמו שהוא.
