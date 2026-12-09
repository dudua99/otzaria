## Windows: renderer תקוע או WebView שנהרס לא משאירים את הפוקוס בחלון התוסף

Refs Otzaria/otzaria#6730

### מה היה שבור
בדיווח #6730 גלגלת העכבר הפסיקה לעבוד בכל אוצריא, עד שהתוכנה הופעלה מחדש. בדוח מהתוכנה יש לפני כן שתי שורות "Plugin WebView process gone" של התוסף com.beit-hamikdash.rishon-3d-model, ובשתיהן `RENDER_PROCESS_UNRESPONSIVE`, `Reason: UNRESPONSIVE` ו-`ExitCode: 259` (STILL_ACTIVE). כלומר ה-renderer נתקע ולא יצא. הדיווח נשלח 33 שניות אחרי הפעלה מחדש, ולכן התקלה הייתה בסשן הקודם, זה שבו ה-renderer נתקע.

כשתוסף ממוקד, הפוקוס של Windows נמצא בחלון הקלט של WebView2, שנמצא מתחת לחלון ה-host של ה-WebView. גלגלת ומקשים שנשלחים לחלון הממוקד לא מגיעים ל-Flutter. בשני מסלולים הפוקוס נשאר שם:
1. **renderer שלא מגיב.** ב-`RENDER_PROCESS_UNRESPONSIVE` הפלאגין רק מעביר את האירוע ל-Dart (מאז 159a80187), ואוצריא רק רושמת אותו בלוג. חלון הקלט של הדף התקוע נשאר עם הפוקוס.
2. **WebView שנהרס.** `~InAppWebView` הורס את חלון ה-host (`DestroyWindow`, מאז ab869e970) בלי להחזיר את הפוקוס להורה. כשהחלון הממוקד נהרס, Windows לא מעביר את הפוקוס לחלון של Flutter. זה המסלול של ההתאוששות באוצריא אחרי נפילה (`_onWebViewGone` → `_releaseWebView`), וגם של סגירת לשונית התוסף.

החזרת הפוקוס כבר קיימת במקום אחד: `syncHostWindowVisibility`, כשחלון ה-host מוסתר במצב HWND (d69ed975b). בשני המסלולים האלה היא חסרה.

### התיקון
- `releaseFocusFromHost(host)` ב-`native_focus.h`: אם הפוקוס נמצא ב-host או בחלון שמתחתיו, הפונקציה מעבירה אותו להורה, כלומר לחלון של Flutter. אחרת היא לא עושה כלום.
- הפונקציה נקראת ב-`RENDER_PROCESS_UNRESPONSIVE`, ב-`~InAppWebView` לפני `Close` ו-`DestroyWindow`, וב-`syncHostWindowVisibility`, שבה היא מחליפה את התנאי שהיה כתוב שם בשורות.
- אין שינוי ב-Dart ואין הגדרה חדשה. הדף התקוע לא נטען מחדש אוטומטית: רק הפוקוס חוזר, והמשתמש יכול לסגור את הלשונית או לטעון אותה מחדש.

### בדיקות
- `NativeFocus.ReleaseFocusReturnsItToTheFlutterView` ב-`native_focus_test_cases.h` ובקובץ ה-main שלו, ומחובר ל-`flutter_inappwebview_windows_plugin_test.cpp`. הבדיקה בונה חלונות Win32 אמיתיים: Flutter view, ‏host וחלון קלט, ועוד host עם חלון קלט. היא בודקת שפוקוס שנמצא בחלון הקלט או ב-host עובר ל-Flutter view, ושפוקוס של מופע אחר או של Flutter נשאר במקומו.
- קומיט הבדיקה לבדו (על fece9ff3e) לא מתקמפל, כי `releaseFocusFromHost` לא קיימת. עם התיקון הבדיקה מתקמפלת נקי ב-mingw-w64 g++ עם `-Wall -Wextra`. ההרצה עצמה צריכה Windows, ותתבצע ב-CI ‏`Windows WebView checks` (ctest). Wine לא עלה בסביבת הענן.
- בדיקה עצמאית (QA): הפאץ' חל נקי על fece9ff3e (`git am`). `native_focus_test_main.cpp` עם `x86_64-w64-mingw32-g++ -std=c++17 -Wall -Wextra`: על הבסיס עם קומיט הבדיקה בלבד — שגיאת קומפילציה `'releaseFocusFromHost' was not declared`; עם התיקון — מתקמפל בלי אזהרות.
- קוד Dart לא השתנה, ולכן בדיקות Dart לא מושפעות.
- אין קונפליקט מול main של הפורק. אין PR פתוח בפורק, והענף הישן היחיד שנוגע באותם קבצים (`y-ploni/webview-4124-core-integration`) מתנגש כבר עם הבסיס.

### בדיקה ידנית ב-Windows
1. לפתוח את התוסף com.beit-hamikdash.rishon-3d-model, או תוסף אחר, בלשונית וללחוץ בתוכו.
2. לגרום ל-renderer שלו להיתקע: ב-DevTools להריץ `while(true){}`, או להשהות את תהליך ה-renderer ב-Resource Monitor (Suspend). לחכות לשורה `RENDER_PROCESS_UNRESPONSIVE` בלוג.
3. לעבור ללשונית ספר ולגלול בגלגלת. לבדוק גם בלי לעבור לשונית, מעל אזור של Flutter. לבדוק פעם כשההגדרה של Windows "Scroll inactive windows when I hover over them" מופעלת ופעם כשהיא כבויה.
4. מסלול נוסף: ללחוץ בתוך התוסף ולסגור את הלשונית שלו בקיצור מקלדת. אחר כך לבדוק גלגלת ומקשים בספר.

<!-- SUITE -->
