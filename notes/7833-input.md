# #7833 [דיווח מהתוכנה] לחצן כללי מדי

- Labels: bug, from-app, platform:windows, area:plugins, area:settings
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-19T23:04:47Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

למה הלחצן בהרשאות תוסף עבור הוספת רכיבים לתוכנה כללי ולא מחולק לקטגוריות אם אני רוצה למשל להוסיף רכיבים מהתוסף רק לתפריטים ולא לסרגל העליון

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

## Automated triage block in the issue body (verbatim)

**מה תואר:** המדווח (0.9.98+99803, הצעה שסומנה כתקלה) שואל למה ההרשאה "הוספת רכיבים לתוכנה" (`app.startup_contributions`) במסך ההרשאות של תוסף היא כללית ולא מחולקת לקטגוריות. הוא רוצה לאפשר לתוסף להוסיף רכיבים רק לתפריטים ולא לסרגל העליון.

**מה נמצא ב-dev:**
- `lib/plugins/models/plugin_permission_labels.dart` מגדיר את `app.startup_contributions` ("הוספת רכיבים לתוכנה") כהרשאה כללית: כפתורים, פריטי תפריט ומידע שמוצגים כבר בעליית התוכנה. ברירת המחדל שלה כבויה.
- בנוסף קיימות הרשאות ממוקדות: `reader.context_menu` ("פריטים בתפריט הטקסט") ו-`reader.toolbar` ("פקדים בשורת העיון"). גם `plugin_startup_contributions_service.dart` (שורות 151–180) דורש אותן: הרישום מותנה ב-`app.startup_contributions` וגם בהרשאה הממוקדת (`reader.toolbar` לפריטי הסרגל, `reader.context_menu` לתפריט). כלומר כבר אפשר, אם התוסף מצהיר על שתיהן, להשאיר מופעלת רק `reader.context_menu` ולכבות את `reader.toolbar`. לא נבדק איך זה נראה בפועל במסך ההרשאות, ולא אם ההפרדה ברורה למשתמש, וייתכן שזה מה שהמדווח לא מצא.
- ההרשאה הכללית עדיין משמשת מתג-על. אין חלוקה פנימית לפי סוג רכיב (למשל תפריט לעומת סרגל, או פריטים בשדה חיפוש וספרי ספרייה) בתוך ההרשאה עצמה.

**היסטוריה:** לא נמצאה כפילות ישירה. הקשורים:
- #3160 (נסגר NOT_PLANNED): התלונה שהמשתמשים לא מבינים את ההרשאה. נוסף בו תיאור עם דוגמה, ו-PR #5668 קיבץ פריטי תפריט מכמה תוספים. אין שם דיון על פיצול ההרשאה.
- #4930: בקשה אחרת.

**החלטה:** `needs_human`. זו בקשת שיפור בממשק ההרשאות, ויש בה גם שאלת הבנה שמפתח צריך לבדוק. אפשרויות: (א) לפצל או לפרט את ההרשאה הכללית לפי סוג רכיב; (ב) להסביר במסך ההרשאות שיש הרשאות ממוקדות שאפשר לכבות (`reader.toolbar` / `reader.context_menu`), כך שההרשאה הכללית היא רק "מתג-על"; (ג) להשאיר כפי שהוא. נבחר `needs_human` ולא `decided`, כי אין החלטת צוות מפורשת על הנושא.

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

### palmoni5 — 2026-12-20T09:24:48Z

@Y-PLONI @Nathaniel-260 
מה אומרים?

## App report (sanitized summary)
- App 0.9.98+99803, Windows 11 Pro build 26300 x64, library v43. No plugin active at report time.
- errors.txt has nothing relevant to the request. Unrelated: a pdfrx null-check in `PdfViewerState._makeMatrixInSafeRange` via `lib/pdf_book/view/pdf_scrollbar.dart:352` (thumb drag), and a links-load "DB not open" for an attached sample journal.

## Classification: FEATURE-DECISION
This is a request to split the plugin permission "הוספת רכיבים לתוכנה" (`app.startup_contributions`) by kind, e.g. allow menus but not the top toolbar. On 2026-12-20 09:24Z palmoni5 asked @Y-PLONI and @Nathaniel-260: "מה אומרים?". Facts on dev (`lib/plugins/models/plugin_permission_labels.dart`, `plugin_startup_contributions_service.dart`): there are already narrower permissions, `reader.context_menu` and `reader.toolbar`, that are required in addition to the general switch. So part of the request may already be possible, depending on how the permissions screen presents them. Splitting or re-wording the permission UI is a product and design decision. Under the standing "no new settings" rule, nothing should be built before the maintainers answer. Related, closed: #3160 (PR #5668 added an explanation and grouped plugin menu items) and #4930. Not assigned; no PR.
