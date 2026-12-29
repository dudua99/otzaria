## QA ל-#8442 (fix/ctrl-tab-focus-after-plugin-8442 @ bb69255a2): לא מוכן

התיקון מוסיף ל-listener של החלפת הכרטיסייה ב-`lib/tabs/reading_screen.dart` את התנאי `_blurredByPlugin && appIsActiveNow() && !paneShowsPlugin(...)`. ב-Windows, כשהפוקוס בתוך ה-WebView של התוסף, `appIsActiveNow()` הוא כנראה false:

- `windows_lifecycle_manager.cc` (Flutter 3.50.1): `UpdateState` מחזיר `kInactive` כש-`focused_windows_` ריק. הרשימה מתעדכנת רק מ-`WM_SETFOCUS`/`WM_KILLFOCUS`.
- `flutter_window.cc`: ‏`WM_KILLFOCUS` על ה-view מפיק גם `ViewFocusState.unfocused` וגם kUnfocus ל-lifecycle.
- ה-runner של אוצריא לא מעביר את החלון העליון ל-`ProcessExternalWindowMessage`, ולכן ה-view הוא החלון היחיד שנספר.

המסקנה: כשהתוסף לוקח את המקלדת, ה-view מאבד פוקוס והאפליקציה מדווחת `inactive`. במעבר הכרטיסייה התנאי נכשל, וההתנהגות זהה ל-dev. הבדיקה החדשה מדמה מצב של unfocused עם resumed, וזה לא קורה ב-Windows. הבדיקה "האפליקציה ברקע" היא הרצף האמיתי.

כיוון אפשרי: במקום lifecycleState, לבדוק ב-Win32 שהחלון העליון שלנו בחזית (`GetForegroundWindow` מול `GetAncestor(GA_ROOT)`). כך פוקוס ב-WebView בתוך החלון יחזור ל-Flutter, ומעבר לאפליקציה אחרת לא יגרום לחטיפת פוקוס.

## בדיקות
- `test/tabs/reading_screen_text_input_focus_test.dart`, ‏`flutter test -j 1`: בענף 25 עברו. עם `reading_screen.dart` של dev: ‏23 עברו, 2 נכשלו.
