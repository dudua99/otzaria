## מה היה שבור
בחלון "שולחנות עבודה", בלחיצה על "שנה שם" הטקסט בשדה העריכה נראה אחרת מהשם של השולחן: גדול יותר ולא מודגש. אחרי השמירה השם חוזר לגודל ולמשקל הרגילים, כך שהטקסט "קופץ" בכניסה לעריכה וביציאה ממנה (#7245).

## הסיבה
השם המוצג הוא `Text` עם `TextStyle(fontWeight: FontWeight.bold)` על סגנון ברירת המחדל של הכרטיס (14). שדה העריכה (`RtlTextField`) לא קיבל `style`, ולכן השתמש בברירת המחדל של TextField — `bodyLarge` (16, לא מודגש). כך מאז שהשדה הופרד ל-widget משלו (60b2e2e4d) — זו לא רגרסיה של שינוי אחרון.

## התיקון
השדה מקבל את אותו סגנון שה-`Text` מקבל בפועל: `DefaultTextStyle.of(context).style.merge(_nameStyle)`, כאשר `_nameStyle` הוא הסגנון המודגש שמשותף לשם ולשדה. לא נוספה הגדרה, ולא שונה שום דבר אחר בחלון.

Closes #7245

## בדיקות
- בדיקה חדשה ב-`test/workspaces/workspace_switcher_dialog_test.dart`: "שינוי שם: טקסט השדה זהה לשם השולחן המוצג (#7245)" — גודל ומשקל הטקסט בשדה שווים לשם המוצג, וגם אחרי השמירה. על upstream/dev נכשלת (Expected 14.0, Actual 16.0); על הענף עוברת.
- `test/workspaces/` + `test/design_system/responsive/personal_tools_responsive_test.dart` (`flutter test -j 1`): בענף 338 עוברות, 0 נכשלות; ב-upstream/dev (עם הבדיקה החדשה) 337 עוברות, 1 נכשלת (החדשה).
- `dart analyze` ו-`dart format` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — 86 גם בבסיס וגם בענף.
- אין קונפליקט חדש מול ה-PR הפתוחים (`git merge-tree`); #7243 ו-#7276 נוגעים באותו קובץ ומתמזגים נקי.

<!-- SUITE -->


## צילומים מהאפליקציה
האפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41, חלון 1280×800): חלון "שולחנות עבודה" עם שני שולחנות, השולחן "שולחן לימוד ערב" במצב שינוי שם ולידו שולחן רגיל. בכל תמונה: משמאל לפני (dev) — הטקסט בשדה 16 ולא מודגש; מימין אחרי — 14 ומודגש, כמו השם המוצג.

בהיר:
![שינוי שם — בהיר](https://raw.githubusercontent.com/dudua99/otzaria/680fc50001d61bbef775a86a49fd29a6354908d8/compare_rename_light.png)

כהה:
![שינוי שם — כהה](https://raw.githubusercontent.com/dudua99/otzaria/680fc50001d61bbef775a86a49fd29a6354908d8/compare_rename_dark.png)
