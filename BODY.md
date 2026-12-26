<!-- אין PR: NOT READY / NEEDS REPORT. ראו VERDICT.md. -->
## #8275: ריחוף על שורת המשימות בזמן גרירת טקסט לא מקפיץ חלון של תוכנה אחרת

לא נמצאה סיבה בקוד שאפשר להוכיח בלי Windows.

- גרירת הטקסט מהקורא היא גרירת OLE רגילה: `DoDragDrop` ב-`packages/super_native_extensions/rust/src/win32/drag.rs`, עם `IDragSourceHelper`, `DROPEFFECT_COPY` וסמני ברירת המחדל.
- גרירת הכרטיסיות עברה ב-#6880 לאותו מנגנון OLE, דווקא כי שורת המשימות מגיבה לריחוף רק בגרירת OLE.
- ב-`windows/runner` אין קוד שמונע מחלון אחר לעלות לחזית בזמן גרירה.
- המדווח עובד על Windows 11 Build 26300 (Insider).

כדי להתקדם צריך לצפות בהסרטה שבדוח ולעשות בדיקת Windows עם קבוצת בקרה (גרירה מ-Edge, גרירת כרטיסיה). הפרטים ב-VERDICT.md.

Refs #8275
