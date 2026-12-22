## מה היה שבור
בדף של תוסף, לחיצה על קישור רגיל לאתר שהתוסף לא רשאי לפתוח (למשל `<a href="https://github.com/...">`) הציגה בתוך הלשונית את דף השגיאה של Edge: "HTTP ERROR 403 / אין לך הרשאה להציג דף זה".

זה החלק של האפליקציה מ-#7946, שנסגר רק בגלל שהצמיד את flutter_inappwebview ל-fork אישי. החלק של הספרייה מוזג ב-Otzaria/flutter_inappwebview#89 ‏(221e46ed2), ו-dev כבר מצמיד בדיוק את הקומיט הזה. לכן ה-PR הזה **לא משנה את `pubspec.yaml` או את `pubspec.lock`**.

## הסיבה
- שער הבקשות (`interceptPluginRequest`) עונה 403 ריק לכל כתובת http(s) שהתוסף לא רשאי לפתוח, גם למסמך של ניווט הדף. כך מאז c9f7c23acd (מערכת התוספים). על 403 ריק למסמך WebView2 מציג את דף השגיאה של Edge.
- עד #89 ה-fork של Windows סימן כל בקשה `isForMainFrame: true`. לכן אי אפשר היה להבחין בין ניווט הדף לבין iframe או fetch, ועל ביטול מכוון של ניווט הוא דיווח ל-Dart ככשל של הדף שנשאר.

## מה הספרייה הממוזגת נותנת (221e46ed2, נקרא בקוד)
- `isForMainFrame` הוא `true` רק לבקשת מסמך של המסגרת הראשית (לפי `Sec-Fetch-Dest: document`, או לפי `NavigationStarting` כשאין את הכותרת). iframe מקבל `false`, וגם fetch/XHR ומשאבי משנה מקבלים `false`. כשהשיוך לא ודאי (ניווט של מסגרת משנה עם אותה כתובת, או שני ניווטים פעילים לאותה כתובת) הערך הוא `null`.
- על 204 לבקשת המסמך הזאת, או על ביטול שלה ב-`shouldOverrideUrlLoading` (מסלול CDP), הניווט מסומן לפי ה-`NavigationId` שלו. ה-`NavigationCompleted` של אותו id, עם `ConnectionAborted` או `OperationCanceled`, לא מדווח כ-`onReceivedError` או כ-`onLoadStop`. ניווט אחר מדווח כרגיל.
- לעומת 05f85ef6b, שבו נבדק #7946, Y-PLONI הרחיב את ה-tracker: שיוך לפי `Sec-Fetch-Dest`, החרגה של ניווטי מסגרות משנה, ו-`null` במקום ניחוש. כל האותות שהאפליקציה משתמשת בהם נשארו: `isForMainFrame == true` רק למסמך העליון, ביטול לפי id, ו-`navigationAction.isForMainFrame` בשער הניווט. **לא נדרש שינוי בקוד האפליקציה.**

## התיקון (באפליקציה בלבד)
- **שער הבקשות:** כתובת http(s) חסומה עם `isForMainFrame == true` מקבלת **204 No Content**. על 204 הדפדפן מבטל את הניווט, והדף הנוכחי וההיסטוריה נשארים. כל בקשה אחרת, כולל `false` ו-`null`, מקבלת 403 ריק כמו קודם. אין זיהוי לפי `Accept` ואין חלון זמן. ‏`onReceivedError` לא השתנה.
- **ההודעה:** `UiSnack` עם "התוסף ניסה לפתוח את האתר ‎<host>‎ בתוך אוצריא, ולתוסף אין אישור לגשת לאתר זה." היא מוצגת **בחלון של הלשונית** (`AppWindowKeys.of(context)`), ורק מה-WebView של הניסיון הנוכחי. היא מוגבלת לפעם אחת ל-6 שניות, שזה משך ההודעה, לשני השערים יחד.
- **שער הניווט:** מבטל כמו קודם. ההודעה מוצגת רק כשהניווט במסגרת הראשית.
- מופע הרקע משתמש באותו שער. גם הוא מקבל 204 רק למסמך העליון שלו, ו-403 לכל השאר, בלי הודעה.

### הממצאים של #7405, #7882 ו-#7946
1. **סיווג שגוי של משאבי משנה (#7882):** סיווג המסגרת מגיע מהספרייה. fetch/XHR של HTML, ‏iframe ומשאב משנה מקבלים `false` או `null`, ולכן 403 בלי הודעה. אין זיהוי לפי `Accept`.
2. **שיוך שגיאה לפי תזמון (#7882):** אין `_blockedDocumentAt`. הביטול משויך ב-native ל-`NavigationId`. כשל אמיתי, כמו ריענון של נקודת הכניסה או WebView חדש, מקבל id אחר ומדווח.
3. **ההצמדה ל-fork אישי (#7946):** אין שינוי בהצמדה. `git diff upstream/dev -- pubspec.yaml pubspec.lock` ריק.
4. **ההודעה (#7405):** מוצגת בחלון של הלשונית, לא בחלון שבפוקוס, ולא מניסיון קודם.

אין הגדרה חדשה ואין הרשאה חדשה.

## להחלטת המתחזקים
- **עיצוב ההודעה (mmichaelush ב-#7946):** נשארנו עם `UiSnack`, ההודעה הרגילה של האפליקציה. היא משאירה את דף התוסף חי ואת ההיסטוריה שלו. דף הודעה מעוצב היה מחליף את הדף של התוסף. אם רוצים עיצוב אחר, אפשר לעשות אותו בהמשך בלי לשנות את השערים.
- **Android ו-macOS:** שם שער הניווט חוסם, וההודעה חדשה. עד היום הלחיצה בוטלה שם בשקט.
- **מקרה שנשאר:** בקשת מסמך עם `Sec-Fetch-Dest: document` שאין לה התאמה ייחודית ל-`NavigationStarting` (למשל שני ניווטים פעילים לאותה כתובת) מסומנת `true`, אבל הביטול שלה לא משויך ל-id. במקרה כזה האפליקציה תציג "שגיאה בטעינת הקובץ" במקום דף ה-Edge. זה נדיר, ואין נסיגה לעומת dev.

Fixes #6965

## בדיקה ב-Windows אמיתי — נמדד עם 05f85ef6b, לפני מיזוג הספרייה
הנתונים האלה מ-#7946 (21.12): ענף a1f73887c עם ה-fork ‏05f85ef6b, ‏MSVC debug, ‏Windows 11, ‏WebView2, עותק נייד עם פרופיל נקי, תוסף פיתוח בלי הרשאות רשת, פעולות דרך CDP. **הם לא נמדדו מחדש עם 221e46ed2.**

| תרחיש | dev (לפני) | הענף (אחרי) |
|---|---|---|
| 1. קישור `<a href="https://github.com/Otzaria/otzaria">` | הלשונית עברה לדף השגיאה של Edge, ואין הודעה | הדף נשאר (history=1) וההודעה מופיעה |
| 2. `location.href = 'https://github.com/'` | — | הדף נשאר וההודעה מופיעה |
| 3. iframe של github בדף | — | ה-iframe חסום, הדף נשאר ואין הודעה |
| 4. `fetch('https://github.com/')` | — | נכשל, הדף נשאר ואין הודעה |
| 5. שני ניווטים מהירים | — | הדף נשאר וההודעה מופיעה פעם אחת |
| 6. ריענון כשקובץ הכניסה חסר | — | מוצג "שגיאה בטעינת הקובץ", כלומר כשל אמיתי עדיין מדווח |
| 7. iframe חסום כבר בטעינה הראשונה | נטען | נטען, ולא נתקע |

| dev: אחרי לחיצה על הקישור | הענף: אחרי לחיצה, הדף נשאר | הענף: iframe חסום |
|---|---|---|
| <img src="https://raw.githubusercontent.com/dudua99/otzaria/9f2ded99ca0ec3b439f508f10a47d980ca7f63eb/qa-shots/6965h-win/2_before_dev_after_link_click.png" width="300"> | <img src="https://raw.githubusercontent.com/dudua99/otzaria/9f2ded99ca0ec3b439f508f10a47d980ca7f63eb/qa-shots/6965h-win/4_after_link_click_page_stays.png" width="300"> | <img src="https://raw.githubusercontent.com/dudua99/otzaria/9f2ded99ca0ec3b439f508f10a47d980ca7f63eb/qa-shots/6965h-win/5_after_blocked_iframe.png" width="300"> |

## בדיקות
- `test/plugins/view/plugin_blocked_website_test.dart` (חדש, 7 בדיקות דרך השערים האמיתיים של `PluginWebViewHost`): המסמך העליון מקבל 204 בלי גוף, והלשונית מקבלת את הכתובת. בקשה עם `isForMainFrame: false` או `null` מקבלת 403 ריק בלי הודעה, גם עם `Accept` של מסמך. אתר מותר עובר. שער הניווט מחזיר CANCEL, וההודעה מוצגת רק במסגרת הראשית.
- `test/plugins/view/plugin_tab_page_entrypoint_test.dart`, דרך `PluginTabPage` האמיתי:
  - ההודעה מופיעה בחלון של הלשונית גם כשחלון אחר בפוקוס.
  - היא לא מופיעה מ-WebView של ניסיון קודם, ולא מופיעה פעמיים.
  - כשל טעינה שמגיע מיד אחרי חסימה מציג שגיאה, כלומר אין בליעה לפי זמן.
  - fetch או iframe חסום מקבל 403, התוסף נשאר ואין הודעה.
- **על upstream/dev:** קבצי הבדיקה החדשים לא מתקמפלים, כי אין `onBlockedWebsite` ואין `PluginMessages.websiteBlocked`. מול הלוגיקה של #7882 ‏(c77f1358d) נכשלות 2 בדיקות: הכשל שנבלע לפי זמן, ו-`isForMainFrame: null` עם `Accept` של מסמך שקיבל 204.

<!-- SUITE -->
- `flutter test -j 1 test/plugins`, ‏Flutter 3.50.1: בענף **5097 עברו, 17 דולגו, 1 נכשלה**. ב-upstream/dev ‏90016727e: 5087 עברו, 17 דולגו, 1 נכשלה. ההפרש של 10 הוא בדיוק הבדיקות החדשות.
- הכישלון זהה בשתי הריצות: `plugin_bridge_adapter_test.dart` "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים". הבדיקה מדמה כשל כתיבה עם `chmod 555`, וזה לא חוסם משתמש root בסביבת הענן. הכישלון לא קשור לשינוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים בחמשת הקבצים שנגעתי בהם. ‏`tool/ui_lint_cli.dart`: אפס הפרות חדשות.
- אין שינוי ב-`pubspec.yaml` או ב-`pubspec.lock`.
- `git merge-tree` מול upstream/dev נקי. ה-PR הפתוח היחיד שנוגע באותם קבצים הוא #7919, וההתנגשות שלו (`report_messages.dart`) זהה מול dev ומול הענף. אין התנגשות חדשה.
- **QA עצמאית:** הספרייה הממוזגת 221e46ed2 נקראה שוב בקוד. ב-Windows, ‏`matchDocumentRequest` מחזיר `true` רק ל-`Sec-Fetch-Dest: document`, או להתאמה יחידה ל-`NavigationStarting` כשאין את הכותרת. ‏iframe מקבל `false`, ומקרה לא ודאי מקבל `null`. ‏fetch/XHR ומשאבי משנה (לא `RESOURCE_CONTEXT_DOCUMENT`) מקבלים `false`. ב-Linux ה-native לא קורא ל-`shouldInterceptRequest` בכלל, רק לסכמות מותאמות, ולכן אין שם שינוי. ב-Android הערך הוא `request.isForMainFrame()` של המערכת.
- **QA:** אומת שוב ש-`git diff upstream/dev -- pubspec.yaml pubspec.lock` ריק. ‏`git merge-tree` מול PR-ים שנוגעים באותם קבצים: התנגשות חדשה רק מול #7405 ו-#7882, שהם הניסיונות הקודמים הסגורים לאותו issue. מול #7456, ‏#7521, ‏#7780, ‏#7919 ו-#7946 אין שינוי לעומת dev.

## מה לא נבדק
- **ב-Windows עם 221e46ed2:** הבדיקה ב-Windows נעשתה עם 05f85ef6b. צריך לחזור על תרחישים 1 עד 7 עם ההצמדה הנוכחית של dev. בבדיקה הזאת צריך גם לאשר שהכותרת `Sec-Fetch-Dest` מגיעה ב-`WebResourceRequested`, או שהמסלול החלופי לפי `NavigationStarting` מסמן את המסמך.
- Android ו-macOS: לא נבדקו.
