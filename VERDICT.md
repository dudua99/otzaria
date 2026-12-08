NOT READY
NEEDS REPORT: בדוח 52605ec0-d2df-447f-9458-da89e70b201e — שגיאת "Library Download Error" ורצף ה-state אחרי לחיצת אישור: האם DownloadLibraryRequested התקבל, האם נפלט Loading, ומה החזירו גילוי ה-release / בדיקת ההרשאות ליעד / הרשת (חריגה + stack trace).

סיבות:
1. הדיווח הוא "לוחץ אישור ולא יורד כלום" בלי שגיאה גלויה. ב-upstream/dev הלחיצה משגרת DownloadLibraryRequested וה-handler פולט Loading ואז הצלחה או EmptyLibraryError — אין no-op בקוד. סיבת אי-ההורדה אצל המשתמש תלויה בדוח (admin-only); כל סיבה אחרת היא ניחוש (NO GUESSING).
2. החלק היחיד בצד האפליקציה שזוהה בשרשור (הודעת השגיאה נבנית מחוץ למסך הגלול) כבר טופל בידי האחראית: 45844eed8 (yom-chadash, 3.12.2026) "keep library setup errors visible (refs #5938)" — _errorAnchor + Scrollable.ensureVisible ב-lib/settings/dialogs/library_setup_dialog.dart:651-660.
3. מאז הדיווח (0.9.98) נוספו תיקונים במסלול ההורדה: be9431345 (כשל תעודה עטוף ב-PatchNetworkException), 0310ba16a/4644abe1f (הודעה כשהשחרור נדחה). ייתכן שהמקרה כבר מכוסה — אי אפשר לדעת בלי הדוח.
4. ה-issue פתוח, אין PR פתוח עבורו.

לא נוצר ענף ולא נדחף קוד.
