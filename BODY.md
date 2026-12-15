<!-- NOT READY: NEEDS REPORT — אין PR. ראו VERDICT.md. -->

## #6842 — קריסה 0xc0000005 ב-flutter_windows.dll+0x1551f

בדוח אין errors.txt ואין minidump, ולכן אי אפשר לקבוע את הסיבה בלי לנחש.

מה ידוע מהקוד:
- הכתובת מפוענחת ל-`FlutterDesktopMessengerSetCallback` (flutter_windows.cc:444). ב-release אין בדיקה שה-engine עדיין מחובר ל-messenger, כך שקריסה שם פירושה רישום או ביטול של handler לערוץ אחרי שה-engine נותק.
- ההיסט זהה ל-#1224, אבל שם הסמל היה פונקציה אחרת שקופלה לאותה כתובת (ICF), כך שאין ראיה שזה אותו מסלול.
- ‏61f2254e9 (#6850) הוסיף דיווח על קריסה בזמן סגירה. הדוח הבא באותה חתימה יראה אם הקריסה קרתה בסגירה.

נדרש: דוח חדש עם minidump (מחסנית החוט הקורס מעל `FlutterDesktopMessengerSetCallback`), או תשובת המדווח לשאלות שנשלחו ב-7.12.

Refs #6842
