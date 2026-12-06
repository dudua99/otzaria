READY
QA בלתי תלוי לפאץ' הפורק Otzaria/flutter_inappwebview (prbody/6737f-fix). PR #81 בפורק כבר פתוח, והעץ שלו (523012e78) זהה לחלוטין ל-fork.patch שהוחל על master 06b0949577.
כותרת: תיקון: תוכן שבמרכזו טקסט לא נספר ככיסוי — TextSpan בנתיב הפגיעה החזיר קבוצה ריקה (Otzaria/otzaria#6737). Refs Otzaria/otzaria#6737.
שורש: אומת. ב-coveringAncestorsAt, יעד TextSpan ראשון בנתיב → ancestor=null → קבוצה ריקה → contains() false. מקור הבאג 5b6a84485, שהחליף את isCoveredAt. התיקון מדלג על יעד שאינו RenderObject, והפסקה שבאה אחריו נותנת את האבות. התיקון הוא הכי מצומצם (3+/3-), ולא נמצאה דרך עם פחות שורות.
רגרסיות: centerCovered (!= null) לא השתנה. נתיב ריק או נתיב עם RenderView בלבד מחזירים את אותו ערך כמו קודם. TextSpan בתוך התצוגה עצמה מגיע עכשיו ל-box ומחזיר null (בעבר הוחזר {}, כלומר "מכוסה"), וזה שיפור. ה-binding שבסוף הנתיב אף פעם לא מגיעים אליו, כי RenderView קודם לו.
בדיקות חבילת windows, flutter test -j 1, Flutter 3.47.9:
  - הענף: 280 עברו, 0 נכשלו.
  - הבדיקות החדשות על lib של 06b0949577: 278 עברו, 2 נכשלו (a painted label whose center is text, וגם a tooltip that does not ignore pointers). כך הוכח שהבדיקות נכשלות בבסיס.
  - הבסיס 06b0949577 כמו שהוא: 277 עברו, 0 נכשלו.
analyze: 4 הערות info קיימות, זהות בבסיס. format: נקי. merge-tree מול origin/master בפורק (עדיין 06b0949577): נקי. ב-PR #81 אין PR פתוח נוסף בפורק.
באפליקציה, ענף fix/nav-rail-tooltip-above-plugin-6737 (e40d1c502), test/widgets/nav_rail_item_test.dart, Flutter 3.50.1:
  - pin d56dcc4eb: 11 עברו, 2 נכשלו (המפיק דיווח 10/2).
  - pin + שורת התיקון בלבד: 13/0.
  - פורק 06b094957: 11/2.
  - פורק עם התיקון: 13/0.
  (ה-lib ב-pub-cache הוחלף זמנית ושוחזר, ואומת ב-cmp.)
לא נוספו קומיטים. לא נדחף שום דבר לענף עבודה. לא נוספה הגדרה.
הצעד הבא (מתאם): מיזוג #81 בפורק, ואחר כך עדכון ה-ref בכל ה-overrides בענף האפליקציה.
בדיקה חזותית: מומלץ לבדוק ב-Windows עם FLUTTER_INAPPWEBVIEW_WINDOWS_FORCE_HWND=1 שבועת סרגל הניווט מוצגת מעל תוסף פתוח. ב-Linux אין שכבת HWND.
