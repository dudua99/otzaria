NOT READY
NEEDS REPORT: בדוח c6873701-79ab-4356-af26-ef0b5bce139f — איזה ביטוי חיפוש ואיזו תוצאה נלחצה (לשונית/כרטיס), ה-commit/תאריך הבנייה המדויק ("הגירסה מהפורום", 0.9.98+99803), ושגיאות ביומן סביב הלחיצה (SettingsSearchRegistry.scrollAndHighlight / navigateToEntry).

- Y-PLONI (12.12 21:11Z): "אצלי כן.." — לא משוחזר; ביקש מ-palmoni5 לבדוק בווינדוס ולסגור.
- הקוד ב-upstream/dev 6f0668b34: לחיצה → SettingsScreen._onSearchResultTap → SettingsSearchRegistry.navigateToEntry → מעבר לטאב + scrollAndHighlight (ממתין לעוגן עד ~720ms, ואחרת חוזר בשקט). המסלול שלם; לא נמצא פגם בקריאה.
- מספר הבנייה 99803 משותף ל-0.9.98.3 (6be9c0acd, 2.11) ולבניות פיתוח מאוחרות; מאז נכנסו שינויים בחיפוש ההגדרות (5da8a52cf 6.11 "route search to hidden controls and cancel stale navigation", cda2676b2/58715ed69 17.11, 88f7f00ea 2.12). בלי לדעת איזו בנייה ואיזו תוצאה — אי אפשר לקבוע אם זה תוקן או קיים.
- חשד בלי ניחוש: תוצאה שהעוגן שלה (cardId) לא נרשם בטאב היעד תיראה בדיוק כ"לא נפתח" (ההמתנה נגמרת בלי הודעה). כדי לאמת צריך את הביטוי/התוצאה מהדוח.
- אין שינוי קוד ואין ענף.
