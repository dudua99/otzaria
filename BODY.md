## הבעיה
ב-#8458 הדגימה היחידה הראתה את ה-thread הראשי ממתין 13.6 שניות, בלי CPU, בתוך `NtUserMessageCall` ← `RealDefWindowProcW` ← `uxtheme OnDwpSysCommand` ← `DefWindowProcW` ← ה-window proc שלנו, כלומר בזמן טיפול ב-`WM_SYSCOMMAND` (מזעור/שחזור/הגדלה/הזזה/תפריט). רשומת התקיעה לא אומרת איזו פקודה רצה, וגם לא למי ה-UI ממתין, ולכן אי אפשר לדעת מה גרם לה.

## מה נבדק על Windows אמיתי
הבדיקה רצה על windows-2025 ב-workflow זמני (הענפים כבר נמחקו). קראתי ל-`DefWindowProc(WM_SYSCOMMAND)` מה-thread הראשי בזמן שחלון אחר, שמחובר לחלון הראשי, לא שולף הודעות 10 שניות:

| חלון מחובר שאינו שולף | SC_MINIMIZE | SC_MAXIMIZE | SC_RESTORE (מהגדלה) |
|---|---|---|---|
| popup בבעלות החלון, מתהליך אחר | **9.8 שניות** | **9.8 שניות** | **9.8 שניות** |
| popup בבעלות החלון, מ-thread אחר באותו תהליך | **9.8 שניות** | **9.8 שניות** | **9.8 שניות** |
| WS_CHILD מתהליך אחר | 16ms | 0 | 0 |
| בלי חלון נוסף | 0 | 0 | 0 |

ה-stack בחסימה זהה לדיווח: `NtUserMessageCall ← RealDefWindowProcWorker ← RealDefWindowProcW`. אחרי 6 שניות `IsHungAppWindow` מחזיר TRUE. `GetThreadWaitChain` מ-thread צדדי מראה במדויק: ה-thread הראשי ← SendMessage ← ה-thread של ה-popup (וב-popup מתהליך אחר, גם ה-pid שלו).

השערת ה-WebView2 **לא אומתה**. בדקתי WebView2 158 במצב חלון ובמצב composition (המצב שבו התוסף שלנו משתמש). בכל אחד מהם השהיתי פעם את תהליך הדפדפן, פעם את ה-GPU, פעם את ה-renderer ופעם את כולם יחד, וגם הרצתי renderer עסוק בלולאת JS. אף פקודת מערכת לא נחסמה. במצב composition אין לחלון שלנו שום חלון מתהליך הדפדפן. גם תפריט הקשר, רשימת `<select>` ו-tooltip פתוחים שייכים לחלון של הדפדפן עצמו ולא לחלון שלנו, ומזעור כשהדפדפן מושהה לקח 15ms. בקוד ה-runner אין חלון בבעלות החלון הראשי ב-thread אחר: חלון הפתיחה וחלון תצוגת הגרירה אינם בבעלות החלון הראשי. לכן לא הוכח מקרה בקוד שלנו, ואין כאן תיקון התנהגות.

## השינוי: אבחון לדיווח הבא
- `hang_monitor::SysCommandScope` עוטף את הטיפול בהודעה ב-`FlutterWindow::MessageHandler`. הוא שומר את `WM_SYSCOMMAND` האחרון, את הזמן שבו התחיל, ואם הטיפול בו עדיין רץ.
- הרשומה `App hang` מקבלת שתי שורות חדשות, לפני ה-Stack:
  - `Last system command: SC_MINIMIZE (0xF020), 5908ms ago, still running`
  - `UI wait chain: thread 4996 (blocked) -> SendMessage -> thread 3936 (blocked)`. כשהיעד בתהליך אחר נוספים שם קובץ התהליך וה-pid, למשל `thread 7 in msedgewebview2.exe pid 200`.
- שרשרת ההמתנה נאספת ב-WCT סינכרוני, ב-thread נפרד שה-watcher ממתין לו עד שנייה. אם עבר הזמן, נכתב `not available` והשאילתה ממשיכה לבד. השאילתה לעולם לא רצה על ה-thread הראשי. לא נרשמים טקסט של הודעות או כותרות של חלונות.
- הקוד החדש נמצא ב-`windows/runner/ui_wait_chain.h`. הקובץ נוסף לחריגות ב-`.gitignore`.

הקוד לא משנה שום התנהגות. התוספת היחידה בזמן ריצה היא השוואה אחת בכל הודעה של החלון הראשי.

Refs #8458. הסיבה עצמה עדיין לא ידועה. את התיקון יהיה אפשר לעשות רק אחרי דיווח חדש עם שתי השורות האלה.

## בדיקות
- `test/windows/ui_wait_chain_test.cpp` (בדיקה חדשה):
  - עיצוב השורות. רץ בכל מערכת, ונוסף כצעד ב-job של Analyze.
  - ב-Windows גם התרחיש האמיתי: popup בבעלות החלון, ב-thread שאינו שולף. הבדיקה מוודאת שמזעור נחסם ושהשרשרת מציינת את ה-thread הזה. נוסף כצעד MSVC ב-job של Windows, באותה תבנית כמו `activation_gate_test`.
  - על הענף ב-windows-2025: 8/8 ok (המזעור נחסם 4016ms, והשרשרת הייתה `thread 4264 (blocked) -> SendMessage -> thread 2464 (blocked)`). ב-Linux: 6/6.
  - על הבסיס הבדיקה לא מתקמפלת, כי `ui_wait_chain.h` לא קיים.
- הרצה מקצה לקצה על windows-2025: קימפלתי את `hang_monitor.cpp` האמיתי עם דגלי ה-runner (`/W4 /WX /utf-8 _HAS_EXCEPTIONS=0`). תקיעת מזעור של 13.9 שניות כתבה ל-errors.txt את `Last system command: SC_MINIMIZE (0xF020), 5908ms ago, still running` ואת השרשרת שלמעלה.
- `flutter test -j 1 test/core/startup_watchdog_test.dart test/installer/runner_sources_tracked_test.dart test/app_report/app_hang_report_test.dart`: ענף 38 עברו, 0 נכשלו, 0 דולגו; בסיס 38 עברו, 0 נכשלו, 0 דולגו.
- `python -m unittest tool.ci.test_checkout_flutter_sdk`: עבר (5) בענף ובבסיס.
- אין קבצי Dart בשינוי, ולכן analyze, format ו-ui_lint לא רלוונטיים.

<!-- SUITE -->
