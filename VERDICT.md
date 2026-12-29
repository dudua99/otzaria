NOT READY
WINDOWS-CHECK: ב-Windows אמיתי מהענף: תוסף בכרטיסייה 2 וספר שכבר נפתח בכרטיסייה 1. לוחצים בתוך התוסף, ואז Ctrl+Shift+Tab ושוב Ctrl+Shift+Tab. רושמים ב-debugPrint את WidgetsBinding.instance.lifecycleState בתוך ה-listener של currentTab ב-reading_screen.dart. צפוי לפי קוד המנוע: inactive, כלומר התיקון לא נכנס לפעולה.
QA בלתי תלוי של fix/ctrl-tab-focus-after-plugin-8442 @ bb69255a2. לא דחפתי קומיטים.
הסיבה: התנאי appIsActiveNow() שהתיקון מוסיף כנראה false בדיוק בתרחיש של הבאג ב-Windows. לא הרצתי Windows, אבל קוד המנוע חד:
- Flutter 3.50.1, engine/src/flutter/shell/platform/windows/windows_lifecycle_manager.cc, ‏UpdateState: כש-focused_windows_ ריק המצב הוא kInactive. הרשימה מתעדכנת רק מ-WM_SETFOCUS/WM_KILLFOCUS.
- flutter_window.cc שורות 734–739: ‏WM_KILLFOCUS על חלון ה-view של Flutter שולח kUnfocus גם ל-lifecycle וגם כ-ViewFocusEvent unfocused (שורות 429–433). זה אותו אירוע שהתיקון מסתמך עליו.
- ה-runner של אוצריא (windows/runner) לא קורא ל-ProcessExternalWindowMessage, וגם אף plugin ב-pub-cache לא קורא לו. לכן החלון העליון לא נספר, ו-view של Flutter הוא החלון היחיד ב-focused_windows_.
- כשה-WebView של התוסף מקבל את המקלדת (חלון-בן CustomPlatformView, כמו שכתוב ב-WINDOWS-CHECK של המחבר), ה-view מקבל WM_KILLFOCUS. ‏focused_windows_ מתרוקן ו-lifecycleState נהיה inactive. ב-listener ‏appIsActiveNow() מחזיר false, ולכן _viewBlurred לא מתאפס ואין בקשת פוקוס, כמו ב-dev.
- הבדיקה החדשה מדמה "תצוגה לא ממוקדת + lifecycle resumed", מצב שלא קורה ב-Windows. הבדיקה "האפליקציה ברקע — הפוקוס לא נחטף" (unfocused + inactive) היא בדיוק הרצף האמיתי של פוקוס בתוסף, והיא מוודאת שהפוקוס לא חוזר.
כיוון אפשרי (להחלטת המחבר): להבדיל בין "הפוקוס ב-WebView בתוך החלון שלנו" ל"אפליקציה אחרת" לפי Win32. למשל GetForegroundWindow() שווה לשורש של החלון (GetAncestor(GA_ROOT)), כמו _focusFlutterViewWin32 בקובץ plugin_webview_focus.dart. זה במקום lifecycleState. בדיקה שתדמה את המנוע: unfocused ואחריו inactive, וחזרה לספר. הפוקוס צריך לחזור רק כשהחלון העליון שלנו בחזית.
מה בדקתי ונכון: test/tabs/reading_screen_text_input_focus_test.dart: בענף 25/25. עם lib/tabs/reading_screen.dart של dev ‏23 עברו ו-2 נכשלו (שתי החדשות). זה תואם למחבר. השינוי ב-lib קטן ובמקום אחד. ‏isActiveWindow עדיין חוסם חלון שני.
לא הרצתי את 90 הקבצים, merge-tree ו-ui_lint: אין טעם לפני שהתנאי מתוקן.
בדיקה חזותית: לא רלוונטי. בדיקה ב-Windows: חובה (שורה 2).
