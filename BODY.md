## מה היה שבור
בבורר המשותף `AppSegmentedControl` תווית נשברה באמצע מילה או נחתכה, אף שהייתה פריסה שבה היא נכנסת שלמה. #8493 דיווח על "קטגוריה" בחלונית "הגדרות תצוגת טורים". PR #8506 (מוזג) תיקן את הבוררים עם `twoRowsWhenClipped`. המעצב העיר ב-#8506 שאותה בעיה קיימת במקומות אחרים. ה-PR הזה ממשיך את #8506 ולא מחליף אותו: הוא מחיל את אותו כלל על כל שאר הבוררים, גם בבורר של שתי אפשרויות.

מדידה של כל 53 הקריאות שתוויותיהן כתובות בקוד: 5 רוחבים (240–480), הגדלת טקסט 1.0 ו-1.3, עברית ואנגלית, בגופן Liberation Sans (במידות Arial). ב-1,060 מצבים, לפני #8506 הייתה מילה שבורה ב-83 מהם, ב-19 קריאות. אחרי #8506 נשארו 64. בענף הזה אין אף אחד.

גם ב-Windows, בגופן Segoe UI, נמדדו 9 מקומות. הבולטים: `crash_prompt_dialog`, `personal_note_link_dialog`, `tikkun_export_dialog` (שני בוררים), `books_list_dialog` ו-`text_correction_editor`. ב-dev יש מילה שבורה ב-39 מתוך 108 מצבים. בענף נשאר מצב אחד, שבו התווית ארוכה מכל הבורר (פירוט בהמשך).

## הסיבה
- `_labelFits` מדד את התווית אחרי פריסה ברוחב המקטע. עם `maxLabelLines: 2` מילה שנשברה אות-אות לא חרגה משתי שורות, ולכן נחשבה נכנסת (5e73c1b15). את זה תיקן #8506.
- המדידה הזו, ומה שבא אחריה (ריווח צר, שתי שורות), רצה רק עם `twoRowsWhenClipped` ורק ביותר משתי אפשרויות. בשאר הבוררים הפריסה נקבעה רק לפי סף קבוע (96 למקטע).
- בבורר של שתי אפשרויות נבדק רק אם התווית חורגת ממספר השורות, לא אם מילה בה נשברת.

## התיקון
כלל אחד בפקד המשותף, לכל הבוררים:
- **כשהתוויות נכנסות, הפריסה בדיוק כמו היום.** אין שינוי של פיקסל בבורר שנכנס. בכל 1,060 המצבים שבהם התוויות נכנסו, הענף זהה ל-#8506.
- **אחרת, לפי הסדר:**
  1. שורה אחת בריווח הצר (8 מכל צד; זה מ-#8506);
  2. שתי שורות צמודות שנראות כפקד אחד: קו משותף, עיגול רק בפינות החיצוניות (גם זה מ-#8506);
  3. אם גם זה לא נכנס, ובשתי אפשרויות תמיד: אפשרות אחת בכל שורה, באותה מסגרת.
- **כשגם אפשרות בשורה לבדה לא נכנסת** (מילה ארוכה מכל הבורר), נשארת הפריסה של היום, והתווית המלאה מוצגת בריחוף, כמו היום.
- בשתי אפשרויות נמדדת גם המילה הארוכה, ולא רק מספר השורות.
- תוצאת המדידה נשמרת במטמון של 256 תוצאות, כך שבנייה חוזרת של בורר שנכנס אינה מודדת שוב. המפתח כולל את התוויות, האייקונים, הרוחב, הסגנון (גופן, משקל), ההגדלה, הגדרות הנגישות של הטקסט (ריווח אותיות ומילים, גובה שורה, טקסט מודגש), הכיוון והשפה. כשגופן נטען בזמן ריצה (גופן מערכת), המטמון מתרוקן, כמו המטמון של `textOverflows`.

אין הגדרה חדשה ואין אפשרות ציבורית חדשה. `twoRowsWhenClipped` נשאר: הוא קובע שהמדידה מעדיפה תוויות מלאות עם אייקונים גם מתחת לסף 96. בלעדיו הסף קובע כמו היום, וזה שומר על כל הפיקסלים של בוררים שנכנסים.

Refs #8493 (ה-issue נסגר עם #8506. כאן התיקון של שאר הבוררים, לפי ההערה של המעצב ב-#8506.)

## צילומים
**Windows, גופן Segoe UI.** אלה לא צילומים של מסכי האפליקציה. זו בדיקת integration שרצה ב-exe אמיתי של Windows (runner ‏windows-2025), ומציירת את הבורר של כל מקום עם התוויות והערכה של האפליקציה. הרוחבים הם 200 עד 480, וההגדלה 1.0 ו-1.3. התמונות לפני (dev ‏aa70ad07f) ואחרי (הענף) נמצאות ב-[qa-shots/segall8506-win](https://github.com/dudua99/otzaria/tree/qa-shots/segall8506-win). הטבלאות: [table-before.tsv](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/table-before.tsv), [table-after.tsv](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/table-after.tsv).

| מקום | מילה שבורה ב-dev | בענף |
|---|---|---|
| crash_prompt_dialog | 12/12 | 1/12 (רק ב-200 בהגדלה 1.3: "תמיד לשלוח אוטומטית" ארוכה מכל הבורר, ולכן נשארת הפריסה של היום עם ריחוף) |
| personal_note_link_dialog | 9/12 | 0 |
| tikkun_export_columns | 7/12 | 0 |
| tikkun_export_layout | 5/12 | 0 |
| books_list_dialog | 3/12 | 0 |
| text_correction_editor | 3/12 | 0 |
| text_display (שני בוררים), page_shape_scope | 0/36 | 0, אותה פריסה |

- [crash_prompt_dialog ב-1.0: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-crash_prompt_dialog-x1.0.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-crash_prompt_dialog-x1.0.png)
- [personal_note_link_dialog ב-1.3: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-personal_note_link_dialog-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-personal_note_link_dialog-x1.3.png)
- [tikkun_export_columns ב-1.3: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-tikkun_export_columns-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-tikkun_export_columns-x1.3.png)
- [tikkun_export_layout ב-1.3: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-tikkun_export_layout-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-tikkun_export_layout-x1.3.png)
- [books_list_dialog ב-1.3: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-books_list_dialog-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-books_list_dialog-x1.3.png)
- [text_correction_editor ב-1.3: לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-text_correction_editor-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-text_correction_editor-x1.3.png)

הבורר שבתמונה של המעצב ב-#8506 הוא "ספר זה / שולחן עבודה זה / גלובלי", בהגדרות של צורת הדף (`page_shape_settings_panel.dart`). אחרי #8506 הוא כבר תקין ב-dev בכל הרוחבים שנמדדו, והענף לא משנה אותו ([לפני](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/before-page_shape_scope-x1.3.png) / [אחרי](https://github.com/dudua99/otzaria/blob/qa-shots/segall8506-win/after-page_shape_scope-x1.3.png)).
<!-- REAL SHOTS NEEDED: צילומי מסך מלאים של האפליקציה, לפני ואחרי, בממשק עברית: crash_prompt_dialog ברוחב הצר ביותר שלו, personal_note_link_dialog, ייצוא תיקון קוראים, רשימת ספרים, עורך תיקון טקסט. -->

## בדיקות
- `test/widgets/controls/segmented_control_test.dart`, חמש בדיקות חדשות:
  - שתי אפשרויות עם תווית בשתי שורות: כשמילה לא נכנסת, אפשרות בכל שורה. כשהיא נכנסת, שורה אחת.
  - שלוש אפשרויות בשורה אחת בלי `twoRowsWhenClipped`: תווית שנחתכת עוברת לשורות.
  - בנייה חוזרת באותו רוחב אינה מודדת שוב.
  - שינוי של ריווח אותיות, ריווח מילים, גובה שורה או טקסט מודגש (מהנגישות) מודד שוב.
  - גופן שנטען מרוקן את המטמון.
  - שתי הראשונות נכשלות ב-dev. שלוש האחרונות נכשלות בלי המטמון, או בלי השדה המתאים במפתח שלו.
- בדיקות קיימות שהותאמו לכלל:
  - ארבע בדיקות הניחו תווית חתוכה או שתי שורות: #1862 (עכשיו עם תווית שלא נכנסת גם בשורה לבדה), מקטע צר מ-96 ברוחב 800, ‏2×2 בלי ההגדרה, ו-"לבן" בשתי שורות ברוחב 260.
  - "תווית מקטע קטועה בשל ריווח נגישות ניתנת לקריאה בריחוף" (של #8506): תווית של שתי אפשרויות שנכנסת לבד בשורה מוצגת עכשיו שלמה. החיתוך והריחוף נשארו לתווית שארוכה גם משורה לבדה.
- 21 קבצי הבדיקה שמשתמשים בבורר, `flutter test -j 1`:
  - בענף: ‏286 עברו, 2 דולגו, 0 נכשלו.
  - ב-dev ‏aa70ad07f: ‏281 עברו, 2 דולגו, 0 נכשלו. ההפרש הוא הבדיקות החדשות.
  - הגולדנים של הבורר לא השתנו.
- `dart analyze` ו-`dart format` על הקבצים שהשתנו: נקיים. `tool/ui_lint_cli.dart`: אין הפרות חדשות.
- `git merge-tree` מול dev ‏aa70ad07f: נקי. מול 42 ה-PRs הפתוחים: אין התנגשות חדשה.
<!-- SUITE -->
