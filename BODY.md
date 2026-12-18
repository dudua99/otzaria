## מה השתנה

המשך ל-#7384. ‏#7539 הוסיף לטור מפרש בתצוגת צורת הדף את "דווח על יעד הקישור" כשורה נפרדת ליד "דווח על טעות בספר". ‏#7724 איחד את שתי השורות בשאר תפריטי ההקשר לשורה אחת, "דווח על שגיאה", עם תת-תפריט. שני ה-PR-ים מוזגו, אבל טור המפרש בצורת הדף נשאר עם שתי שורות נפרדות.

ב-PR הזה טור המפרש בצורת הדף משתמש ב-`buildReportMenuEntry`, כמו המפרשים בתצוגה הרגילה (`ContextMenuUtils`):
- **טור מפרש:** שורה אחת, "דווח על שגיאה", ובתת-התפריט "על טעות בספר" ו"על יעד הקישור". כשאין קישור בשורה, "על יעד הקישור" מושבת. בספר שאינו מהספרייה הרשמית "על טעות בספר" מושבת, וכשאין אף אחת מהשתיים השורה לא מוצגת — בדיוק כמו בתפריט המפרש הרגיל.
- **טור הספר ועמודת ההערות:** בלי שינוי. נשארת השורה "דווח על טעות בספר", כמו בתפריט הטקסט הראשי.

הפעולות עצמן לא השתנו: "על יעד הקישור" מפעיל את אותה פעולה מ-#7539 (`_linkTargetReportAction`), ו"על טעות בספר" פותח את דיאלוג הדיווח עם הטקסט שנלכד, כמו קודם.

## צילומים מהאפליקציה

האפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41, חלון 1600x1000), שולחן ערוך אורח חיים בצורת הדף, לחיצה ימנית על שורה בטור מגן אברהם. משמאל לפני (dev), מימין אחרי, עם תת-התפריט פתוח:

![](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/side_by_side_light.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/side_by_side_dark.png)

מסך מלא: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/before_menu_light.png) · [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/after_menu_light.png) · [לפני, כהה](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/before_menu_dark.png) · [אחרי, כהה](https://raw.githubusercontent.com/dudua99/otzaria/3f9aad19dba5d85d0e18e5f283036cfbd680fe88/after_menu_dark.png)

## בדיקות
- `simple_text_viewer_menu_entries_test`: הציפיות עודכנו לשורה המאוחדת ולתת-התפריט. על dev נכשלות 3 בדיקות (8 עוברות); על הענף 11/11 עוברות, וגם אחרי מיזוג עם dev העדכני.
- 68 קבצי בדיקה שנוגעים בתפריטי הדיווח ובצורת הדף (`simple_text_viewer`, `reader_context_menu`, `context_menu_utils`, `link_target_report`), Linux: בענף 841 עברו, 9 דולגו, 0 נכשלו; ב-dev בדיוק אותו דבר.
- `dart analyze` ו-`dart format` נקיים, `ui_lint` בלי הפרות חדשות.

Refs #7384
<!-- SUITE -->
