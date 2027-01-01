## מה היה שבור
בממשק באנגלית נשארו בעברית 11 טקסטים שנכנסו ב-PRs שלנו בלי `settingsText`, במסכים שחלקם כבר מתורגם. הרשימה נלקחה מ-TABLE.tsv של en0101, רק מהשורות שלנו:

| PR | קובץ | הטקסט |
|---|---|---|
| #8022 | `bookmarks/view/bookmark_screen.dart` | הוסף סימניה לספר (פתיחה במקום האחרון): כפתור, שורת הכפתור בתחתית וה-tooltip |
| #7444 | `search/view/advanced_search_controls.dart` | מילה חילופית יכולה להיות מילה אחת בלבד |
| #8445 | `search/view/tantivy_search_results.dart` | טען תוצאות קודמות (N), טען תוצאות נוספות (N) |
| #5835 | `search/view/tantivy_search_results.dart` | באנר "ייתכן שהתוצאות חלקיות..." |
| #7216 | `text_book/view/page_shape/page_shape_screen.dart` | אין <מפרש> בקטע זה |
| #7047 | `text_book/view/page_shape/page_shape_settings_panel.dart` | המפרשים והטורים המוסתרים יחולו על כל ספרי "<קטגוריה>" |
| #7020 | `text_book/view/page_shape/page_shape_settings_panel.dart` | החל את רוחב העמוד, והשורה שמתחתיו |
| #7787 | `text_display/view/text_display_bar_button.dart` | השינויים חלים על כרטיסייה זו בלבד; ציוני המפרשים נשמרים לספר |
| #7952 | `widgets/lists/commentators_selection_panel.dart` | אין מפרשים לשורה זו |

## התיקון
- כל טקסט עובר דרך `context.settingsText`, והתרגום נוסף ל-`settings_en.arb`. הקטלוג נוצר מחדש (`dart run tool/generate_settings_l10n.dart`).
- ערכים דינמיים (מספר, שם מפרש, שם קטגוריה) עוברים כ-placeholders, בלי שרשור, כמו שכתוב ב-`docs/agent_ui_reference.md` סעיף 11.
- בעברית הטקסט נשאר זהה, תו בתו.
- את "מילה חילופית..." חלונית החיפוש (`search_word_options.dart`) כבר מעבירה דרך `settingsText(error)`. היה חסר רק התרגום, והוא נוסף ל-arb. ב-`advanced_search_controls.dart` לא נגעתי: ה-PR הפתוח #8600 משנה את אותה שורה, ושם גם התוויות שמסביב עדיין בעברית.
- בדיקת השמירה של #8022 (`book_bookmark_menu_guard_test.dart`) סורקת את lib ומוודאת שהתווית של סימניית הספר נמצאת רק ב-`bookmark_screen.dart`. עכשיו התווית נמצאת גם כמפתח בקטלוג המחולל. הבדיקה מדלגת על הקובץ הזה, כי הוא טבלת תרגום ולא מקום שמוסיף סימנייה. ההחלטה שהבדיקה שומרת עליה לא השתנתה.

## מה לא שונה, ולמה
- "פתח ועבור לכרטיסייה" (`utils/ui/context_menu_utils.dart`): ב-#5564 רק תוקן הכתיב. הטקסט עצמו ישן, ואף פריט בתפריט ההקשר של המפרש לא מתורגם. תרגום של פריט אחד היה יוצר תפריט מעורב.
- שם הקובץ "ייצוא הערות אוצריא" (#7713, פעמיים): זה שם קובץ עברי עם תאריך עברי, כך הוחלט ב-#7667. זה נתון ולא טקסט ממשק.
- טקסטים של אחרים שליד הטקסטים שלנו נשארו כמו שהם. דוגמאות: "טוען...", "השינויים נשמרים לספר זה", "לא נמצאו מפרשים תואמים", "אין סימניות בספר זה", "חיפוש בסימניות", ושאר הטקסטים בפאנל צורת הדף. הם מופיעים ב-TABLE.tsv של en0101 בשורות שאינן שלנו.
- לא נוספו כללי תרגום חדשים.

## צילומים מהאפליקציה
Linux build (debug) על Xvfb, ספרייה v45-20261229144852, חלון 1400x900, הממשק הועבר לאנגלית בהגדרות (`UpdateSettingsLanguageCode('en')`). לפני: dev 8bd2d6a12. אחרי: הענף.

| מסך | לפני | אחרי | זה לצד זה |
|---|---|---|---|
| סימניות של ספר (בראשית) | [before](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/before_bookmarks.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/after_bookmarks.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/pair_bookmarks.png) |
| פאנל תצוגת הטקסט | [before](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/before_display.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/after_display.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/pair_display.png) |
| הגדרות תצוגת טורים | [before](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/before_columns.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/after_columns.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/en0101b-real/pair_columns.png) |

מה נבדק באפליקציה הרצה (עם `find.text`, בשתי הריצות):
- הסרגל מציג Library ו-Settings.
- "הוסף סימניה לספר (פתיחה במקום האחרון)": לפני מופיע בעברית, אחרי "Add a book bookmark (opens at the last place)".
- הערת השוליים של פאנל תצוגת הטקסט: לפני בעברית, אחרי באנגלית.
- "החל את רוחב העמוד" והשורה שמתחתיו: לפני בעברית, אחרי באנגלית.
- errors.txt: בכל ריצה נוספה רק השורה של בדיקת עדכון הספרייה (403). ה-proxy של הסביבה חוסם את רשימת ה-releases. אין FLUTTER ERROR.

את שאר הטקסטים לא הצגתי באפליקציה: תוצאות חיפוש צריכות אינדקס, ו"אין מפרשים לשורה זו" צריך שורה שיש לה רק מפרשים נדירים. הם נבדקו בקטלוג ובבדיקות.

## בדיקות
- `test/settings/l10n/english_texts_0101_test.dart` (חדשה): לכל אחד מ-11 הטקסטים יש תרגום באנגלית, והעברית זהה למקור. היא בודקת גם שה-placeholders מוחלפים. ב-dev היא נכשלת (2 מתוך 2), ובענף היא עוברת.
- `flutter test test/settings/l10n/`: כל הבדיקות עוברות. הבדיקה בודקת שכל מפתח בקוד נמצא ב-arb, ושאין ב-arb מפתח שלא בשימוש.
- בדיקות קשורות: 95 קבצים שמייבאים את הקבצים שנגעתי בהם או מחפשים את הטקסטים, יחד עם `test/settings/l10n`, עם `flutter test -j 3`:
  - ב-dev 8bd2d6a12: 1247 עברו, 0 נכשלו, 0 דולגו (95 קבצים).
  - בענף, יחד עם הקובץ החדש: 1249 עברו, 0 נכשלו, 0 דולגו (96 קבצים: אותן 1247 ועוד 2 החדשות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: יציאה 0, ו-baseline.json לא השתנה.
- `git merge-tree` מול 63 ה-PRs הפתוחים: אין התנגשות חדשה. (ההתנגשות היחידה, מול #8600, נמנעה כשלא נגעתי ב-`advanced_search_controls.dart`.)

<!-- SUITE -->
