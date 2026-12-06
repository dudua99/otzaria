## הבעיה
מתחת לאזור התמונות בטופס הדיווח מופיעה ההנחיה "עד 10 MiB לקובץ, ועד 20 MiB לכל הצרופות יחד (1 MiB = 1,048,576 בתים)." (#6754). התוספת בסוגריים מבלבלת את המשתמש: הגדלים כבר תואמים למה שסייר הקבצים של Windows מציג. בנוסף, הכיוון הדו-כיווני של השורה משבש אותה, והיא נראית כמו "1 1,048,576 = MiB בתים".

## הסיבה
את המשוואה הוסיף e11711da3 ("דיווחים: טיוטות מקומיות, תאימות העברה, צרופות ומיקום טעות"). אותו טקסט מופיע גם בהודעת השגיאה על צרופה לא תקינה.

## התיקון
- הסוגריים הוסרו משני המקומות: `app_report_images_section.dart` ו-`app_report_result_snack.dart`.
- הסוגריים הוסרו גם מהתרגום האנגלי (`settings_en.arb`), ו-`settings_catalogs.g.dart` נוצר מחדש עם `dart run tool/generate_settings_l10n.dart`.
- המגבלות עצמן לא השתנו.

אם תעדיפו להשאיר את המשוואה, אפשר לעטוף אותה ב-LTR isolate, כדי שהסדר שלה לא ישתבש.

Closes #6754

## צילומים מהאפליקציה
הצילומים מהאפליקציה האמיתית: בניית Linux על Xvfb, ממשק בעברית, ספרייה v41.

לפני (upstream/dev e5a695d0c):
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6754-real/6754-before.png)

אחרי:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6754-real/6754-after.png)

השוואה של אזור ההנחיה (לפני משמאל, אחרי מימין):
![השוואה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6754-real/6754-compare.png)

## בדיקות
- שתי בדיקות חדשות ב-`test/app_report/view/app_report_images_section_test.dart`: ההנחיה וההודעה בלי "1,048,576". שתיהן נכשלות על upstream/dev.
- `flutter test -j 1` על כל `test/app_report/view`, ‏reporting_visual_qa, ‏qa_app_draft_database, ‏report_drafts_section, ‏reports_management_dialog וכל `test/settings/l10n`:
  - הענף: 307 עברו, 0 נכשלו.
  - הבסיס: 305 עברו, 0 נכשלו (בלי שתי הבדיקות החדשות).
- `dart analyze` ו-`dart format` נקיים, ו-ui_lint בלי שינוי.

<!-- SUITE -->
