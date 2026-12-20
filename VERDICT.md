READY
WINDOWS-LOCAL-CHECK: בענף diag/link-target-6956v4 ‏@ 31db6c123 (התיקון מעל שורות האבחון של 35c7f4356, fast-forward). להריץ שוב את S/win1812 fg6956d: חלון שני מ-otzaria://window/new כשהאפליקציה החלופית בחזית, ללחוץ על פס הכותרת של החלון השני, לעבור לאפליקציה החלופית, ואז otzaria://open/book/3860. מיד אחרי הלחיצה צריכה להופיע "[#6956] activateWindow window-view-2" עם _onPointerDown במחסנית. אחרי הקישור צריך להופיע last=window-view-2 ו-"window window-view-2 view=true dispatched OpenBookAction handled=true".
ענף ה-PR: fix/view-window-click-activates-6956 ‏@ af60cb3aa על upstream/dev e928f85bb. יש בו 2 קומיטים: הבדיקה ואחריה התיקון. אין בו שורות אבחון.
כותרת ה-PR: תיקון issue #6956 — קישור חיצוני נפתח בחלון שנלחץ אחרון
השורש, עם file:line:
- ב-Flutter 3.50.1 ‏_window_win32.dart:417-419: ‏isActivated = GetForegroundWindow()==hwnd. בשורות 558-559 יש notifyListeners רק ב-WM_SIZE/WM_ACTIVATE. ההודעה מגיעה סינכרונית: host_window.cc HandleMessage, אחר כך window_manager.cc:142-195, ואחר כך ‏_onMessage.
- view_window_scope.dart:88-108 מסמן חלון רק לפי ההודעה הזו.
- הפירוש: החלון שנפתח ברקע נעשה החלון הפעיל של ה-thread. זה מסביר את שש השורות activated=false בשלב 1. לחיצה רק מחליפה את ה-thread שבחזית, ולא נשלח WM_ACTIVATE חדש. אחרי WA_INACTIVE, ‏SetForegroundWindow כן שולח אותו (שלבים 4 ו-6). הפירוש מתאים לכל 8 השלבים שנמדדו. את הצד של win32 עצמו אי אפשר להריץ ב-Linux, ולכן צריך את הבדיקה ב-Windows למעלה.
- התיקון לא תלוי בפירוש הזה. ‏PointerDown בתצוגה של חלון Dart קורא ל-AppWindowKeys.activateWindow. לחיצה בחלון היא תמיד הפעלה שלו. אין טיימר ואין הגדרה חדשה.
- זו לא רגרסיה: הסימון לפי הבקר בלבד קיים מאז e61caad7a ו-b28d4ec75.
בדיקות: test/core/windowing + test/app_scope עם ‎-j 1. בענף 500 עברו ו-2 דולגו. על dev ‏499 עברו ו-2 דולגו. הבדיקה החדשה נכשלת על dev (LastActiveWindow נשאר primary).
analyze ו-format נקיים, ו-ui_lint יצא 0. בדקתי merge-tree מול 27 ה-PR-ים הפתוחים: אין קונפליקט חדש.
החלון הראשי (התאום): ההפעלה שלו באה מ-onWindowFocus של window_manager. אין לו את אותו מצב, כי הוא כבר לא החלון הפעיל של ה-thread כשנפתח חלון שני. לא שיניתי אותו.
C1 (window/new לא עולה לחזית) לא נכלל בתיקון, כמו ב-6956v4.
אין שינוי ויזואלי, ולכן אין צילומים.
