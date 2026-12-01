# #4940 [דיווח מהתוכנה] חיפוש בתוך קישורים
filed: 2026-11-11 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: Rivka-Or | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בחיפוש בתוך קישורים אי אפשר לעבור באנטר,
 וכן התוצאה הראשונה אינה מודגשת 
[עדיף שתהיה מודגשת כמו בחיפוש בספרים אדום מודגש, ולא כמו בחיפוש המפרשים צהוב כחול]

באג נוסף בקישורים, כפתורי הסינון לפעמים כובשים את כל הטקטסט [בעיקר בגמ] '
כדאי לעשות כפתור צד שמעלה ומוריד אותם.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/635d5de1-2e1e-4944-84b1-bec9b1d12625)

<!-- app-report: 635d5de1-2e1e-4944-84b1-bec9b1d12625 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**Rivka-Or** 2026-11-12T10:19:
האם להוסיף אפשרות העברה באנטר?
והאם להדגיש את הספרים?

**palmoni5** 2026-11-12T10:34:
כן, כן.

**yom-chadash** 2026-11-28T20:17:
### תיקון ממוזג לשלושת מסלולי הדיווח, עם הבחנה לגבי משקל ההדגשה

[PR #5190](https://github.com/Otzaria/otzaria/pull/5190) מוזג ב־16 בנובמבר, אחרי פתיחת הדיווח. בדקתי את המימוש ב־`dev@48c441b8c`, ולא רק את תיאור ה־PR:

* **Enter:** [שדה החיפוש מוסר את הפעולה ל־`_goToResult` ומחזיר את הפוקוס לשדה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L498-L531). [הפעולה פותחת את הקישור וגוללת אליו](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L826-L870); בקישור האחרון היא נעצרת, בלי לגלוש מעבר לרשימה.
* **התוצאה הראשונה בחיפוש בתוכן:** לאחר סימון ״חפש גם בתוכן הקישורים״, [הקישור הראשון שהתוכן שלו נמצא מתאים נבחר ונפתח](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L766-L824). [השאילתה מועברת לרינדור התוכן](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L1172-L1203), באותו מנגנון צבע של חיפוש בספר. הצבע [נפתר לפי ערכת הנושא](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/theme/search_highlight_css.dart#L24-L36), ו[מוגדר כצבע תוצאת החיפוש האדום](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/theme/app_surfaces.dart#L189-L202), ולא כרקע הכחול־צהוב של מצב בחירה אחר.
* **המסננים שמכסים את הטקסט:** [כפתור ״הסתר מסננים״ משנה את נראות האזור בלבד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L412-L428). כשהאזור מוצג, [גובהו מוגבל ל־30% מגובה החלונית והוא נגלל בנפרד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L451-L463). בחירת המסננים אינה נמחקת בהסתרה.

יש דיוק קטן לגבי הבקשה ״אדום מודגש״: **הוספת משקל גופן עבה להתאמה עצמה אינה מופיעה בקוד הנוכחי**. [סגנון ההתאמה מוסיף צבע בלבד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/utils/text/text_manipulation.dart#L1670-L1674); [משקל הגופן של התוכן נקבע לפי הגדרת המפרשים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/commentary/links_list_view.dart#L40-L57). לכן אם הכוונה היא גם ל־bold, מעבר להדגשה בצבע כמו בחיפוש בספר, זו השלמת עיצוב קטנה שנותרה להכרעה. יש לממש אותה כסגנון מפורש של התאמות החיפוש, ולא להדגיש את כל פסקת הקישור. אין צורך לשנות את מנוע החיפוש כדי לעשות זאת.

אותה רשימה משמשת הן את [קורא הטקסט](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/selected_line_links_view.dart#L68-L81) והן את [חלונית ה־PDF](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_commentary_panel.dart#L1922-L1938). קראתי גם את [בדיקות הניווט והפתיחה הראשונה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/widgets/commentary/links_search_navigation_test.dart#L119-L166), את בקרות תוצאות אסינכרוניות שהתיישנו, ואת [בדיקות המסננים בחלונית קטנה ובערכות נושא שונות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/widgets/commentary/links_filter_panel_test.dart#L157-L202). **לא הרצתי אותן מחדש ולא הפעלתי את התקנת Windows של המדווח**; הממצא כאן הוא שהטיפול הקונקרטי מוזג וקיים במסלולים הנוכחיים, ולא שהוכחה התנהגות הבינארי שעליו דווח.

**המשך ורגרסיה:** לבדוק בבנייה הכוללת את #5190 חיפוש בתוכן עם כמה קישורים, Enter עד האחרון וחזרה לקישור שנסגר, החלפת שאילתה בזמן טעינה, והסתרה/הצגה של מסננים תוך שמירת הבחירה. כדאי לכלול חלונית צרה, הגדלת טקסט, קורא טקסט ו־PDF. אם הבקשה כוללת bold, לבדוק את משקל ההתאמה בנפרד מצבעה וממשקל שאר הפסקה. אין בסיס לפתח מחדש את הניווט והכפתור שכבר מוזגו; חסר רק אישור ההתנהגות בבנייה הרלוונטית והכרעת העיצוב הקטנה.

<!-- otzaria-issue-audit:2026-11-28:4940 -->

