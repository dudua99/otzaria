## מה השתנה
בקובץ `test/plugins/services/webview2_creation_diagnostics_test.dart` תוקנה בדיקה אחת שנכשלה לסירוגין. לא נגעתי בקוד ייצור.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כראוי כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 3fdae1dee | `webview2_creation_diagnostics_test.dart:413` 'logged folder conflict adds a holders entry after it' | `logPluginWebViewFailure(..., creationFailure: true)` → `WebView2CreationDiagnostics.recordCreationFailure` (`plugin_webview_failure_log.dart:36`). בייצור: כשל ביצירת WebView2 של תוסף, ונסיגה ל-HWND (`logPluginWebViewHwndFallback`) | הבדיקה המתינה לאירוע אחד בלבד (`Future.delayed(Duration.zero)`) אחרי שה-runner הסתיים. אבל `_record` מצנזר את הרשומה ב-`Isolate.run` (`_redactLog`) לפני שהוא מכניס אותה לתור של errors.txt. לכן הקריאה ל-errors.txt הקדימה לפעמים את רשומת המחזיקים, ו-`holdersAt` יצא ‎-1. על upstream/dev בלי שינוי הבדיקה נכשלה ב-5 מתוך 8 הרצות. | אין. זו הבדיקה היחידה של הרישום דרך `logPluginWebViewFailure` ושל הסדר בין שתי הרשומות. | חוזקה: הבדיקה ממתינה עד שרשומת המחזיקים מופיעה ב-errors.txt (עד 300 פעמים של 10ms), ורק אז בודקת את הסדר. בענף היא עברה ב-8 מתוך 8 הרצות. מוטציה: `_record` לא מוסיף את רשומת המחזיקים. הבדיקה החדשה נכשלת. |

## בדיקות
- הבדיקה לבדה (`--plain-name`), 8 הרצות: בבסיס (upstream/dev 6693398b7) 3 עברו ו-5 נכשלו. בענף 8 עברו.
- תיקיית `test/plugins/services/` כולה, Flutter 3.50.1, שתי הרצות בענף: 2264 עברו, 0 נכשלו, 12 דולגו. בבסיס יש אותו מספר בדיקות, אבל הבדיקה הזו נכשלת בו לסירוגין.
- כיסוי (`--coverage` על הקובץ): 833 שורות lib מכוסות בבסיס ובענף, אותה קבוצה בדיוק.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/ (קובץ אחד).

<!-- SUITE -->
