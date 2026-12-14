## מה חסר
שם שולחן העבודה הפעיל לא מופיע בסרגל העליון. היום רואים אותו רק ב-tooltip של כפתור "החלף שולחן עבודה" (e9517e91c, issue #5501) או בפתיחת חלון ההחלפה.
לפי palmoni5 בדיון ("א מובן") — ה-PR מטפל רק בסעיף א. סעיף ב (קישור לשולחנות העבודה של Windows / בחירת שולחן בפתיחה) נשאר פתוח להחלטת המתחזקים.

## היסטוריה
אין כאן רגרסיה של הסרגל העליון: הכפתור הישן `WorkspaceIconButton` הציג את השם רק בריחוף ורק במסך הספרייה; הוא הוצא משימוש ב-c28f7427e ("שיפור עיצוב מסך ספרייה") ונמחק ב-5cccfca20 כקוד שאינו בשימוש.

## השינוי
ב-`lib/navigation/view/custom_title_bar.dart` כפתור החלפת שולחן העבודה (אייקון ה-+) הוא עכשיו `_WorkspaceSwitchButton`:
- **כשיש יותר משולחן עבודה אחד ובחלון רחב** (`WindowClass.expanded` ומעלה, 840 ומעלה) — גלולה אחת עם אייקון ה-+ ושם השולחן הפעיל: משטח ריחוף ולחיצה אחד, לחיצה בכל מקום עליה פותחת את חלון ההחלפה. הגלולה היא `BarButton.text` — כפתור הטקסט המושתק של הסרגלים (`onSurfaceVariant`) — באותו גובה, אותן פינות ואותו גודל אייקון של כפתורי ההיסטוריה והסימניות שלידה; השם במשקל רגיל, בשורה אחת, ונקטע בשלוש נקודות (הגלולה עד 200 פיקסלים).
- אחרי הגלולה פס אפור דק (`VerticalDivider`, `outlineVariant`, גובה 24 — כמו המפרידים שבין הכרטיסיות) שמבדיל אותה מהכרטיסיות.
- מתעדכן בהחלפת שולחן, בשינוי שם ובמחיקה (`context.select` על `WorkspaceBloc`). בחלון משני (ריבוי חלונות) יש `WorkspaceBloc` משלו, ולכן מוצג שם השולחן של אותו חלון.
- קורא מסך: השם הוא תווית הכפתור, וה-tooltip של הגלולה ("החלף שולחן עבודה (קיצור)") אינו חוזר עליו.
- **בשולחן יחיד, או בחלון בינוני/צר** — כפתור האייקון כמקודם, עם השם ב-tooltip ("נוכחי: …"). בחלון בינוני (600–840) הכרטיסיות וגלולות המצב שבאותה שורה צריכות את המקום.
- קופסת כפתורי הפעולה עברה מרוחב קבוע (105) לרוחב מינימלי 105: בלי גלולה הרוחב זהה, ואזור הגרירה של החלון ממלא אותה כמקודם.
- ל-`BarButton.text` נוספו `tooltip` ו-`maxLines`, ול-`ActionButton.ghost` נוסף `maxLines` (שלוש נקודות). ברירת המחדל לא השתנתה, ושאר המקומות שמשתמשים בהם לא שונו.

החלטות (לאישור המתחזקים), בלי הגדרה חדשה:
- מוצג **רק כשיש יותר משולחן עבודה אחד** — עם שולחן יחיד (ברירת המחדל "שולחן עבודה 1") השם אינו מוסיף מידע ורק תופס מקום מהכרטיסיות.
- מוצג **רק בחלון רחב** — בבדיקה ב-620 עם הרבה כרטיסיות וגלולת מצב, שם ברוחב קבוע גרם לגלישה של השורה.

## לפי הערת Nathaniel-260
"תנסה לחבר איך שהוא בין האיקון של ה+ לבין השם בצורה חלקה שתתאים לתוכנה" — עד עכשיו השם היה טקסט נפרד ליד כפתור ה-+, ונראו כשני רכיבים עם רווח ביניהם. עכשיו הם רכיב אחד: גלולה עם האייקון והשם, באותו סגנון של כפתורי הסרגל (ריחוף ולחיצה משותפים, פינות 8, צבע מושתק), ולחיצה על השם עושה מה שעשה ה-+. הפס האפור לפני הכרטיסיות (בקשת Y-PLONI) נשאר.

Refs #7033

## צילומים מהאפליקציה
בניית Linux אמיתית על Xvfb (DPR 1, ממשק בעברית), ספריית v41. לפני = הגרסה הקודמת של ה-PR (dbbf43b71: שם כטקסט נפרד + פס), אחרי = 0051d1b02 (גלולה). שני שולחנות עבודה: "גמרא ברכות" (פעיל) ו"שיעור ערב".

חצי ימין של הסרגל העליון, מוגדל פי 2 — לפני (למעלה) ואחרי (למטה):

| | |
|---|---|
| עיון, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/topbar_wide_reading_before_after_2x.png) |
| עיון, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/topbar_wide_reading_dark_before_after_2x.png) |
| ספרייה, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/topbar_wide_library_before_after_2x.png) |
| ספרייה, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/topbar_wide_library_dark_before_after_2x.png) |
| חלון בינוני 700 — כפתור אייקון בלבד, ללא שינוי | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/topbar_medium_reading_before_after.png) |

| 1280 | לפני | אחרי |
|---|---|---|
| עיון, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/before_wide_reading.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/after_wide_reading.png) |
| עיון, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/before_wide_reading_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/after_wide_reading_dark.png) |
| ספרייה, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/before_wide_library.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/after_wide_library.png) |
| ספרייה, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/before_wide_library_dark.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7033n-real/after_wide_library_dark.png) |

## בדיקות
- `test/navigation/custom_title_bar_test.dart`, קבוצת "active workspace name in the title bar (issues #5501, #7033)": הגלולה היא כפתור אחד שמכיל את אייקון ה-+ ואת השם, באותו גובה של כפתורי האייקון שלידה, ואין כפתור + נפרד; השם מוצג ומתעדכן בהחלפה, בשינוי שם ובמחיקה עד שולחן יחיד; טקסט משני במשקל רגיל; פס אפור בין הגלולה לכרטיסיות; קורא מסך מקבל את השם פעם אחת (תווית הכפתור) וה-tooltip אינו חוזר עליו; שם ארוך נקטע בשורה אחת בלי גלישה; חלון משני מציג את שם השולחן שלו; שולחן יחיד / בלי `WorkspaceBloc` / חלון צר — כפתור האייקון בלבד; חלון 620 עם 12 כרטיסיות וגלולת מצב — אין שם ואין גלישה; ה-tooltip בחלון בינוני ממשיך לשאת את שם השולחן (issue #5501).
- על הגרסה הקודמת של ה-PR נכשלות בדיקות הגלולה (dbbf43b71: "one button"; 3541890ff: "one button" ו"not read twice").
- `flutter test -j 1` על 85 קבצים (`test/navigation`, `test/workspaces`, כל קובץ בדיקה שמייבא את הסרגל העליון או את `WorkspaceBloc`, וכל קובץ שמייבא את `bar_button.dart` / `action_buttons.dart`): בענף **2934 עברו, 8 דולגו, 3 נכשלו**; בגרסה הקודמת של ה-PR (dbbf43b71) **2934 עברו, 8 דולגו, 3 נכשלו** — אותם שלושה בשניהם ואינם קשורים: שניים כי הסביבה רצה כ-root וקוראת גם קבצים בלי הרשאות (`navigation_repository_test` "מסד שאינו קריא", `plugin_bridge_adapter_test` "כשל באמצע הכתיבה"), ואחד הוא קובץ fixture של ui_lint (`test/design_system/fixtures/clean_uil_024.dart`) שאינו קובץ בדיקה ונכלל ברשימה בטעות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו — נקי. `dart tool/ui_lint_cli.dart` — זהה לבסיס, אין הפרות חדשות.

<!-- SUITE -->
