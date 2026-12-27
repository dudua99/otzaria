# rb7669 — ריבייס של PR #7669 על dev

- ענף: `feat/commentary-marker-spacing-4394f`, לפני: `829dd9c8e`, אחרי: `b0a3055b5` (28 קומיטים, על upstream/dev `e34af2750`).
- התנגשות אחת, בקומיט 5f0dbc816 ("בטור תג הסעיף מודפס כאות בלבד"), ב-`lib/printing/view/printing_screen.dart`:
  ב-dev (a9cb9059b / 6cd2e7c7c, #8108) הוספת בלוק הטקסט הוחלפה בזרימת פסקאות (`final text = ...`, `itemForLine`, `flushParagraph`).
  נשמר המבנה של dev כפי שהוא, ו-`turSeifLettersOnly(...)` הוכנס בתוך חישוב `text` — בדיוק כפי שהיה בענף. ארבעת המקומות של `turSeifLettersOnly` בקובץ נשמרו (4 לפני, 4 אחרי).
- `git range-diff`: כל שאר הקומיטים זהים (בשניים שינוי הקשר בלבד ב-smart_text_css.dart, בלי שינוי בתוכן). ההתנהגות שאושרה ע"י Bshlomecha ב-22.12 לא השתנתה.
- pubspec.yaml / pubspec.lock לא נגעו.

## בדיקות (Flutter 3.50.1, Linux)
- `dart analyze` על 33 הקבצים שבענף: No issues found. `dart format --set-exit-if-changed`: 0 שינויים. `dart tool/ui_lint_cli.dart`: יציאה 0, אין הפרות חדשות.
- `flutter test test/printing` + 22 קבצי הבדיקה של הענף: 761 עברו.
- `flutter test test/text_book test/widgets test/book_common`: 7,373 עברו, 1 מדולג (קיים), 0 נכשלו.
