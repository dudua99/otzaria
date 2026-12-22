## מה היה שבור
ב-Windows עם מסך מגע, נגיעה בשדה כתיבה (חיפוש, חיפוש ספר וכו') לא פותחת את מקלדת המגע, בניגוד לשאר התוכנות ב-Windows.

## הסיבה
זו לא רגרסיה: המנוע של Flutter ל-Windows מתעלם מ-`TextInput.show` ואין בו שום שימוש ב-InputPane — גם ב-Flutter 3.50.1 שבו האפליקציה נבנית. התיקון במנוע (flutter/flutter#193026) עדיין פתוח ב-22.12 (ה-ref `refs/pull/193026/merge` עדיין קיים), ולכן האפליקציה צריכה לבקש את המקלדת בעצמה.

## התיקון
- `lib/core/windowing/windows_touch_keyboard.dart` (חדש): מאזין לכל הנגיעות דרך מסלול גלובלי של `pointerRouter`. הקשה **באצבע או בעט** (בלי גרירה, עד `kTouchSlop`) שנוחתת על `RenderEditable` שאינו לקריאה בלבד, ושאחריה הפוקוס באמת עובר לאותו שדה — שולחת `show` בערוץ `otzaria/touch_keyboard`. כך, כפי שביקש palmoni5, יש הבחנה בין פוקוס אוטומטי לבין נגיעה מפורשת, כולל נגיעה חוזרת בשדה שכבר בפוקוס. פוקוס אוטומטי ולחיצת עכבר לא פותחים את המקלדת. כשהפוקוס עוזב את שדות הכתיבה נשלח `hide`.
- `windows/runner/touch_keyboard.cpp/.h` (חדש): `IInputPaneInterop::GetForWindow` של החלון העליון שבו נמצא הפוקוס (גם חלון משני, כל החלונות על אותו thread) ואז `IInputPane2::TryShow`/`TryHide`. WRL ו-ABI בלבד, בלי חריגות, כמו שאר ה-runner. כשל או Windows ישן מחזירים `false` בשקט.
- `flutter_window.cpp/.h`: ערוץ `otzaria/touch_keyboard` (show/hide בלבד); `CMakeLists.txt` ו-`.gitignore` (חריגה לשני הקבצים החדשים, כנדרש ב-`runner_sources_tracked_test`).
- `main.dart`: התקנה ב-Windows בלבד, אחרי `windowManager.ensureInitialized`.

אין הגדרה חדשה. כשהמנוע של Flutter יתמוך במקלדת המגע אפשר יהיה למחוק את השירות ואת הערוץ; עד אז קריאה כפולה ל-TryShow אינה מזיקה.

## בדיקות
- `test/core/windowing/windows_touch_keyboard_test.dart` (חדש, 10 בדיקות): אצבע ועט פותחים; עכבר לא; פוקוס אוטומטי לא; נגיעה חוזרת בשדה שבפוקוס פותחת שוב; שדה לקריאה בלבד לא; גרירה שמתחילה בשדה לא; נגיעה מחוץ לשדות לא; עזיבת הפוקוס סוגרת; מחוץ ל-Windows השירות לא מאזין. על upstream/dev הקובץ נכשל (אין מימוש), על הענף 10/10 עוברות — גם כשמריצים אותן עם `TargetPlatformVariant.only(TargetPlatform.windows)`, כלומר עם מחוות שדה הטקסט של Windows כמו באפליקציה.
- `flutter test -j 1 test/core/windowing test/installer`: בסיס 916 עוברות / 132 מדולגות / 1 נכשלת; ענף 926 / 132 / 1 (אותה בדיקה ב-`release_packaging_test.dart`, `ProcessException` של כלי שחסר בסביבה, נכשלת גם בבסיס; +10 = הבדיקות החדשות). `test/core/startup_watchdog_test.dart`: 17/17.
- `dart analyze` + `dart format` על הקבצים שנגעו בהם — נקי. `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.
- `git merge-tree` מול upstream/dev ומול 144 ה-PR האחרונים/הפתוחים — אין קונפליקט חדש.
- הקוד הנייטיבי נבדק בסביבה הזו רק תחבירית, על ידי מי שכתב את התיקון (`x86_64-w64-mingw32-g++ -fsyntax-only`, עם stub ל-`inputpaneinterop.h` שחסר ב-mingw). `RoGetActivationFactory` ו-`HStringReference` מקושרים דרך `windowsapp` שכבר נמצא ב-`target_link_libraries`, וה-thread הראשי מאותחל ב-`CoInitializeEx(COINIT_APARTMENTTHREADED)` ב-`main.cpp`. הקומפילציה האמיתית — ב-job "Build (Windows)" של ה-CI, וההתנהגות — רק במכשיר מגע אמיתי (ראו למטה).

<!-- SUITE -->

## צילומים
אין שינוי חזותי בממשק; מקלדת המגע היא של Windows, ולא ניתן להציג אותה מ-Linux.

## להחלטת המתחזקים
- palmoni5 כתב (2.12) שהנושא בטיפול במעלה הזרם. ה-PR הזה הוא פתרון בצד האפליקציה עד ש-flutter/flutter#193026 יגיע לגרסה יציבה — אם מעדיפים לחכות, אפשר לסגור.
- בדיקה במכשיר Windows עם מסך מגע לפני מיזוג: (1) נגיעה בשדה → המקלדת עולה; (2) נגיעה חוזרת אחרי סגירתה → עולה שוב; (3) autofocus → לא עולה; (4) עכבר → לא עולה; (5) נגיעה מחוץ לשדה → נסגרת; (6) חלון משני; (7) עם מקלדת פיזית מחוברת — האם TryShow מכבד את הגדרת Windows "When no keyboard attached".

Fixes #6563
