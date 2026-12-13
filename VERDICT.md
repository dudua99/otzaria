NOT READY
ALREADY FIXED: 8245e4932 PR #4782 (מוזג 14.11, ‏817da341c; issue #4479) — ב-AppSubmenuButton ‏(packages/otzaria_context_menu/lib/src/submenu_button.dart) SubmenuButton ביקש פוקוס בריחוף, ואף אחד לא החזיר אותו כשהסמן עזב. ב-Windows מצב ההדגשה הוא "מקלדת" גם בעכבר (FocusHighlightStrategy traditional), ולכן שורת "פעולות נוספות" נשארה בצבע הפוקוס. התיקון: _releasePointerFocus ב-onExit/onClose.
SWEEP 13.12 (7089s13). מה נבדק בפועל:
- "פעולות נוספות" היא שורת תת-תפריט (buildAppSubmenuPopupMenuItem → AppSubmenuButton) בתפריט ⋮ של ספר טקסט, ורק בתצוגה משולבת (text_book_screen.dart:1813). זה מתאים ל"במצב עם ביאור הלכה".
- בדיקת probe (לא נדחפה; כאן ב-probe_7089_test.dart): תפריט אמיתי עם AppPopupMenuButton ושורת תת-תפריט "פעולות נוספות" + אח, FocusHighlightStrategy.alwaysTraditional (כמו Windows), ‏8 מסלולי עכבר × RTL/LTR: ריחוף ויציאה החוצה או לאח, פתיחה בריחוף/בלחיצה, מעבר לילד, חזרה לשורה, יציאה.
  - עם submenu_button.dart של 0.9.98.3 ‏(6be9c0acd): ב-16/16 בסוף השורה עדיין מודגשת — hl=true, states={focused}, focus=true. זה בדיוק הדיווח.
  - עם upstream/dev 6f0668b34: ב-16/16 ‏hl=false, states={}, focus=false.
- הגרסה בדיווח, 0.9.98+99803, היא 0.9.98.3 (6be9c0acd, 2.11), לפני התיקון. הסתייגות: מחרוזת הגרסה ב-pubspec של dev לא השתנתה מאז, ולכן גם build של dev מציג אותה. אם בדוח 10b2b787 רשום build/commit מאחרי 14.11, צריך לבדוק מחדש. אחרת אפשר לסגור את ה-issue עם ההפניה ל-#4782.
- ב-dev יש כבר בדיקות קבועות לזה: test/widgets/app_popup_submenu_test.dart ("הסמן עוזב את שורת התת-תפריט: השורה לא נשארת בפוקוס", וגם הקבוצה "הדגשת העתק קישור ישיר" עם alwaysTraditional), ולכן לא נוספה בדיקה.
אין PR פתוח שמכסה, אין תגובות בשרשור. משויך ל-Y-PLONI, ואין סימן שהוא עובד על זה. לא נדחף ענף קוד. אין הגדרה חדשה.
