READY
ערכת ניגודיות של Windows (חלק A של notes/winacc30.md). אין issue: בקשת בעל הפרויקט, ולכן אין Fixes.
ענף: feat/windows-contrast-theme-3012 @ 66483a166 (שני קומיטים על upstream/dev 1276864e5: בדיקה, ואז המימוש).
כותרת PR: ערכת ניגודיות של Windows: האפליקציה בצבעי המערכת כשהיא פעילה
מה: GetSysColor (8 צבעים, כ-9 מיקרו-שניות) -> ColorScheme + AppSurfaceColors ל-highContrastTheme/highContrastDarkTheme; runner שולח otzaria/system_colors "changed" ב-WM_SYSCOLORCHANGE. אין הגדרה חדשה. כשהאפשרות כבויה, ובשאר המערכות, אין שינוי ואין קריאה.
Windows אמיתי (windows-2025, ריצה 52806071745): Aquatic/Desert/Dusk/Night sky הוחלפו בזמן ריצה ב-SPI_SETHIGHCONTRAST; הערכה והפיקסלים שצוירו בצבעי Windows; שלושת המעברים בין ערכה לערכה הגיעו רק דרך ההודעה החדשה (הדגל נשאר true); כיבוי מחזיר ערכה זהה. build debug עם המנוע הרשמי, לא המנוע המתוקן. ה-probe בנה MaterialApp כמו ב-app.dart ולא את App המלא (App המלא לא עלה תוך 3 דקות בלי נתוני תרחיש, ריצה 52792473433).
בדיקות: בענף 3603 עברו / 0 נכשלו, ב-dev 3594 / 0 (9 חדשות). flutter analyze כל הפרויקט נקי, dart format נקי, ui_lint בלי הפרות חדשות.
התנגשויות: אין חדשות. #8516, #8536, #8464 (runner), #8392, #8545, #8465 מתמזגים נקי; #7623 מתנגש כבר עם dev.
צילומים: חסרים. Linux לא מעביר את הדגל, ולכן SHOTS.md לא מתאים. צריך צילומים מ-Windows: קריאה, הגדרות וחיפוש ב-Night sky ובצהוב על שחור, לפני/אחרי (סימון REAL SHOTS NEEDED ב-BODY).
לא נכלל (כתוב ב-BODY): צבע שנקבע בתוך ה-HTML של ספר, צבעי אירועי לוח השנה, כפתורי החלון (לבן/שחור לפי הבהירות, קריאים), עמודי PDF. ה-splash הנייטיב לא נבדק.
ניקוי: לא הצלחתי למחוק את הענפים tmp/wincontrast30-1 ו-tmp/wincontrast30-2 (הפרוקסי חוסם מחיקת ענף). צריך למחוק אותם.
הערה: wip/fix-wincontrast30 נדחף פעם אחת עם -f בטעות (ענף ה-wip שלי בלבד).
