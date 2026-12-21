## מה היה שבור
בדף של תוסף, לחיצה על קישור רגיל לאתר שהתוסף לא רשאי לפתוח (למשל `<a href="https://github.com/...">`) הציגה בתוך הלשונית את דף השגיאה של Edge: "HTTP ERROR 403 / אין לך הרשאה להציג דף זה".

זה הסבב השלישי. #7405 ו-#7882 נסגרו בסקירה. ב-#7882 התיקון היה ב-Dart בלבד: זיהוי מסמך לפי `Accept`, וסימון ביטול לפי חלון של 6 שניות. הסקירה הראתה שזה לא משייך את ההחלטה לניווט הנכון. הסבב הזה מבצע את "מסלול התיקון" שבסקירה: שינוי ב-fork של Windows, ו-Dart בלי היוריסטיקות ובלי חלונות זמן.

## הסיבה
- שער הבקשות (`interceptPluginRequest`) עונה 403 ריק לכל כתובת http(s) שהתוסף לא רשאי לפתוח, גם למסמך של ניווט הדף. כך מאז c9f7c23acd (מערכת התוספים). על 403 ריק למסמך WebView2 מציג את דף השגיאה של Edge.
- ב-fork של Windows (`web_resource_request.cpp`) **כל** בקשה ב-`WebResourceRequested` מסומנת `isForMainFrame: true`. לכן אי אפשר היה להבחין בין ניווט הדף לבין iframe, ‏fetch/XHR או משאב משנה.
- על ביטול מכוון של ניווט (204, או ביטול ב-`shouldOverrideUrlLoading`) WebView2 שולח `NavigationCompleted` עם `ConnectionAborted`. ה-fork מעביר את זה ל-Dart כ-`onReceivedError`, עם `get_Source()`, כלומר הכתובת של דף התוסף שנשאר. ‏PluginTabPage מציג אז "שגיאה בטעינת הקובץ" במקום תוסף חי (נמדד ב-Windows בסבב הקודם, prbody/6965g2-fix).

## התיקון
### ב-fork ‏(Otzaria/flutter_inappwebview, Windows)
ענף `fix/blocked-nav-cancel-6965h` ב-dudua99/flutter_inappwebview, ‏05f85ef6b, שני קומיטים מעל 003e12add (ההצמדה של dev):
- **`MainFrameNavigationTracker`** (header בלבד, `in_app_webview/main_frame_navigation_tracker.h`): `NavigationStarting` נשלח רק למסגרת הראשית, לפני שבקשת המסמך יוצאת, ושוב עם אותו `NavigationId` בכל הפניה. ה-tracker שומר את ה-id ואת הכתובת של השלב הנוכחי.
- **`WebResourceRequested`:** רק בקשה עם `ResourceContext == DOCUMENT` שהכתובת שלה תואמת לניווט שבתהליך (הראשונה בלבד) מסומנת `isForMainFrame: true`. כל בקשה אחרת מסומנת false: iframe, ‏fetch/XHR (גם של HTML) ומשאבי משנה.
- **ביטול מכוון לפי NavigationId:** כשה-interceptor עונה 204 לבקשה הזאת, או כש-`shouldOverrideUrlLoading` מבטל את המסמך של המסגרת הראשית (מסלול CDP `Fetch.requestPaused`), ה-`NavigationId` מסומן. ב-`NavigationCompleted` עם אותו id לא נשלחים `onReceivedError` ו-`onReceivedHttpError`, וגם לא `onLoadStop`, כי הדף שנשאר כבר נטען. הסימון נצרך פעם אחת ונמחק ב-dispose. ניווט אחר, עם id אחר, ממשיך לדווח על כשל.
- שער הבקשות נשאר נקודת האכיפה לכל בקשת רשת. מדיניות ה-iframe וההפניות לא השתנתה.

### באפליקציה
- **שער הבקשות:** כתובת http(s) חסומה עם `isForMainFrame == true` מקבלת **204 No Content**. על 204 הדפדפן מבטל את הניווט, והדף הנוכחי וההיסטוריה נשארים. כל בקשה אחרת מקבלת 403 ריק כמו קודם. אין יותר זיהוי לפי `Accept` ואין חלון זמן. ‏`onReceivedError` לא השתנה.
- **ההודעה:** `UiSnack` עם "התוסף ניסה לפתוח את האתר ‎<host>‎ בתוך אוצריא, ולתוסף אין אישור לגשת לאתר זה." מוצגת **בחלון של הלשונית** (`AppWindowKeys.of(context)`), רק מה-WebView הנוכחי. היא מוגבלת לפעם אחת ל-6 שניות, משך ההודעה, לשני השערים יחד. ההגבלה הזאת לא קשורה לתוצאת הניווט, כפי שהסקירה אישרה.
- **שער הניווט:** מבטל כמו קודם, ומציג את ההודעה רק במסגרת הראשית.
- **ההצמדה:** כל שבע ההפניות ל-flutter_inappwebview ב-`pubspec.yaml` מצביעות על 05f85ef6b ב-dudua99, עם TODO לחזור ל-Otzaria אחרי שהשינוי ימוזג ל-fork. ‏`pubspec.lock` עודכן.
- מופע הרקע משתמש באותו שער, ולכן גם הוא מקבל 204 רק לניווט של המסגרת הראשית שלו, ו-403 לכל השאר. בלי הודעה.

### הממצאים של #7882 ומה קרה להם
1. **סיווג שגוי של משאבי משנה:** ה-fork לא מסמן יותר fetch/XHR או iframe כמסגרת ראשית. fetch של HTML כנתונים מקבל 403, בלי הודעה. אין זיהוי לפי `Accept`.
2. **שיוך שגיאה לפי תזמון:** אין `_blockedDocumentAt`. הביטול משויך ב-native ל-`NavigationId` של הניווט שבוטל. שני ביטולים סמוכים נצרכים כל אחד לפי ה-id שלו. כשל אמיתי, כמו ריענון של נקודת הכניסה או WebView חדש בזמן שחסימה אחרת ממתינה, מקבל id אחר ומדווח.

אין הגדרה חדשה ואין הרשאה חדשה.

## להחלטת המתחזקים
- **מיזוג ה-fork:** השינוי ב-fork הוא ענף ב-dudua99 בלבד. לא נפתח PR ל-Otzaria/flutter_inappwebview. אחרי שימוזג שם, צריך להחליף את `url` בהצמדה חזרה ל-Otzaria.
- **התנגשות הצמדה עם #7843:** ‏#7843 מעדכן את ההצמדה ל-b4d1bd2d. שני הקומיטים של ה-fork עוברים cherry-pick נקי על b4d1bd2d, ו-b4d1bd2d יורד מ-003e12add. מי שימוזג שני יעדכן את ההצמדה לקומיט שמכיל את שני השינויים.
- **Android/macOS:** שם שער הניווט חוסם, וההודעה חדשה. עד היום הלחיצה בוטלה שם בשקט.

Fixes #6965

## בדיקות
**ב-fork:** `flutter_inappwebview_windows/windows/test/main_frame_navigation_tracker_test.cpp` (g++ ‏C++17, ‏`-Wall -Wextra -Werror`, ASan/UBSan, עובר), ו-workflow חדש `windows-navigation-cancel.yaml` באותו דפוס כמו `windows-javascript-lifecycle.yaml`. התרחישים: ניווט ישיר שבוטל ב-204; הפניה מאתר מותר לאתר חסום (אותו id); iframe ו-fetch אינם המסגרת הראשית, גם עם אותה כתובת אחרי ההתאמה; שני ביטולים סמוכים; כשל אמיתי בזמן שחסימה אחרת ממתינה; dispose מוחק סימונים; נרמול כתובות (fragment, "/" ריק, אותיות של scheme ו-host).

**באפליקציה:**
- `test/plugins/view/plugin_blocked_website_test.dart` (חדש, 7 בדיקות דרך השערים האמיתיים של `PluginWebViewHost`): המסמך העליון מקבל 204 בלי גוף, והלשונית מקבלת את הכתובת. ‏`isForMainFrame: false` או null, עם `Accept` של מסמך, מקבלים 403 ריק בלי הודעה. אתר מותר עובר. שער הניווט מחזיר CANCEL, והודעה רק במסגרת הראשית.
- `test/plugins/view/plugin_tab_page_entrypoint_test.dart`, דרך `PluginTabPage` האמיתי: ההודעה מופיעה בחלון של הלשונית כשחלון אחר בפוקוס, לא מופיעה מ-WebView של ניסיון קודם, ולא מופיעה פעמיים. קבוצה "#6965": כשל טעינה שמגיע מיד אחרי חסימה מציג שגיאה (אין בליעה לפי זמן). fetch או iframe חסום מקבל 403, התוסף נשאר ואין הודעה.
- מול הלוגיקה של #7882 ‏(c77f1358d) נכשלות 2 בדיקות חדשות: הכשל שנבלע לפי זמן, ו-`isForMainFrame: null` עם `Accept` של מסמך שקיבל 204. מול upstream/dev הקבצים החדשים לא מתקמפלים, כי אין `onBlockedWebsite` ו-`PluginMessages.websiteBlocked`.
- על upstream/dev ‏(a1ec75174), כשמריצים את `plugin_blocked_website_test.dart` בלי הפרמטר `onBlockedWebsite` שלא קיים שם, 2 בדיקות נכשלות: המסמך העליון החסום מקבל 403 במקום 204 (`Expected: <204> Actual: <403>`), ושער הניווט לא מדווח על האתר החסום. 5 הבדיקות האחרות עוברות, כלומר ה-403 ל-iframe ול-fetch לא השתנה.

<!-- SUITE -->
- סוויטה קשורה, ‏`flutter test -j 1`, ‏Flutter 3.50.1. הסוויטה כוללת את כל `test/plugins/view` ואת כל קובץ בדיקה שמייבא את `plugin_webview_host.dart`, ‏`plugin_tab_page.dart`, ‏`plugin_background_host.dart` או `plugin_messages.dart`. בענף: 53 קבצים, **791 עברו, 4 דולגו, 0 נכשלו**. ב-upstream/dev ‏a1ec75174: 52 קבצים, בלי הקובץ החדש, 781 עברו, 4 דולגו, 0 נכשלו. ההפרש של 10 הוא בדיוק הבדיקות החדשות.
- `flutter analyze` ו-`dart format --set-exit-if-changed` נקיים בקבצים שנגעתי בהם. ‏`tool/ui_lint_cli.dart`: אפס הפרות חדשות.
- `git merge-tree` מול upstream/dev נקי. מול 22 ה-PR הפתוחים יש התנגשות חדשה רק עם #7843, בשורות ההצמדה של `pubspec.yaml` ו-`pubspec.lock` (ראו למעלה).

## מה לא נבדק
- **הקוד של ה-fork לא נבנה ב-Windows ‏(MSVC).** בענן נבדקו רק ה-tracker (g++) וההתנהגות ב-Dart. צריך לבנות ולהריץ ב-Windows אמיתי: מעבר ישיר והפניה לאתר חסום, iframe, בקשת HTML כנתונים, ביטולים סמוכים, וכשל טעינה אמיתי בזמן שחסימה אחרת ממתינה.
- ההנחות על WebView2 שצריך לאשר ב-Windows: `NavigationStarting` מגיע לפני `WebResourceRequested` של המסמך; ה-URI של שניהם תואם אחרי הנרמול; ל-`NavigationCompleted` של ה-204 יש אותו `NavigationId`.

<!-- REAL SHOTS NEEDED: Windows (WebView2), תוסף פיתוח בלי הרשאות רשת, בדף <a href="https://github.com/Otzaria/otzaria">: (1) לפני (dev) = דף "HTTP ERROR 403" של Edge בתוך הלשונית; (2) אחרי = דף התוסף נשאר כמו שהיה, בלי "שגיאה בטעינת הקובץ", וההודעה של אוצריא למטה; (3) אותו דבר עם location.href ועם הפניה (אתר מותר שמפנה ל-github); (4) iframe של github בדף: מסגרת עם 403, התוסף חי ואין הודעה; (5) fetch('https://github.com/') מהקונסול: נכשל, אין הודעה ואין מסך שגיאה. -->
