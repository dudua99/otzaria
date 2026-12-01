# #4610 [דיווח מהתוכנה] תקלה בתוספים - לא נפתחים בתוכנה.
filed: 2026-11-08 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

ניסיתי להתקין את התוספים הן מהתוכנה עצמה והן מהכונן.
התוספים נראים כמותקנים בכלים, וכן בכונן מדווח שהם מותקנים, אך בפועל זה לא נפתח.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 22621) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/4119641b-82af-4b38-8afd-2dc6c034c894)

<!-- app-report: 4119641b-82af-4b38-8afd-2dc6c034c894 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T20:39:
### הצילום מזהה כשל הרשאה ביצירת בקר WebView2, לפני טעינת התוסף

ב[צילום המצורף לדיווח](https://otzaria.org/api/app-reports/images/F0oyIjkCAXLRKfCsTfYq1u-GoTRVPUAY) מוצג התוסף **״חנות תוספים״**, והשגיאה כוללת שני שלבים: `CreateCoreWebView2CompositionControllerWithOptions callback` שנכשל ב־`0x80070005 Access is denied`, ואחריו גם `CreateCoreWebView2ControllerWithOptions callback` במסלול `HWND fallback` שנכשל באותו קוד.

עקבתי אחר המחרוזת ב[תלות WebView הנעולה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/pubspec.lock#L610-L618). [מסלול היצירה](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/in_app_webview/in_app_webview.cpp#L114-L178) בודק קודם שקיימת סביבת WebView2, ורק אחר כך מבקש controller. [מסלול הגיבוי והודעת השגיאה](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/in_app_webview/in_app_webview_manager.cpp#L244-L286) משמרים גם את הכשל הראשון וגם את כשל הגיבוי. לעומת זאת, [טעינת כתובת/קובץ התוסף](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/in_app_webview/in_app_webview_manager.cpp#L197-L210) מתרחשת רק לאחר שנוצר מופע תקין. לכן ההתקנה והרישום כ״מותקן״ יכולים להצליח בזמן שכל פתיחה נכשלת: כאן נחסמת יצירת רכיב הדפדפן המשותף, לפני שקוד החנות נטען. מעבר נוסף ל־HWND אינו פתרון שטרם נוסה — הצילום כבר מתעד שניסה ונכשל.

**מה הוכח ומה עדיין חסר:** `0x80070005` מזהה Access denied, אבל אינו מזהה איזה קובץ, תיקייה, תהליך או משאב נדחה. אין בצילום הוכחה שה־Runtime חסר, שהתוסף עצמו פגום או שהבעיה היא דווקא GPU. גם אין די בקוד הזה כדי לקבוע ש־Defender הוא הסיבה. לפי [תיעוד Microsoft](https://learn.microsoft.com/en-us/deployedge/webview2-security-tools#preserve-default-access-control-lists-acls-on-the-apps-user-data-folder-udf), לתהליכי WebView2 המוגבלים נדרשת גישה מתאימה ל־Runtime ולתיקיית הנתונים; הצלחת כתיבה של תהליך אוצריא לבדו אינה מוכיחה שגם תהליכי הדפדפן מצליחים לגשת אליהם.

**הבדיקה המכריעה הבאה ודרך הטיפול:**

1. לקחת מניסיון כושל בבנייה מזוהה את רשומת `WebView2 creation failed` הקיימת: [היא כוללת גרסת Runtime, תיקיית נתונים, תהליכים המחזיקים בה ופרטי סביבה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/services/webview2_creation_diagnostics.dart#L176-L195). ה־HEAD כבר [בודק כתיבה בתיקיית `webview2` וב־`EBWebView`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/webview_environment_holder.dart#L97-L119), אבל זו בדיקת תהליך המארח ולא בדיקת כל תהליך־בן. אין צורך לשלוח את מסד הספרייה או להתקין שוב כל תוסף כדי לזהות שלב זה.
2. על המחשב שנכשל, לבדוק את הפעולה המדויקת שנדחתה ביצירת `msedgewebview2.exe` — באמצעות אירועי Windows/לוג האבטחה, ובמידת הצורך לכידת Process Monitor המסוננת לניסיון הפתיחה ול־Access denied. אם הרשומה מצביעה על הרשאות תיקיית Runtime/UDF ששונו, לתקן אותן לפי תצורת ההתקנה וברירות המחדל של Microsoft; אם מדובר בכלל חסימת תהליך, לטפל בכלל הספציפי. אלה מסלולי טיפול מותנים בראיה, ולא קביעה שכבר זוהה אצל המדווח משאב חסום מסוים.
3. לבדוק ניסיון חוזר באותו חשבון לאחר תיקון הגורם שנמצא. יש להבחין בין הגדרת נתיב UDF שנדרסה בסביבה לבין הנתיב שהאפליקציה ביקשה, ובין מופע ישן המחזיק בפרופיל לבין חסימת גישה אחרת. אם אין אירוע מסביר, המינימום הבא הוא גרסת Runtime, בניית האפליקציה והרשומה הנ״ל, כדי להכין שחזור קטן של יצירת controller עם אותן הגדרות ונתיב.

**רגרסיה:** בקרות נפרדות לכשל יצירת סביבה, כשל composition עם גיבוי HWND מוצלח, וכשל בשני ה־controllers. בכל מקרה נשמרים שלב וקוד מדויקים, אין טעינת תוכן על controller שלא נוצר, והמשתמש יכול לנסות שוב לאחר הסרת החסימה. יש לבדוק חנות ותוסף מקומי באותו מצב, שכן שניהם משתמשים במארח WebView; אין להסיק מהצלחת ההתקנה שהפתיחה הצליחה.

החקירה כאן מבוססת על הצילום, מסלול Dart→C++ הנעול וחוזה Microsoft. לא הורץ Windows של המדווח ולא הושג לוג הרשאות מהמחשב, ולכן **שלב הכשל מאובחן, אך מקור ה־Access denied ההיסטורי עדיין אינו מוכח**. לא נמצא PR המשויך ל־#4610, ואין בסיס לסמן את התקלה כמתוקנת.

<!-- otzaria-issue-audit:2026-11-28:4610 -->

