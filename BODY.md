<!-- NOT READY: אין PR. ניתוח לפי נתוני הדוח האמיתי (64e43cba), לתיאום עם המתחזקים. -->
## #6730: גלגלת העכבר לא עובדת באוצריא

### מה בדוח
גרסה 0.9.98+99803 ב-Windows 11. אין צעדים לשחזור. ב-errors.txt יש שלוש תקיעות App hang שהשתחררו (30.11 ו-1.12). באחת מהן ה-UI thread היה בתוך EmbeddedBrowserWebView.dll, בקריאה מ-flutter_inappwebview. יש גם שתי שורות "Plugin WebView process gone", ב-1.12 וב-2.12, של התוסף com.beit-hamikdash.rishon-3d-model. הדיווח עצמו נשלח ב-5.12.

### מה נבדק בקוד
- ב-Windows ה-WebView של תוסף רץ ב-composition. הגלגלת מועברת אליו מ-Flutter (SendMouseInput) רק כשהעכבר מעליו. כשהתוסף ממוקד, הפוקוס של Win32 נמצא בתוך hostWindow_.
- ב-RENDER_PROCESS_UNRESPONSIVE האפליקציה רק רושמת ללוג, ולא מחזירה את הפוקוס ל-Flutter.
- כשהלשונית מוסתרת, syncHostWindowVisibility מחזיר את הפוקוס ל-Flutter. המפרק ~InAppWebView, שנקרא בהתאוששות אחרי נפילת תהליך הדפדפן, הורס את חלון ה-host בלי להחזיר את הפוקוס. זה מועמד לבדיקה ב-Windows, ואין לו הוכחה.
- מסלולי הגלגלת ב-Flutter (MiddleClickAutoScroll, SmoothWheelScroll, CtrlWheelZoom) נבדקו בסבב הקודם, ולא נמצא מצב תקוע.

### מה חסר כדי לתקן
1. ה-Kind, ה-Reason וה-ExitCode של שתי שורות ה-process gone.
2. האם אוצריא הופעלה מחדש בין 2.12 לבין הדיווח ב-5.12.
3. מה היה הפוקוס האחרון לפני הדיווח, והאם היה פתוח תוסף.
4. שחזור ב-Windows: לפתוח את התוסף ולתת לו פוקוס, לסיים את תהליך ה-renderer שלו, לעבור לספר ולבדוק את הגלגלת. לבדוק פעם עם ההגדרה "Scroll inactive windows" של Windows ופעם בלעדיה.

Refs #6730
