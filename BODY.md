## מה היה לא ברור
בתפריט הלחצן הימני, תחת "מפרשים", הופיע הפריט "הצג רק מפרש אחד (נשמר לספר)". המדווח לא הבין מה הוא עושה (#6964).

הפריט נוסף ב-3f21f242dc (#6183): בחירת מפרש מתוך תת־התפריט מחליפה את כל בחירת המפרשים בספר במפרש הזה בלבד, והבחירה נשמרת לספר.

## התיקון
ניסוח בלבד, לפי ההצעה של Bshlomecha בשרשור (9.12): **"הצג בספר זה מפרש יחיד"**. הניסוח כבר אומר שהבחירה היא לספר הזה, ולכן "(נשמר לספר)" יורד.

- ברירת המחדל ב-`lib/book_common/utils/commentators_menu.dart`, ושלושת המסכים שמעבירים את הטקסט: PDF (`pdf_book_screen.dart`), תצוגה משולבת (`combined_book_screen.dart`) וצורת הדף (`simple_text_viewer.dart`).
- מפתח התרגום ב-`settings_en.arb`; `settings_catalogs.g.dart` נוצר מחדש ב-`dart run tool/generate_settings_l10n.dart`. באנגלית: "Show a single commentator in this book".
- ההתנהגות לא השתנתה.

Closes #6964

## בדיקות
- commit ראשון: 6 קובצי הבדיקות שמשווים את הטקסט עודכנו לניסוח החדש. על upstream/dev ‏(6f0668b34) הם נכשלים: ‎+94 −14.
- על הענף: אותם 6 קבצים ועוד `test/settings/l10n` (כולל בדיקת הקטלוג): ‎+263 −0 (כולם עוברים). על הבסיס, עם הבדיקות של הבסיס: ‎+263 −0.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: יוצא ב-0, בלי הפרות חדשות.
- אין קונפליקט חדש מול 63 ה-PR הפתוחים.

<!-- SUITE -->
## צילומים מהאפליקציה

אפליקציה אמיתית, בניית Linux על Xvfb, ספרייה v41, חלון 1280x800.
- **לפני:** upstream/dev ‏6f0668b34.
- **אחרי:** הענף ‏48500ecc7.

בבראשית: לחצן ימני בגוף הטקסט, ואז "מפרשים על פסקה זו". לפני משמאל, אחרי מימין. לפני: "הצג רק מפרש אחד (נשמר לספר)". אחרי: "הצג בספר זה מפרש יחיד".

![לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6964-real/compare_commentators_menu.png)

החלון המלא: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6964-real/before_commentators_menu.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6964-real/after_commentators_menu.png)
