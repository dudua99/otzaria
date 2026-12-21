## מה היה שבור

בגרסה 0.9.99 יש כמעט בכל ספר כותרת קטע בצבע חום (צבע הקישור), ומתחתיה קו תחתון שחור. המדווח כתב: "או שגם הקו מתחת יהיה חום או שלא יהיה קו". הוא גם ענה שזה קורה "בכל ספר בגירסה 99".

דוגמה מהדיווח: "דף טו" בספר "מראי מקומות הערות וציונים על תורה אור" (418), בתצוגה רגילה ומפוצלת.

## הסיבה

מאז df879a6226 (‏#6011, קישור סמני סעיפים לבסיס מוצהר), כל כותרת קטע שמקושרת לבסיס עטופה בקישור:
`<h3><a class="section-source" href="otzaria://anchor?...">דף טו</a></h3>`.
לכן הכותרת מקבלת את עיצוב הקישור: צבע הקישור וקו תחתון. זה חדש ב-0.9.99, ולכן הקו מופיע עכשיו בכל ספר שיש בו כותרות כאלה.

כלל ה-CSS של `<a href>` ב-`smart_text_css.dart` קובע רק `color`, ולא את צבע הקו. ב-CSS הקו מקבל כברירת מחדל את צבע האותיות (`currentcolor`). ב-Flutter `decorationColor` שלא נקבע נלקח מ-`DefaultTextStyle` של ערכת הנושא, כלומר `onSurface`, צבע כמעט שחור. אותה בעיה קיימת בכל קישור בטקסט הספר, וגם במצב הרציף (`linkStyle` ב-`reader_line_spec.dart`).

## התיקון

- `smart_text_css.dart`: כלל `<a href>` מוסיף `text-decoration-color: currentcolor`. זה מקור ה-CSS היחיד לשני מסלולי הרינדור (ספאנים ו-HtmlWidget), ובשניהם `currentcolor` נפתר לצבע האותיות. קישור עם צבע inline משלו מקבל קו באותו צבע.
- `smart_text_widget.dart`: אותה תוספת בכלל הקישורים של markdown.
- `reader_line_spec.dart`: במצב הרציף `linkStyle` מקבל `decorationColor` בצבע הקישור.

הקו נשאר, ועכשיו הוא בצבע הקישור. אין הגדרה חדשה.

Fixes #7404

## צילומים מהאפליקציה

האפליקציה האמיתית: בניית Linux debug על Xvfb, ספרייה v41, ערכת ברירת המחדל. הספר 418 פתוח בשורה 940 ("דף טו"), בתצוגה מפוצלת ולא רציפה.

לפני / אחרי (הגדלה פי 3 של אזור הכותרת):

![לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/75d1e3856a808977484d4bd0761c798ba3a030fd/compare_7404.png)

- לפני: https://raw.githubusercontent.com/dudua99/otzaria/75d1e3856a808977484d4bd0761c798ba3a030fd/before_7404.png
- אחרי: https://raw.githubusercontent.com/dudua99/otzaria/75d1e3856a808977484d4bd0761c798ba3a030fd/after_7404.png

מדידת פיקסלים בשורת הקו שמתחת ל"דף טו" (y=175, ‏x=1421–1479): לפני 59/59 פיקסלים `#201b13` (שחור). אחרי 59/59 פיקסלים `#805610`, שהוא צבע האותיות.

## בדיקות

- בדיקה חדשה `test/widgets/smart_text/link_underline_color_test.dart`. היא בודקת את הסגנון שהפסקה באמת מציירת, כולל DefaultTextStyle של הערכה:
  - כותרת `section-source`, קישור רגיל וקישור עם צבע inline. גם במסלול הספאנים וגם ב-HtmlWidget.
  - קישור במצב הרציף.
- על upstream/dev: 3 נכשלות. הקו `#201b13` במקום `#805610`.
- על הענף: 3 עוברות.
- בדיקות קשורות עם `flutter test -j 1`: 394 קבצים, כל test/widgets/smart_text, כל test/text_book וכל קובץ בדיקה שמייבא את SmartTextWidget / smart_text_css / reader_line_spec / ReaderParagraphRun.
  - ענף: 4962 עברו, 1 דולגה, 0 נכשלו (כולל 3 החדשות).
  - בסיס upstream/dev a1ec75174: ‏4959 עברו, 1 דולגה, 0 נכשלו.
- בדיקת QA עצמאית: הבדיקה החדשה נכשלת 3/3 על upstream/dev a1ec75174 ועוברת 3/3 על הענף. test/widgets/smart_text וכל קובץ בדיקה שמייבא את smart_text_css / smart_text_widget / reader_line_spec (75 קבצים), `-j 1`: ענף +1176 -1, בסיס +1173 -4. ה-1 בשניהם הוא `test/support/issue6516_notes_marker_fixture.dart`, קובץ עזר בלי `main` שנטען ברשימה. ה-3 הנוספים בבסיס הם הבדיקות החדשות.
- `dart analyze` ו-`dart format` נקיים על הקבצים שנגעתי בהם. `tool/ui_lint_cli.dart`: אין הפרות חדשות, ה-baseline לא השתנה.
<!-- SUITE -->
