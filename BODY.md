## סבב 2: "צור אירוע" נשאר במקומו

לבקשת Nathaniel-260 ("לא מצליח להבין למה הוזז הכפתור צור אירוע?"):
- בסבב הקודם (ccdf63b6b), כשהשורה נשברה, גם "צור אירוע" וכפתור Google עברו למרכז.
- עכשיו רק הבורר "יום / קרובים / הכל" ממורכז בשורה משלו.
- "צור אירוע" נשאר בדיוק במקום שלו ב-dev, בקצה הימני. באפליקציה המיקום זהה ל-dev עד הפיקסל: L257.9 T184 R314 בחלונית 340.
- כפתור Google צמוד ל"צור אירוע". כשאין מקום לשניהם, Google יורד שורה, גם הוא בקצה הימני, כמו ב-dev.
- כשהכול נכנס בשורה אחת, שום דבר לא משתנה.

## מה היה שבור

בפאנל האירועים של לוח השנה, הבורר "יום / קרובים / הכל" לא ממורכז כשהפאנל צר. הוא יורד לשורה משלו מתחת ל"צור אירוע" ונצמד לימין. ברוחב ברירת המחדל של החלונית (340 פיקסלים) הרווח משמאלו היה 45.6 פיקסלים ומימינו 12 פיקסלים. אצל המדווח היו אלה כ-86 וכ-24 פיקסלים.

## שורש הבעיה

הכפתורים והבורר יושבים ב-`Wrap` עם `WrapAlignment.spaceBetween`. כשפריט אחד נשאר לבד בשורה, `spaceBetween` מצמיד אותו להתחלה, כלומר לימין.

התסמין התחיל ב-e38d607d1 (#4713). הקומיט הזה החליף את הכפתור הצר "הצג הכל" בבורר של שלושה מקטעים, רחב בהרבה, ושם אותו באותו `Wrap`. מאז הבורר לא נכנס ליד "צור אירוע" ברוחבי חלונית רגילים, ולכן הוא יורד לשורה משלו.

## התיקון

ב-`calendar_events_panel.dart` ה-`Wrap` החיצוני הוחלף בפריסה קטנה ייעודית, `_CreateAndSelectorBar`, שיש לה שני ילדים:
- כשהכול נכנס בשורה אחת: "צור אירוע" (וכפתור Google, אם מוצג) בקצה ההתחלה (ימין), והבורר בקצה הסוף (שמאל). זו הפריסה של dev.
- כשלא הכול נכנס: "צור אירוע" נשאר בקצה ההתחלה, בשורה הראשונה, כמו ב-dev. רק הבורר יורד לשורה משלו, ממורכז.
- "צור אירוע" וכפתור Google יושבים יחד ב-`Wrap` קטן משלהם. כך Google צמוד ל"צור אירוע" כשיש מקום, ויורד שורה כשאין, בלי גלישה ברוחב החלונית המינימלי.
- כשכפתור Google מוצג והכול נכנס בשורה אחת, הוא צמוד עכשיו ל"צור אירוע". לפני התיקון `spaceBetween` שם אותו באמצע, בין "צור אירוע" לבורר.
- הפריסה מכבדת את כיוון הטקסט: באנגלית (LTR) "צור אירוע" משמאל.

ב-`OverflowBar` מסבב 1 אי אפשר ליישר רק חלק מהשורות: יישור השורות הנפרדות אחיד לכל הילדים. לכן יש כאן פריסה ייעודית, מקומית לקובץ.

אין הגדרה חדשה.

## צילומים מהאפליקציה

### סבב 2: כל חלונית האירועים, שלושה מצבים

הצילומים מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280x800, DPR 2. כל פיקסל לוגי הוא 2x2 פיקסלים בתמונה.
- לפני: upstream/dev 6693398b7, הבסיס של ה-PR. מימין בכל תמונה.
- סבב 1: ראש הענף הקודם ccdf63b6b. באמצע.
- אחרי (סבב 2): 9c7fc8f32. משמאל.

כל חיתוך כולל את כל החלונית ועוד 24 פיקסלים מסביב. גבולות החלונית נלקחו מעץ הווידג'טים.

**חלונית צרה (ברירת המחדל: חלונית 360, תוכן 340), בהיר**

![כל חלונית האירועים, צרה, בהיר: dev מימין, סבב 1 באמצע, סבב 2 משמאל](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/panel_3way_1_narrow_light.png)

**חלונית צרה, כהה**

![כל חלונית האירועים, צרה, כהה: dev מימין, סבב 1 באמצע, סבב 2 משמאל](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/panel_3way_2_narrow_dark.png)

**חלונית רחבה (חלונית 520, תוכן 500, הרוחב המרבי), בהיר.** הכול בשורה אחת. שלושת המצבים זהים לגמרי, עד הפיקסל.

![כל חלונית האירועים, רחבה, בהיר: שלושת המצבים](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/panel_3way_3_wide_light.png)

**מקום החלונית בחלון** (אחרי, צרה, בהיר). החלונית מסומנת במסגרת אדומה:

![החלון המלא, החלונית מסומנת](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/after_full_window_panel_outlined_1_narrow_light.png)

בדיקה של הפיקסלים (חלונית צרה, בהיר וכהה):
- אחרי מול dev: ההבדל רק בשורת הבורר (y לוגי 218 עד 250). שורת "צור אירוע" זהה לגמרי.
- אחרי מול סבב 1: ההבדל רק בשורת "צור אירוע" (y לוגי 178 עד 210). הבורר זהה לגמרי.
- מחוץ לחלונית: 0 פיקסלים שונים בכל ההשוואות.

מיקומים מעץ הווידג'טים באפליקציה (חלונית 340):

| מצב | "צור אירוע" | "יום" | "הכל" |
|---|---|---|---|
| dev | L257.9 R314.0 | L289.9 R308.0 | L98.9 R122.5 |
| סבב 1 | L161.0 R217.0 | L273.1 R291.2 | L82.1 R105.7 |
| סבב 2 | L257.9 R314.0 | L273.1 R291.2 | L82.1 R105.7 |

צילומי חלון מלאים: [dev, צר](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/before_1_narrow_light.png) · [סבב 1, צר](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/pr_1_narrow_light.png) · [סבב 2, צר](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/after_1_narrow_light.png) · [dev, כהה](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/before_2_narrow_dark.png) · [סבב 1, כהה](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/pr_2_narrow_dark.png) · [סבב 2, כהה](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/after_2_narrow_dark.png) · [dev, רחב](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/before_3_wide_light.png) · [סבב 1, רחב](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/pr_3_wide_light.png) · [סבב 2, רחב](https://raw.githubusercontent.com/dudua99/otzaria/286c745deb6e91aa7a7e079e3bdb3d04cbdf8fc6/after_3_wide_light.png)

### הצילומים הקודמים

- סבב 1, כל החלונית (dev מול ccdf63b6b): [צרה, בהיר](https://raw.githubusercontent.com/dudua99/otzaria/bc839e4b131fe9b1c5b2ca214e23a1693e2695c0/panel_before_left_after_right_1_narrow_light.png) · [צרה, כהה](https://raw.githubusercontent.com/dudua99/otzaria/bc839e4b131fe9b1c5b2ca214e23a1693e2695c0/panel_before_left_after_right_2_narrow_dark.png) · [רחבה](https://raw.githubusercontent.com/dudua99/otzaria/bc839e4b131fe9b1c5b2ca214e23a1693e2695c0/panel_before_left_after_right_3_wide_light.png) · [החלון המלא](https://raw.githubusercontent.com/dudua99/otzaria/bc839e4b131fe9b1c5b2ca214e23a1693e2695c0/after_full_window_panel_outlined_1_narrow_light.png)
- סבב 1, חיתוך של שורת הבורר (DPR 1): [צרה, בהיר](https://raw.githubusercontent.com/dudua99/otzaria/f5aff35cb6791b30bd7de056fb47ffc93b1cd869/before_left_after_right_1_narrow_light.png) · [צרה, כהה](https://raw.githubusercontent.com/dudua99/otzaria/f5aff35cb6791b30bd7de056fb47ffc93b1cd869/before_left_after_right_2_narrow_dark.png)

Closes #7558

## בדיקות

- הבדיקה `test/tools/calendar/widgets/calendar_events_selector_centered_test.dart`. בסבב 2 נוספו 4 בדיקות:
  - חלונית צרה ברוחבים 260 (המינימום), 340 ו-500, עם כפתור Google. "צור אירוע" צמוד לקצה ההתחלה, כמו שורת החיפוש, ובראש השורה. Google צמוד אליו, או מתחתיו בקצה ההתחלה. הבורר בשורה משלו וממורכז.
  - LTR ברוחב 500: "צור אירוע" משמאל, והבורר ממורכז.
  - על ראש סבב 1 (ccdf63b6b) ארבע הבדיקות נכשלות, כי "צור אירוע" זז. למשל ב-500: הקצה הימני שלו ב-376.5 במקום 488.
  - על dev הבדיקות של מיקום "צור אירוע" עוברות. מה שנכשל שם הוא רק הבורר שלא ממורכז ו-Google שלא צמוד.
  - הבדיקות מסבב 1 (פאנל צר, פאנל רחב, רוחב מינימלי עם Google) עוברות בלי שינוי.
- `flutter test -j 1 test/tools/calendar`:
  - ענף: 606 עברו, 12 דולגו, 0 נכשלו.
  - dev 6693398b7, בלי קובץ הבדיקה החדש: 599 עברו, 12 דולגו, 0 נכשלו. ההפרש הוא 7 הבדיקות שבקובץ.
- `personal_tools_responsive_test.dart`: 258 עברו, גם בענף וגם ב-dev.
- ענף ממוזג עם upstream/dev העדכני (882cb33b1), `test/tools/calendar` ו-`personal_tools_responsive_test.dart` יחד: 866 עברו, 12 דולגו, 0 נכשלו.
- `dart analyze` נקי על הקבצים שנגעתי בהם.
- `dart format --set-exit-if-changed` נקי.
- `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- `git merge-tree` מול upstream/dev העדכני (882cb33b1) נקי.
- אין קונפליקט חדש מול 69 ה-PR הפתוחים. #7074 ו-#7553 מתנגשים עם dev העדכני ולא עם הענף.

<!-- SUITE -->
