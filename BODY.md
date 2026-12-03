## מה היה שבור

ב-#4231 ביקש המדווח ללחוץ על שם המחבר ועל הקטגוריה של ספר בספרייה, ולעבור לכל ספרי המחבר או לקטגוריה. ב-#5674 נוספו הקישורים האלה, וב-#5843 ו-#6085 נוספו להם גישה במקלדת ותמיכה בכמה מחברים. אבל כל זה נעשה רק בתצוגת **הרשימה**.

בצילומי המדווח הספרייה מוצגת ב**רשת**. בכרטיס של הרשת (`BookGridItem`) שם המחבר ונתיב הקטגוריות עדיין היו טקסט רגיל. לחיצה עליהם רק בחרה את הספר, כמו לחיצה בכל מקום אחר בכרטיס.

## סיבת השורש

ב-1472ca6d0 (#5674) נבנו הקישורים בתוך `_buildLibraryListRowBase` ב-`library_browser.dart` בלבד. `BookGridItem` ב-`grid_items.dart` מקבל רק את פעולת הלחיצה של הספר, ושם המחבר והנתיב נכתבים בו ב-`LibraryOverflowTooltipText`, בלי פעולת ניווט משלהם.

## התיקון

- רכיב הקישורים של השורה (`_RowLinks`) עבר ל-`grid_items.dart` בשם `LibraryRowLinks`, ושני המסלולים משתמשים בו. נוסף לו `maxLines`, כדי שמחבר יחיד בכרטיס ימשיך לתפוס עד שתי שורות, כמו קודם.
- `BookGridItem` מקבל עכשיו קישורי מחבר (קישור נפרד לכל מחבר, כמו ברשימה) וקישורי תיקיות לנתיב. הם מחוברים ל-`_showAuthorBooks` ול-`_openCategory` הקיימים. לא נוסף מנגנון חיפוש או ניווט חדש.
- הנתיב מוצג בכרטיס כשיש לספר תיקיות, גם אם שדה הטקסט של הנתיב ריק.
- ברשת, Tab והחיצים ממשיכים לעבור מכרטיס לכרטיס, כמו כפתור הפעולות של הכרטיס. הקישורים מוחרגים ממסלול הפוקוס ופועלים בעכבר. ברשימה הגישה במקלדת מ-#5843 לא השתנתה.
- ספר מקטלוג חיצוני נשאר בלי קישורים, כמו ברשימה.
- לחיצה על שאר הכרטיס ממשיכה לבחור או לפתוח את הספר.

## צילומים מהאפליקציה

הצילומים נלקחו מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, תצוגת רשת וחלון 1280x800. הם צולמו לפני התיקון (upstream/dev) ואחריו, באותם צעדים.

**איתור "טור", העכבר על שם המחבר בכרטיס הראשון.** לפני התיקון אין לשם המחבר פעולה. אחרי התיקון מופיע "כל ספרי המחבר".

| לפני | אחרי |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/4231rest-real/before_search_grid.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/4231rest-real/after_search_grid.png) |

**אחרי לחיצה על שם המחבר "רבנו יעקב ב"ר אשר".** לפני התיקון לא קרה כלום: אותן 38 תוצאות, בלי סינון. אחרי התיקון מוצגים 8 ספריו, עם הצ'יפ "מחבר: רבנו יעקב ב"ר אשר".

![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/4231rest-real/author_click_before_after.png)

**אחרי לחיצה על "הלכה" בנתיב של הכרטיס.** לפני התיקון לא קרה כלום. אחרי התיקון נפתח מדף "הלכה" והאיתור הסתיים.

| לפני | אחרי |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/4231rest-real/before_after_category_click.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/4231rest-real/after_after_category_click.png) |

Closes #4231

## בדיקות

- בדיקה חדשה ב-`test/library/view/library_search_result_links_test.dart`, בקבוצה "grid cards", עם 6 בדיקות. היא בודקת, בכרטיסי רשת:
  - לחיצה על "טור" ועל "הלכה" בנתיב של תוצאת איתור;
  - לחיצה על המחבר בתוצאת איתור ובכרטיס בתוך מדף;
  - ספר של שני מחברים;
  - לחיצה על שם הספר, שעדיין בוחרת אותו.
- על upstream/dev נכשלות 5 מתוך 6 הבדיקות החדשות. רק בדיקת שם הספר עוברת. אחרי התיקון כל 20 הבדיקות בקובץ עוברות.
- `flutter test -j 1` על `test/library`, `test/design_system/responsive/library_setup_responsive_test.dart`, `test/navigation/main_window_library_load_failure_test.dart` ו-`test/perf/design_system_hot_paths_perf_test.dart`. אלה כל הקבצים שמייבאים את הקבצים ששונו:
  - בענף: 1285 עברו, 1 דולגה, 0 נכשלו;
  - על upstream/dev: 1279 עברו, 1 דולגה, 0 נכשלו;
  - ההפרש הוא 6 הבדיקות החדשות.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים ששונו. `dart tool/ui_lint_cli.dart` לא מוצא הפרות חדשות (הפלט זהה לזה של upstream/dev).

<!-- SUITE -->
