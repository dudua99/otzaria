READY
QA בלתי תלוי ל-prbody/6730r2-fix: fork.patch ל-Otzaria/flutter_inappwebview, על fece9ff3e (ה-pin של האפליקציה, וגם ראש main של הפורק נכון ל-9.12). בלי שינויים מה-QA. fork.patch מצורף כאן בלי שינוי.
כותרת PR (בפורק): תיקון: renderer תקוע או WebView שנהרס משאירים את הפוקוס של Windows בחלון התוסף (Otzaria/otzaria#6730). Refs #6730.
כישלון על הבסיס: קומיט הבדיקה לבד לא מתקמפל ב-mingw-w64 ('releaseFocusFromHost' was not declared). עם התיקון הבדיקה מתקמפלת נקי עם -Wall -Wextra.
הרצה לא אפשרית כאן: wine64 נופל ב-wineboot ("free(): invalid pointer"), כמו אצל היוצר. ההרצה תהיה ב-ctest ב-CI של הפורק או במחשב.
סקירת הקוד:
- releaseFocusFromHost שקולה לתנאי הקודם ב-syncHostWindowVisibility, ומוסיפה רק בדיקת host ריק.
- hostWindow() = ParentWindow של ה-controller. ב-reparent ההורה שלו הוא ה-Flutter view, ולכן SetFocus(GetParent(host)) מחזיר את הפוקוס ל-Flutter.
- בדסטרקטור הקריאה באה לפני Close ו-DestroyWindow, כשה-controller עדיין חי. אם הפוקוס לא בתוך ה-host, הקריאה לא עושה כלום. לכן WebView ברקע, headless ו-InAppBrowser לא מושפעים.
- UNRESPONSIVE חוזר כל כמה שניות (כתוב גם ב-plugin_webview_host.dart). אם מחזירים את הפוקוס בכל פעם, דף תקוע לא יכול לקחת אותו מחדש. זו ההתנהגות הרצויה.
- אין שינוי Dart ואין הגדרה חדשה. יותר קצר מזה אפשר רק בלי הבדיקה.
קונפליקטים: אין PR פתוח בפורק. כל 14 הענפים שלא מוזגו ונוגעים באותם קבצים כבר מתנגשים עם הבסיס. אין קונפליקט חדש.
הנתונים מהדוח אומתו מול הקוד: באפליקציה onProcessFailed רק רושם בלוג (plugin_tab_page.dart:985). onRenderProcessUnresponsive לא מחובר.
מגבלה: לא הוכח כאן שזה בדיוק הסימפטום של המדווח, כי אין גישה ל-Windows. ה-hang ב-UI thread בתוך EmbeddedBrowserWebView.dll (1.12 07:22) הוא נושא נפרד ולא מטופל כאן.
חובה לפני מיזוג: בדיקה ידנית ב-Windows לפי הסעיף "בדיקה ידנית ב-Windows" ב-BODY, כולל "Scroll inactive windows" מופעל וכבוי.
אחרי המיזוג בפורק: להעלות את ה-pin ב-pubspec.yaml בשני המקומות (שורות 173 ו-311) ואת pubspec.lock.
החלטה פתוחה (מהיוצר): לא נוספה טעינה מחדש אוטומטית של renderer תקוע.
