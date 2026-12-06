## מה היה שבור
בהדגשה שמגיעה מקישור יש שני סוגים:
- **הדגשת סעיף שלם** (`mark`) — בחירת טקסט מעליה נראית היטב.
- **הדגשת טקסט** (`m=`, קישור לטקסט מסוים בתוך הסעיף) — בחירה על המילים המודגשות כמעט אינה נראית; רואים אותה רק מחוץ להדגשה.

#5746 דיווח על זה ונסגר על סמך e8b6e677f ("מערכת עיצוב: איחוד העבודה מ־#4269"), שאיחד את **צבע** שתי ההדגשות. זו הייתה טעות שלנו: הצבע לא היה הבעיה, ולכן התקלה נשארה (#6756, בגרסת dev של 5.12 שכבר כוללת את e8b6e677f).

## הסיבה
- הדגשת סעיף היא רקע של מכל השורה (`readerLineBackgroundColor`), והיא מצוירת **מתחת** לפסקה. הבחירה מצוירת מעליה.
- הדגשת טקסט היא רקע של ספאן בתוך הפסקה (`background-color: otzaria-mark`, `source_text_highlight.dart` / `highLight(yellowBackground)`). ב-`RenderParagraph` של Flutter הבחירה מצוירת **לפני** הטקסט, ורקעי הספאנים מצוירים יחד עם הטקסט — כלומר מעל הבחירה. הרקע אטום ב-80% (`AppSurfaces.permanentMark`), ולכן הוא מסתיר את הבחירה כמעט לגמרי.

זו לא רגרסיה: כבר לפני e8b6e677f הרקע היה `rgba(255, 255, 0, 0.8)` של ספאן, עם אותה בעיה. הבדיקה הקיימת של #2198 (`search_highlight_selection_visible_test`, מקרה `linked`) דורשת שינוי של 8/255 בלבד, ולכן לא תפסה את זה.

## התיקון
`_RenderSelectionFillParagraph` (`lib/widgets/smart_text/selection_fill_text.dart`) היא כבר הפסקה הניתנת לבחירה של הקורא (נוספה ב-7c4f00f8c למילוי גובה השורה). היא מציירת עכשיו את חלק הבחירה שנופל על ספאן ברקע `AppSurfaces.permanentMark` **אחרי** הטקסט, כלומר מעל ההדגשה, ואת שאר הבחירה כרגיל:
- בזמן `paint`, הבחירה שהפריימוורק מצייר מתחת לטקסט אינה כוללת את טווחי ההדגשה (ב-`getBoxesForSelection`);
- אחרי הטקסט מצוירים טווחי הבחירה שבתוך ההדגשה, באותן תיבות ובאותו צבע בחירה.

התוצאה בפיקסל של הרקע זהה לבחירה מעל הדגשת סעיף (בחירה מעל צהוב). ההבדל היחיד: בתוך ההדגשה הבחירה מצוירת גם מעל האותיות, כך שהן מקבלות גוון קל של צבע הבחירה.

מה לא השתנה:
- ההדגשה כשאינה נבחרת — זהה לפיקסל (נבדק).
- רקע **התוצאה הנוכחית בחיפוש** נשאר מעל הבחירה, כדי לשמור על ניגודיות הטקסט שנקבעה ב-#2198 (הבדיקה שלה עוברת ללא שינוי).
- פסקאות שאינן ניתנות לבחירה, וכל המסלולים שאינם `SelectionFillRichText`.
- אין הגדרה חדשה ואין שינוי צבע.

Closes #6756

## בדיקות
- חדש: `test/widgets/smart_text/link_mark_selection_visible_test.dart` — שורה עם הדגשת טקסט מקישור (`SourceTextHighlight`, אותו מסלול כמו `buildReaderLineSpec` לקישור עם טווח), בהיר וכהה: ההדגשה לא נבחרת = הצבע של `permanentMark`, ואחרי בחירה הפיקסל = צבע הבחירה מעל ההדגשה (כמו בהדגשת סעיף). נכשלה על dev בשני הסגנונות (הפרש 37 ו-46 מתוך 255), עוברת אחרי התיקון.
- `test/widgets/smart_text/search_highlight_selection_visible_test.dart` (#2198, 18 מקרים) — עובר ללא שינוי.
- 92 קובצי בדיקה קשורים (`test/widgets/smart_text/**`, `test/text_book/view/reader_line/**`, וכל בדיקה שמייבאת את `selection_fill_text` / `smart_text_widget` / `continuous_reading_paragraph` / `inline_html_text` / `long_line_chunks` / `raised_markers`) עם `flutter test -j 1`: בענף — 1191 עברו, 0 דולגו; על upstream/dev — 1189 עברו, 0 דולגו (ההפרש: שתי הבדיקות החדשות). בשני המקרים שני קבצים "נכשלו בטעינה" — `test/support/issue6516_notes_marker_fixture.dart` ו-`test/widgets/smart_text/inline_parity_harness.dart` הם קובצי עזר בלי `main`, לא בדיקות.
- `dart analyze` ו-`dart format` על הקבצים שנגעו — נקי; `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

## צילומים מהאפליקציה
מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280x800, ערכה בהירה. שולחן ערוך, חושן משפט, רעב, ג — נפתח כמו קישור עם הדגשת טקסט (`markText` + טווח), ואז נבחרה כל הפסקה (בחירת הכול של אזור הבחירה בקורא).

השוואה (למעלה לפני, למטה אחרי) — המילים המודגשות "חולקין בזה כמו שנתבאר לעיל":
![לפני ואחרי](https://github.com/dudua99/otzaria/raw/b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17/compare_text_before_after.png)

מדידת פיקסלים באזור ההדגשה: לפני — `(242,227,139)`, כמעט כמו ההדגשה עצמה (הבחירה אינה נראית); אחרי — `(205,182,103)`, הבחירה נראית מעל הצהוב. טקסט נבחר רגיל — `(207,187,157)` בשני המקרים. מחוץ לאזור ההדגשה הצילומים זהים לפיקסל.

מסך מלא: [לפני](https://github.com/dudua99/otzaria/raw/b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17/before_text.png) · [אחרי](https://github.com/dudua99/otzaria/raw/b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17/after_text.png)

להשוואה, הדגשת סעיף שלם עם אותה בחירה — זהה לפיקסל לפני ואחרי: [לפני](https://github.com/dudua99/otzaria/raw/b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17/before_section.png) · [אחרי](https://github.com/dudua99/otzaria/raw/b5a3ad38a0e9ebbdc48802e676ae29bae30aaf17/after_section.png)

<!-- SUITE -->
