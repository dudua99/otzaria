## מה השתנה

קובץ אחד: `test/search/view/in_book_snippet_style_test.dart`. בדיקה אחת חוזקה, בלי להסיר בדיקות. נבדקו כל בדיקות החיפוש (`test/search/`, כ־150 קבצים) ונמצאה בעיה אחת בלבד.

## מה נבדק

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 643a03f6b | `test/search/view/in_book_snippet_style_test.dart:12`, "replaces the holy names when the setting asks" | `withHolyNamesSetting` (`lib/search/view/in_book_snippet_style.dart`) — משמשת בכותרות ובקטעי התוצאות של חלוניות החיפוש בספר | הציפייה חושבה מאותה פונקציה (`utils.replaceHolyNames(text, style: settings.holyNameStyle)`) ועם סגנון ברירת המחדל. לכן הסרת `style: settings.holyNameStyle` מהקוד עצמו לא שברה אותה | אין | חוזקה: נבחר סגנון שאינו ברירת המחדל (`hehApostrophe`) והתוצאה נבדקת מילולית (`ויאמר ה' אל משה`). מוטציה: `utils.replaceHolyNames(text)` בלי הסגנון — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות

- `test/search/view`: בסיס 2 עברו / 0 נכשלו / 0 דולגו; ענף 2 / 0 / 0.
- כל `test/search` על הענף (לפני השינוי הזה, זהה לבסיס חוץ מהקובץ): 1615 עברו / 0 נכשלו / 4 דולגו.
- כיסוי של `lib/search/view/in_book_snippet_style.dart`: זהה בבסיס ובענף (שורות 30–32 מכוסות).
- `dart analyze` ו־`dart format --set-exit-if-changed` על הקובץ: נקי.
- ההפרש מול dev: קובץ בדיקה אחד בלבד.

- בדיקת QA בלתי תלויה: המוטציה `utils.replaceHolyNames(text)` (בלי הסגנון) ב-`withHolyNamesSetting` — הבדיקה הקודמת מ-dev עוברת עליה (2/0), הבדיקה המחוזקת נכשלת. `test/search` על הענף: 1615 עברו / 0 נכשלו / 4 דולגו.

<!-- SUITE -->
