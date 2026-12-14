## מה השתנה
בהגדרות > ספרייה > ספרים אישיים, הכפתור "סרוק מחדש תיקיות אישיות" היה גלוי רק אחרי פתיחת החץ ▾ של שורת "הוסף תיקייה" — הוא ישב בשורת ההסבר "הצגה או הוספה של הקבצים" שבתוך הענף. עכשיו הוא בשורת "הוסף תיקייה" עצמה, ליד כפתור ההוספה, וגלוי תמיד כשיש תיקיות אישיות (בלי תיקיות אין מה לסרוק, והוא לא מוצג).

לפי הצעת המדווח המקורית, שהבעלים בחר: palmoni5 ב-#7053 ‏(14.12): "לא להחזיר את הכפתור. לדעתי לקבל את הצעת המדווח המקורית" (תוייג Nathaniel-260 למילה האחרונה), ו-12.12: "אם כבר בצד השני כמובן". הכפתור הוצב בצד השני של כפתור "הוסף תיקייה" — בינו לבין שם השורה, ולא בין הכפתור לחץ. אם הכוונה הייתה לצד אחר — זה שינוי סדר של שורה אחת.

- אותו אייקון, אותו tooltip ואותה פעולה (RescanCustomFolders), אותו מצב טעינה בזמן סריקה; טוקנים קיימים בלבד (AppTokens.spaceSM). אין הגדרה חדשה.
- בשורת ההסבר שבתוך הענף נשאר כפתור "מידע נוסף".
- כפתור הרענון הראשי של הספרייה (library_browser.dart) לא נגעו בו, לפי palmoni5.

Closes #7053

## צילומים מהאפליקציה
בניית Linux אמיתית של האפליקציה על Xvfb, ספריית v41, ממשק בעברית, DPR 1. לפני = upstream/dev aa2dcb38d, אחרי = הענף. משמאל לפני, מימין אחרי. הענף סגור (מצב ברירת המחדל):

רוחב 1280, בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7053r-real/compare_panel_light_1280.png)

רוחב 760, בהיר:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7053r-real/compare_panel_light_760.png)

רוחב 1280, כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7053r-real/compare_panel_dark_1280.png)

רוחב 760, כהה:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7053r-real/compare_panel_dark_760.png)

הענף פתוח (רוחב 1280, בהיר) — בלפני הכפתור בשורת ההסבר, באחרי רק "מידע נוסף" נשאר שם:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7053r-real/compare_panel_light_1280_expanded.png)

## בדיקות
- בדיקות חדשות ב-`test/settings/services/custom_folders/custom_folders_panel_test.dart`: הכפתור גלוי בשורת "הוסף תיקייה" בלי לפתוח את הענף, ברוחב 360 וברוחב 900, ולחיצה עליו מפעילה סריקה (נכשלות על dev); בלי תיקיות אין כפתור.
- חבילות קשורות (`test/settings/services/custom_folders`, `test/settings/panels`, ובדיקות לשונית הספרייה), `flutter test -j 1`: בענף 284 עברו / 1 נכשלה / 0 דולגו; על dev ‏281 עברו / 1 נכשלה / 0 דולגו. הכישלון זהה בשניהם ואינו קשור: `personal_books_import_service_test` "תיקיית יעד ללא הרשאת כתיבה" — בסביבת הבדיקה רצים כ-root ולכן הרשאות כתיבה לא נאכפות.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים בקבצים שנגעו; `tool/ui_lint_cli.dart` — פלט זהה ל-dev.

<!-- SUITE -->
