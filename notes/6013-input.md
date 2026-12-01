# #6013 [דיווח מהתוכנה] הקלדת אות המשמשת לקיצור
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

הגדרתי את האות א למקש קיצור לפתיחת חלונית האיתור בספר
וכשהקלדתי בשורת החיפוש בכרטיסית המפרשים את האות א במקום להקליד בשורה נפתח חלונית החיפוש בספר

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26100) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/e3a0b057-9855-4b49-9075-eaa72f9e11e0)

<!-- app-report: e3a0b057-9855-4b49-9075-eaa72f9e11e0 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-25T08:43:
לא יודע מה חשב...
עכ"פ צריך אחת ולתמיד לקבוע ברור איך זה יעבוד.

**yom-chadash** 2026-11-28T16:51:
### בדיקה טכנית

**סיווג: חסרים פרטים להכרעת סיבת הבאג.** נבדק מול `dev` ב-`48c441b8c442`.

ב-HEAD קיימת כבר מדיניות מפורשת: בעת פוקוס בתוך TextInputClient, מקש רגיל ללא Ctrl/Alt/Meta נשאר לעריכת הטקסט. _handleKeyEvent בודק shouldIgnoreWhileEditing לפני התאמת קיצור, ה-early handler הדינמי מדלג על שדה עריכה, וגם מסלול החיצים בודק זאת. שדה החיפוש בכרטיסיית המפרשים מועבר ל-SearchPaneBase עם focusNode. לכן המקרה של אות בודדת שפותחת חלונית במקום להיכתב אינו ההתנהגות המכוונת של הקוד הנוכחי; לא זוהה מסלול שעוקף את ההגנה ללא שחזור.

**ראיות בקוד ובשרשור**

- [זיהוי שדה עריכה והגנת אות רגילה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/shortcuts/shortcut_helper.dart#L20-L57)
- [הגנה לפני קיצורים גלובליים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/shortcuts/keyboard_shortcuts.dart#L244-L254)
- [הגנת הקיצור הדינמי המוקדם](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/shortcuts/keyboard_shortcuts.dart#L183-L194)
- [שדה חיפוש המפרשים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/book_common/view/commentary_search_pane.dart#L36-L52)
- [כיסוי מקרה דומה בעורך Quill](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/shortcuts/keyboard_shortcuts_test.dart#L342-L365)

**דרך טיפול**

להוסיף שחזור widget ממוקד לכרטיסיית המפרשים עם הקיצור על המקש הפיזי של א (T בפריסה עברית), למקד את שדה החיפוש ולשלוח KeyDown עם character עברי. אם נעקפת ההגנה, לתעד primaryFocus ושרשרת TextInputClient ולתקן את המסלול הספציפי, תוך שימוש באותה פונקציית guard בכל handler. אין צורך לאסור לחלוטין קיצורי אות בודדת: הם יכולים לפעול מחוץ לשדות קלט.

**בדיקות רגרסיה נדרשות**

א נכנסת לשדה ולא פותחת חלונית; אותו מקש מחוץ לשדה כן מפעיל קיצור; TextField ו-Quill; חיפוש מפרשים בכרטיסייה ובחלונית; פריסה עברית/אנגלית, מקש מוחזק, Ctrl+אות ו-F3 לפי המדיניות.

**ודאות ומגבלות:** גבוהה שההגנות קיימות; נמוכה לגבי שורש התקלה בבנייה המדווחת. בדיקה סטטית ב-HEAD; בדיקות האפליקציה לא הורצו משום שה-SDK המקומי 3.47.7 ו-HEAD דורש 3.47.9. נדרשים צילום הגדרת הקיצור, build מדויק ושחזור עם מיקום הפוקוס; אין טענה שהבאג הוכח כנפתר.

<!-- otzaria-issue-audit:2026-11-28:6013 -->

