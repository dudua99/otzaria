# #3972 בעיה בזום
filed: 2026-11-03 by dakulefsky | labels: enhancement | assigned: dudua99,palmoni5 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

בעיה בזום באמצעות שתי אצבעות בתוך תוספים באוצריא
יש בעיה שבה מחוות צביטה (Pinch-to-Zoom) באמצעות שתי אצבעות בתוך תוספים נפתחת או נבלמת על ידי מנגנון המעבר בין הלשוניות של אוצריא. כתוצאה מכך, במקום להגדיל או להקטין את התצוגה בתוך התוסף, אוצריא לפעמים עוברת ללשונית אחרת.
נראה שהפתרון צריך להיות בקוד של אוצריא עצמה, בקובץ:
lib/plugins/view/plugin_tab_page.dart
כבר קיים בפרויקט רכיב בשם TouchPinchScaleRecognizer, שנמצא בקובץ:
lib/widgets/misc/touch_pinch_scale_recognizer.dart
ההצעה היא להוסיף את מזהה המחווה הזה לצד VerticalDragGestureRecognizer בפונקציה pluginTabWebViewGestureRecognizers().
המטרה היא לאפשר למחוות צביטה להגיע ישירות ל-WebView של התוסף, כך שהזום יעבוד כראוי, בלי לפגוע באפשרות לעבור בין הלשוניות באמצעות החלקה רגילה באצבע אחת.
חשוב להוסיף גם בדיקות שמוודאות:

צביטה בשתי אצבעות בתוך תוסף משנה את רמת הזום ולא מעבירה ללשונית אחרת.
החלקה רגילה באצבע אחת עדיין מאפשרת לעבור בין הלשוניות כרגיל.

## Comments
**Y-PLONI** 2026-11-03T17:46:
עודכן ב־4.11.2026 בעקבות ההבהרה על Windows 11 ו־Yevamos 0.9.2.

**אבחון:** ב־`ce34acc` המעבר ב־Windows מופעל ב[מעטפת ה־PageView](https://github.com/Otzaria/otzaria/blob/ce34acc4fb01039e3c379c4bf629fb0fa1e43a11/lib/tabs/reading_screen.dart#L218-L254). הוספת `TouchPinchScaleRecognizer` לפרמטר `gestureRecognizers` אינה מספיקה: בפורק Windows הפרמטר אינו מחובר לתצוגה. במסלול Texture מגע מסך מועבר ישירות ל־WebView2, ואילו [מחוות משטח מגע](https://github.com/Otzaria/flutter_inappwebview/blob/4b3ed7333ae2748c41db635fa419227a065e45d7/flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart#L668-L840) מעבירות `panDelta` ומתעלמות מ־`scale`. תזוזה אופקית במהלך צביטה עלולה אפוא להפעיל מעבר טאב. זהו פער מאומת בקוד; סוג הקלט במקרה המדווח טרם הוכרע.

**דרך פעולה:** האם הצביטה נעשית על המסך או על משטח המגע? במסך יש לבדוק הגעת Touch Events וסיום מחווה לאחר הרמת אצבע; במשטח יש להשלים העברת `scale` לזום ה־JS ולמנוע מעבר טאב בזמן צביטה. אין צורך להפעיל זום דפדפן.

**אימות:** ב־Windows עם שתי לשוניות: צביטה סימטרית וחד־צדדית, הרמת אצבע, גלילה והחלקה רגילה. הבדיקות הקיימות אינן מאמתות זום JS דרך Windows; לא בוצע שחזור.

<!-- otzaria-issue-audit:2026-11-03:3972 -->

**dakulefsky** 2026-11-03T20:21:
תודה. פרטי סביבת הבדיקה:

- **מחשב:** Dell Laptop
- **מערכת הפעלה:** Windows 11
- **גרסת אוצריא:** הגרסה העדכנית ביותר
- **תוסף:** Yevamos, גרסה 0.9.2
- **סוג הזום:** זום פנימי של תרשים אילן היוחסין בתוסף, ולא זום של הדפדפן או של ה-WebView.

חשוב לציין שהבעיה מתרחשת בסביבת Windows, ולכן הוספת `TouchPinchScaleRecognizer` בלבד, כאשר מנגנון ה־gesture recognizers מופעל רק בפלטפורמות מסוימות, כנראה לא תטפל במקרה הזה.

אנחנו צריכים לבדוק כיצד Windows מעביר מחוות צביטה או מחוות משטח מגע אל ה-WebView, ולוודא שאירועי המגע מגיעים לקוד ה-JavaScript של התוסף בלי ש־PageView יתפוס את המחווה ויעביר ללשונית אחרת.

הזום בתוסף כבר ממומש בקוד JavaScript. אין צורך להפעיל את זום הדפדפן המובנה.

נשמח לבדוק פתרון שמתאים גם ל-Windows, ולא רק ל-Android ול-iOS.

**dudua99** 2026-11-18T12:53:
### בדיקת המשך מול `dev@4af5573` (מקבץ 8)

נמצא שהמימוש השתנה מאז האבחון הקודם: `ReadingScreen._wrapWithDesktopTabSwipe` עוטף את התוכן ב־[`TabSwipeDetector`](https://github.com/Otzaria/otzaria/blob/4af55735b6a0a26feb27ce43cc6f6d166415f577/lib/tabs/view/tab_swipe_detector.dart), שבו `TrackpadTabSwipeRecognizer` יורש `HorizontalDragGestureRecognizer` ומשקלל **רק** `PointerPanZoomUpdateEvent.localPanDelta` (בקובץ [`trackpad_tab_swipe_recognizer.dart`](https://github.com/Otzaria/otzaria/blob/4af55735b6a0a26feb27ce43cc6f6d166415f577/lib/tabs/utils/trackpad_tab_swipe_recognizer.dart)); אין בו סינון לפי `event.scale` או ניתוב של צביטה לתוסף. לכן צביטה בלוח מגע שמלווה ב־pan אופקי עדיין עשויה להיתפס כהחלפת כרטיסייה. במסלול **מגע מסך** כבר קיימת הבחנה בין תנועה מקבילה של שתי אצבעות לצביטה ב־`TouchTabSwipeRecognizer`, ולכן אין לאחד את שתי הסיבות.

**הצעת תיקון ממוקדת:** בצינור אירועי pan/zoom ל־Windows להבחין ב־scale לעומת pan; כאשר מזוהה scale, לא לקבל את מחוות החלפת הכרטיסייה, ולוודא שאירוע הזום מגיע לתוסף (ה־JS שלו מבצע את הזום הפנימי). רצוי להוסיף בדיקת רגרסיה עם `panZoomUpdate(scale: ..., pan: ...)` בתוך תוסף, ולוודא שגם מעבר טאב בלוח מגע ללא scale נשאר תקין. הבדיקה הקיימת `test/tabs/tab_swipe_detector_test.dart` שולחת pan בלבד ולכן אינה מכסה את המקרה.

**רמת אימות:** מסלול קוד/חוסר כיסוי מאומתים; התסמין במחשב Windows של המדווח לא שוחזר בפועל.

**yom-chadash** 2026-11-28T21:43:
### מניעת החלפת הלשונית כבר תוקנה; הגעת הזום הפנימי היא מסלול נפרד

ההבהרה על Dell עם Windows 11 ועל זום פנימי של תרשים ב־Yevamos 0.9.2 נקראה. לא נדרשת שוב תשובה על מערכת ההפעלה או על ההבדל מזום דפדפן. עברתי על הקוד הנעול של המארח, וגם הורדתי את [חבילת התוסף הציבורית בגרסה 0.9.2](https://otzaria.org/api/plugins/6adb6c172917198d73997cab@0.9.2/download). ה־SHA256 שלה תואם את החנות: `5f285c0cca554d7b72fecb7a0a59d0fb6ecb01bc632758203fda66027faacf97`. בדקתי גם את 0.9.3 שהחנות מציגה כעת; המסקנות על מאזיני המחוות זהות בשתיהן.

**החלק שכבר התקדם מאז האבחון הקודם:** [PR5618](https://github.com/Otzaria/otzaria/pull/5618) מוזג ב־21 בנובמבר. ב־HEAD, [TrackpadTabSwipeRecognizer](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tabs/utils/trackpad_tab_swipe_recognizer.dart#L24-L40) דוחה מחווה כאשר scale סוטה מ־1 מעבר לסף. גם אם התנועה כבר התקבלה כהחלקה, [ה־callback מחזיר את העמוד ללשונית המקור](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/tabs/view/tab_swipe_detector.dart#L88-L97). [הבדיקות הקיימות](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/tabs/reading_screen_move_tab_state_test.dart#L292-L384) מכסות צביטה מוקדמת, צביטה אחרי תחילת ההחלקה, רעש scale קטן ובחירה חיצונית של לשונית. קראתי אותן; לא הורצו כאן מחדש. הן מאמתות את חוזה החלפת הלשונית, ולא משלימות בפני עצמן זום ב־JS.

**הפער שנותר במסלול משטח המגע של WebView במצב Texture:** [onPointerPanZoomUpdate בתלות הנעולה](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart#L921-L936) מעביר רק `panDelta` כגלילה, ואינו משתמש ב־`ev.scale`. לכן דחיית מחוות החלפת הלשונית אינה מעבירה מעצמה את scale לתרשים. זהו חסר נפרד במארח. במצב [HWND](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart#L769-L777) החלון הילידי מקבל את הקלט ישירות, ולכן אין להחיל עליו אוטומטית מסקנה מן הנתיב של Texture. [מגע מסך](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/lib/src/in_app_webview/custom_platform_view.dart#L799-L817) נשלח גם הוא במסלול אחר של pointer updates.

**נבדק גם צרכן האירוע בתוך התוסף:** ב־`app.js` של 0.9.2, שורות 97–179, הגדלת התרשים מחושבת ממרחק בין שתי אצבעות ב־Touch Events. מאזיני Pointer משמשים לעצירת הגרירה הרגילה בזמן שתי אצבעות; הם אינם מחשבים את הזום. מאזין `wheel`, בשורות 229–236, מזיז את מרכז התרשים בכל מקרה, בלי ענף `ctrlKey` ובלי שינוי של `view().zoom`.

הרצתי ב־Node את המאזינים המקוריים, שחולצו ללא שינוי, עם אירועים וגאומטריית לוח מבוקרים:

| קלט למאזין המקורי | 0.9.2 | 0.9.3 |
|---|---|---|
| שתי נקודות מגע: מרחק 100 ואחריו 200 | zoom מ־1 ל־2 | zoom מ־1 ל־2 |
| wheel רגיל, deltaY=100 | הזזת המרכז; zoom נשאר 1 | זהה |
| אותו wheel עם ctrlKey=true | הזזת המרכז; zoom נשאר 1 | זהה |

זו בדיקת צרכן JS, **לא הוכחה שהאירועים האלה מגיעים בפועל מ־Windows**. היא כן מראה מדוע תיקון שמתרגם צביטה רק ל־Ctrl+wheel, בלי שינוי מוסכם בצרכן, אינו מספיק לתוסף הזה. מקור החבילה הציבורית אומת, אך אין טענה שזהים גם הבייטים שהותקנו אצל המדווח בזמן התקלה.

**דרך הטיפול:** לשמר את מניעת החלפת הלשונית שכבר מוזגה, ולהגדיר העברה מלאה של scale מן המארח אל זום התרשים. אם בוחרים ב־wheel עם ctrlKey כחוזה ההעברה, התוסף צריך לטפל בו בנפרד: שינוי zoom סביב מרכז הצביטה, תוך השארת wheel רגיל להזזה. אפשר גם חוזה אירוע מפורש לתוספים, כל עוד המארח והצרכן נבדקים יחד. אין צורך להפעיל זום דפדפן; [הגדרת pinchZoomEnabled=false](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_tab_page.dart#L95-L108) אינה תחליף לזום הפנימי המבוקש.

החסר המצומצם כדי לשייך את הדיווח לענף הנכון נשאר: האם שתי האצבעות נוגעות **במסך או במשטח המגע**, ובאיזה מצב WebView הוא רץ. למסך יש לבדוק הגעת זוג Touch Events והשלמת המחווה אחרי הרמת אצבע; אין ראיה שהמאזין עצמו חסר. למשטח מגע במצב Texture יש כבר פער מוכח בהעברת scale, וגם צרכן wheel שאינו מפרש אותו כזום.

**רגרסיה:** שתי לשוניות פתוחות, צביטה סימטרית ועם תזוזה אופקית, התחלה כהחלקה והמשך כצביטה, הרמת אצבע וביטול מחווה. התרשים משנה zoom והלשונית נשארת; גלילה רגילה עדיין מזיזה את התרשים והחלקת טאב נשארת זמינה לפי מדיניות הקלט. יש לבדוק Texture ו־HWND בנפרד, וכן מסך ומשטח מגע. לא הורץ WebView/Windows או GUI במסגרת הסקירה, ולא נטען שהתקלה אצל המדווח תוקנה.

<!-- otzaria-issue-audit:2026-11-28:3972 -->

