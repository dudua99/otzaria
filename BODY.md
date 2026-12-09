## מה השתנה לעומת #7001
#7001 נסגר בגלל שלושה ממצאים. הגרסה הזו נבנתה מחדש מ-dev ולא משתמשת בהעלאה ש-#7001 הוסיף ל-runner.

1. **העלאה לפני הניתוב.** ב-#7001 המופע השני העלה חלון ברגע שהקישור נכתב לתור, לפני שהמנתב פענח אותו. כך גם `otzaria://window/new`, או קישור שהמנתב דוחה, העלו חלון קיים. כאן המופע השני לא מעלה שום חלון כשיש קישור בתור. את ההחלטה הזו מחזירה `SecondaryInstanceWindowAction` ב-`activation_gate.h`, ונבדקת ב-`activation_gate_test.cpp`. ההעלאה היחידה קורית במנתב, אחרי `ExternalUriRouter.parseUri`: "חלון חדש" מעלה רק את החלון החדש, וקישור שנדחה לא מעלה כלום (`externalActionRaisesWindow`, כמו ב-dev).
2. **יעד אחר מזה שהמנתב בוחר.** המועמד של #7001 נבחר לפי סדר Z, בעוד שהמנתב בוחר לפי `LastActiveWindow`. כאן אין מועמד ב-runner בכלל. המנתב בוחר את היעד (`_viewWindowTarget`) והיעד מעלה את עצמו, לכן החלון שעולה הוא תמיד החלון שבו הקישור נפתח.
3. **`ShowWindow` סינכרוני מול המופע הקיים.** המופע השני כבר לא קורא ל-ShowWindow כשיש קישור. בהפעלה בלי קישור (פתיחה שנייה של אוצריא) שחזור הראשי הממוזער נעשה ב-[`ShowWindowAsync`](https://learn.microsoft.com/windows/win32/api/winuser/nf-winuser-showwindowasync), כדי שחלון תקוע לא יעכב את היציאה.

## איך החלון עולה
המופע השני מופעל מוורד, שהוא תהליך החזית, ולכן רשאי לקבוע את החזית. הוא מעביר את ההרשאה למופע הקיים ב-[`AllowSetForegroundWindow`](https://learn.microsoft.com/windows/win32/api/winuser/nf-winuser-allowsetforegroundwindow) ויוצא. המנתב במופע הקיים מעלה את היעד ב-`SetForegroundWindow`. לפי [התנאים של `SetForegroundWindow`](https://learn.microsoft.com/windows/win32/api/winuser/nf-winuser-setforegroundwindow#remarks), תהליך מקבל את החזית כשתהליך החזית העביר לו הרשאה. זו הדרך המתועדת היחידה לתהליך ברקע, ולכן לא נוספו עקיפות כמו AttachThreadInput או הקשות מדומות.

עדיין לא נמדד אם ההרשאה אובדת או פגה עד שהמנתב מגיע להעלאה. לכן נוסף אבחון ביומן (`debugPrint`, השורות מתחילות ב-`[#6956]`):
- המופע השני כותב לרשומה בתור את `foregroundGrant` (התוצאה של AllowSetForegroundWindow) ואת `queuedAtMs`.
- המופע הקיים רושם בניקוז `link drained: foregroundGrant=… waitedMs=…`, כלומר את ההרשאה ואת הזמן מהכתיבה עד הניתוב.
- המנתב רושם את היעד שבחר: `link target: main window`, או `Dart window <id>`.
- אחרי ההעלאה נרשם `raised main|Dart window: foregroundIsApp=…`: האם החלון שבחזית שייך לאוצריא, כלומר אם Windows קיבלה את ההעלאה או שנעילת החזית דחתה אותה. זו אותה בדיקה שכבר קיימת בדוח (`InputFocusDiagnostics.foregroundIsApp`), בלי עותק שני.

## תיקון נוסף
`raiseSelf` משחזר עכשיו גם חלון ראשי ממוזער. עד עכשיו קישור לראשי ממוזער השאיר אותו ממוזער. חלון Dart כבר שוחזר ב-`focus()`.

Refs #6956

## בדיקות
- `activation_gate_test.cpp` (נבנה עם `c++ -std=c++17 -Wall -Wextra -Werror`, כמו ב-CI): 5 בדיקות חדשות, אחת או יותר לכל ממצא, ושתיים לשדות האבחון. כולן עוברות בענף. גם על dev וגם על הראש של #7001 ‏(69b44b655) הבדיקות לא מתקמפלות, כי ההחלטה לא קיימת שם.
- `external_activation_queue_test.dart`: 3 בדיקות חדשות. הרשומה בדיוק כפי שה-runner כותב עדיין מנוקזת, ושורת האבחון נכונה, גם כשההרשאה נדחתה וגם ברשומה ישנה בלי השדות.
- ההחלטות על איזה חלון עולה כבר מכוסות ב-dev ולא השתנו: `external_activation_service_test.dart` (החלון שהיה פעיל אחרון מקבל את הקישור, "חלון חדש" עובר לראשי, בלי חלון גלוי הראשי מוצג) ו-`external_action_raise_test.dart`.
- כל הבדיקות שמייבאות את הקבצים ששונו (31 קבצים), `flutter test -j 1`: בענף 359 עברו, 0 נכשלו. ב-dev, עם קובץ הבדיקה של הענף, 349 עברו ונכשל 1: קובץ בדיקות התור לא מתקמפל, כי `queuedLinkDiagnostics` חסרה.
- בדיקה חוזרת בלתי תלויה (Flutter 3.50.1, ‏`flutter test -j 1`, 33 קובצי בדיקה שמייבאים את קבצי ה-Dart ששונו): בענף 524 עברו ו-0 נכשלו. ב-dev ‏(78925e2d5), עם קובץ הבדיקה של הענף, 514 עברו ונכשל 1, אותו קובץ שלא מתקמפל. `activation_gate_test.cpp` עם הפקודה של ה-CI: ‏18/18 בענף; על dev לא מתקמפל.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים ששונו. `ui_lint` זהה ל-dev. אין התנגשות מול dev, ואין התנגשות חדשה מול אף אחד מ-46 ה-PR הפתוחים.

<!-- SUITE -->
