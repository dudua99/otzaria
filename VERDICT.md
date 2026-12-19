NOT READY
NEEDS REPORT: מדידה ב-Windows של ההרשאה להעלאת החלון (AllowSetForegroundWindow) ושל תוצאת SetForegroundWindow בזמן שהמנתב מעלה את היעד. את הסיבה המקורית של #6956 אי אפשר לקבוע בענן, ולפי כלל "לא מנחשים" לא כתבתי תיקון.
שלושת הממצאים של #7001 כבר לא קיימים ב-dev הנוכחי (upstream/dev ‏13c2e9f95). כולם היו בקוד ש-#7001 הוסיף ל-runner, והקוד הזה לא נכנס ל-dev:
(1) העלאה לפני שהמנתב מפענח את הקישור: ב-dev המופע השני לא מעלה שום חלון כשקישור נכתב לתור. windows/runner/main.cpp בתוך wWinMain: ‏`if (!queued_uri) BringWindowToFront(running_window);` (מאז 7fcbd9194, ‏ypl, ‏22.10). ההעלאה קורית רק במנתב, אחרי ExternalUriRouter.parseUri. "חלון חדש" לא מעלה חלון קיים (externalActionRaisesWindow ב-main_window_screen.dart), וקישור שנדחה חוזר עם false לפני _bringWindowToFront.
(2) מועמד לפי סדר Z: ב-dev אין מועמד ב-runner. היעד נבחר ב-Dart בלבד (_routeDrainedUri / _viewWindowTarget לפי LastActiveWindow, מאז 466c0a6d5), והיעד מעלה את עצמו (raiseSelf לראשי, window.show+focus לחלון Dart).
(3) ‏ShowWindow(SW_RESTORE) סינכרוני: הוחלף ב-ShowWindowAsync ב-3cf25249c (PR #7420 שלנו, מוזג 16.12). המסלול הזה רץ רק בפתיחה שנייה בלי קישור.
לכן PR חדש "שמטפל בשלושת הממצאים" לא ישנה התנהגות. בתור ל-6956v3 נכתב שמתחילים מ-6956v2 ‏@ 9fc41375c, אבל הענף fix/link-raises-window-6956-v2 צומצם ל-3cf25249c ומוזג כ-#7420. האבחון ו-activation_gate.h של v2 לא נכנסו.
אם המתחזק רוצה בדיקות שנועלות את (1) ו-(2): ב-b77eff138 (עדיין אפשר להביא מ-origin לפי SHA) יש את activation_gate.h ואת activation_gate_test.cpp, עם בדיקה לכל ממצא. אפשר להעביר אותן ל-PR של בדיקות בלבד. צריך להחליט על זה, כי זה לא מתקן את #6956.
מה נשאר פתוח ב-#6956: וורד הוא תהליך החזית. המופע השני מעביר הרשאה ב-ASFW ויוצא. המופע הקיים מנקז את התור דרך watcher ומעלה את היעד ב-SetForegroundWindow. לא נמדד אם ההרשאה עדיין בתוקף בזמן ההעלאה.
מה לבדוק ב-Windows (בנייה מ-dev, אוצריא פתוחה מאחורי וורד, קישור otzaria://open/book/...):
1. חלון אחד: האם אוצריא עולה. אם לא, לרשום את ערך ההחזרה של AllowSetForegroundWindow במופע השני (ב-wWinMain) ושל SetForegroundWindow ב-raiseSelf (flutter_window.cpp), ואת הזמן מהכתיבה לתור עד _routeDrainedUri.
2. ראשי ממוזער (אחרי #7420): האם הוא משוחזר ועולה.
3. ריבוי חלונות, כשחלון Dart היה הפעיל האחרון: האם הוא עולה.
אפשר להשתמש בשורות האבחון "[#6956]" מ-b77eff138 כמו שהן לבנייה מקומית.
לא נוצר ענף קוד ולא נדחף קוד. אין הגדרה חדשה.
