# #7881 (סבב 7881z) — יציאה ממסך מלא: ציור מוזז, hit-test נכון

**אי אפשר לבדוק את זה בענן. הוכן סקריפט מדידה לבדיקה ב-Windows, וכתוב מה כל תוצאה מוכיחה.**

## בדיקה מקומית ב-Windows
7881z (worker 99-U7). קוד בלבד, upstream/dev ‏f4a5074dc ו-window_manager של Otzaria ‏181407ed0. אי אפשר לשחזר Windows בענן. חוזר על 7881-fix ומוסיף את מה שלא נבדק שם:
- היציאה ב-SetFullScreen(false) (window_manager.cpp:615–650) מחולקת לשני ענפים:
  - חלון שאינו מוגדל: מוחזרים רק גבולות ההורה. את הילד FLUTTERVIEW מזיז WM_SIZE של ה-runner (win32_window.cpp:213, ‏MoveWindow לאזור הלקוח).
  - חלון מוגדל (IsZoomed): FLUTTERVIEW מוזז ידנית לפי GetClientRect, ואז SC_MAXIMIZE נשלח ב-PostMessage.
  - ב-WM_SIZE ‏SIZE_RESTORED ה-plugin קורא ל-ForceChildRefresh (window_manager_plugin.cpp:306). הקריאה מטפלת ב-GW_CHILD הראשון בלבד, ולא מחפשת FLUTTERVIEW.
- הסימפטום: ה-hit-test נכון והתמונה מוזזת. זה אומר שעץ Flutter והמטריקות נכונים, והמשטח המוצג לא. הבדיקה ב-#7679 (19.12, ‏26300 @125%) מדדה רק את גבולות ההורה ולא את הילד. לכן המדידה בסקריפט היא מה שחסר.
- הדוח של האפליקציה לא רואה את זה: frameState (flutter_window.cpp:851), שרץ ב-_checkMainFrame גם ב-onWindowLeaveFullScreen (window_listener.dart:277), מודד רק את clientTop מול captionHeight של ההורה, ולא את מלבן FLUTTERVIEW. הצעה (לא מומשה, צריך C++ וקומפילציה ב-Windows): להוסיף ל-frameState את מלבן הילד, ולרשום 'child rect mismatch'.
- דומה ל-#7679 (אותו מסלול ואותה גרסה מקומית 99803). מומלץ לאחד שם. שאלות למדווח כבר נשלחו במייל (21.12).
Refs #7881, #7679
