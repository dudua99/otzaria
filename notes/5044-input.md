# #5044 [דיווח מהתוכנה] תוספים לא עובדים.
filed: 2026-11-13 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

קוד שגיאה: PlatformException(0, Cannot create the InAppWebView instance! HRESULT 0x80070002 The system cannot find the file specified., null, null)

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Home" 10.0 (Build 22631) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/f9c02dd7-aeef-4168-a4f9-a95dd8cc4a3b)

<!-- app-report: f9c02dd7-aeef-4168-a4f9-a95dd8cc4a3b -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T19:58:
<!-- otzaria-issue-audit:2026-11-28:5044 -->
### הכשל הוא ביצירת מנוע WebView2; צריך לזהות את שלב היצירה שנכשל

עקבתי אחרי נוסח השגיאה אל המימוש הנייטיבי של ספריית WebView ב־Windows, ב[קומיט הנעול של האפליקציה הנוכחית](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/pubspec.lock#L610-L618). [`Cannot create the InAppWebView instance`](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/in_app_webview/in_app_webview_manager.cpp#L300-L355) נפלט כאשר יצירת המופע לא הושלמה. [מסלול היצירה](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/in_app_webview/in_app_webview.cpp#L103-L197) כולל גם יצירת סביבת WebView2 וגם יצירת controller; השגיאה שסופקה אינה כוללת שם שלב, ולכן אינה מזהה לבדה איזה מהם נכשל. היא אינה כוללת שם של קובץ ספר או קובץ התוסף שחסר.

לפי [חוזה Microsoft של יצירת סביבת WebView2](https://learn.microsoft.com/en-us/microsoft-edge/webview2/reference/win32/webview2-idl?view=webview2-1.0.4258.31#createcorewebview2environmentwithoptions), `0x80070002` (`ERROR_FILE_NOT_FOUND`) בשלב הזה משמעו שהתקנת מנוע מתאימה לא נמצאה. גם נתיב מנוע שנעקף באמצעות משתנה סביבה או מדיניות יכול להשפיע על האיתור. זה הופך בדיקת Runtime לצעד הראשון, אך מאחר שבדיווח חסר שם שלב היצירה, אין ראיה מספקת לקבוע שהמנוע פשוט לא הותקן במחשב.

**מה כבר קיים ב־HEAD:** לפני פתיחת תוסף, [נבדקים זמינות ה־Runtime ויכולת הכתיבה בתיקיית הנתונים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/plugin_tab_page.dart#L1061-L1080). [בדיקת הגרסה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/webview_environment_holder.dart#L55-L71) קוראת ל־`getAvailableVersion`, ואם אין גרסה מזוהה מופיע [מסך התקנה ו״בדוק שוב״](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/plugin_tab_page.dart#L677-L686). המסך מפנה ל[מתקין הרשמי של Microsoft](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/plugin_webview2_missing_view.dart#L11-L14). לכן אין צורך לייצר מנגנון התקנה מקביל. עם זאת, בדיקת הגרסה [מחזירה null גם בכשל של קריאת ה־API](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/webview_environment/webview_environment_manager.cpp#L243-L249), ולכן תוצאת null כשלעצמה אינה הוכחה עצמאית לכך שהמוצר לא מותקן כלל.

**הטיפול לפי תוצאת הבדיקה:**

1. בבנייה מזוהה של האפליקציה, לבדוק את גרסת WebView2 שהתגלתה ואת השגיאה המלאה. המימוש הנוכחי מוסיף את שלב היצירה, והאבחון [שומר גרסת Runtime ופרטי כשל יצירה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/services/webview2_creation_diagnostics.dart#L176-L193). אלה שני הנתונים המינימליים החסרים כאן.
2. אם לא נמצא Runtime תקין, להשתמש בהתקנה/תיקון של Evergreen WebView2 לפי [הנחיות ההפצה של Microsoft](https://learn.microsoft.com/en-us/microsoft-edge/webview2/concepts/distribution), ואז ״בדוק שוב״. אם מוגדר `WEBVIEW2_BROWSER_EXECUTABLE_FOLDER`, צריך לבדוק שהוא מצביע למנוע תקין ובהתאם לתצורת ההתקנה; אין לשנות מדיניות ארגונית אוטומטית.
3. אם הגרסה כן מזוהה והיצירה עדיין מחזירה `0x80070002`, להשתמש בשם השלב ובנתיב המנוע בפועל כדי לבדוק התקנה חלקית/נתיב שגוי או כשל מאוחר ביצירת controller. אין להסיק מהמספר לבדו שניקוי נתוני התוסף, שינוי GPU או התקנה מחדש של ספריית הספרים יתקנו זאת. אם בדיקת הזמינות עצמה נכשלת, יש לשמר את קוד הכשל באבחון במקום לתאר כל כשל כזה כ״Runtime לא מותקן״.

**רגרסיה:** מחשב ללא Runtime צריך להציג הכוונה לפני ניסיון יצירת WebView; לאחר התקנה וניסיון חוזר אותו תוסף צריך להיפתח. בבקרות של נתיב מנוע לא תקין ושל כשל controller כאשר Runtime זמין, יש לשמור את השלב וה־HRESULT ולהציג אבחון מתאים. יש לוודא שגם מופעי הרקע אינם חוזרים בלולאה על יצירה שנכשלת.

זו בדיקת מסלול Dart→תלות C++ נעולה→חוזה API של Microsoft. לא הופעל Windows של המדווח ולא שוחזרה התקנתו, ואין כאן קביעה שהתקלה כבר תוקנה. כרגע האבחון הממוקד ביותר הוא כשל אתחול WebView2, עם בדיקת איתור מנוע כצעד ראשון ועם חסר מדויק של שלב הכשל והגרסה המזוהה.

