# #6161 [דיווח מהתוכנה] חלונות
filed: 2026-11-27 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בווינדוס 11 ניתן לרחף על הריבוע שליד הX בפינה ולבחור איך יוצגו החלונות בווינדוס משום מה באוצריא זה לא עובד

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26100) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/c9c857f0-5087-426a-bd6d-e3eb2dad7221)

<!-- app-report: c9c857f0-5087-426a-bd6d-e3eb2dad7221 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:33:
### אבחון טכני — 28.11.2026

נבדק מול `dev@48c441b8c442`.

**ממצא:** תפריט Snap Layouts כבר ממומש בענף dev בעקבות PR #5224 שמוזג וסגר את #4021. הכפתור מוסר מלבן פיזי דרך otzaria/snap_layouts, ה-runner רושם אותו וה-hit test הנייטיבי מחזיר HTMAXBUTTON. לכן אין בסיס לאבחן כאן פיצ'ר חסר. אין בדיווח SHA של הבנייה, נתוני Windows Snap settings או הבחנה בין חלון ראשי למשני; מספר 0.9.98+99803 לבדו אינו מוכיח שהמשתמש מפעיל את המימוש. לא שוחזרה סביבת Windows. קיימת נקודת אבחון נוספת: ה-runner מחזיר IsSupported בלי להעביר את הצלחת SetMaximizeButton, ו-Dart שומר את המלבן ששלח; אם רישום חלון נכשל פעם אחת ייתכן שלא יהיה ניסיון נוסף עד שינוי הגאומטריה. זו השערה מותנית, לא סיבת הדיווח שהוכחה.

**דרך טיפול:** תחילה לאמת שהבנייה כוללת #5224 ולהריץ על Windows 11 עם אפשרות Snap enabled. אם עדיין נכשל: לתעד HWND, המלבן, תוצאת SetMaximizeButton והאם WM_NCHITTEST מגיע לאזור הכפתור; לתקן את נקודת הכשל שנמדדה. אם מדובר בכשל רישום זמני, להחזיר סטטוס נפרד מ-OS unsupported ולאפשר ניסיון רישום חוזר מוגבל, בלי לכבות Snap בכל החלונות.

**אימות נדרש:** Windows 11: חלון ראשי ומשני, משוחזר ומוגדל, DPI 100/125/150/200%, ריחוף ובחירת חלוקה, שינוי גודל, ותפריט/דיאלוג המכסה פינת כפתור; Windows 10 צריך להישאר במסלול הרגיל. test/core/windowing/snap_layouts_test.dart מכסה חוזי Flutter אך לא shell native. לא הורצו מחדש בדיקות בסביבה זו.

**ראיות בקוד ובדיון:**

- [app_window_caption.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/app_window_caption.dart#L109-L138)
- [snap_layouts.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/snap_layouts.dart#L76-L112)
- [snap_layouts.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/core/windowing/snap_layouts.dart#L190-L216)
- [flutter_window.cpp](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/windows/runner/flutter_window.cpp#L893-L943)
- [snap_layouts.cpp](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/windows/runner/snap_layouts.cpp#L64-L109)
- [PR #5224](https://github.com/Otzaria/otzaria/pull/5224)
- [issue #4021](https://github.com/Otzaria/otzaria/issues/4021)

**מידת ודאות ומגבלות:** גבוהה לקיום המימוש בקוד; נמוכה לסיבת התקלה אצל המדווח. נקראו הגוף וכל התגובות (0), PR #5224 והקוד הקיים. לא נפתח דוח admin פרטי ולא הורץ Windows. היסטוריית git המקומית shallow; סטטוס מיזוג אושר ב-GitHub.

<!-- otzaria-issue-audit:2026-11-28:6161 -->

