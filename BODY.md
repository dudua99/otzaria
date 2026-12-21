## מה היה שבור
בגרסה 0.9.99 כותרות של ספרי מפרשים שמקושרות למקור (למשל "דף יא." בתוספות על עירובין), וגם סמני סימן/סעיף מקושרים, מוצגות בצבע הקישור (חום) אבל עם קו תחתון שחור/כהה מתחתיהן.

## הסיבה
זו אותה תקלה של #7404. הקישור לכותרת ולסמן נוסף ב-df879a6226 (#6011) כ-`<a class="section-source" href>` (`decorateSectionSource` / `prependSectionMarker`). כלל ה-`<a href>` ב-`smart_text_css.dart` קבע רק `color`, ולכן Flutter לקח את צבע הקו מ-`DefaultTextStyle` של ערכת הנושא (onSurface). כך גם `linkStyle` ב-`reader_line_spec.dart` במצב רציף.

הכותרות והסמנים המקושרים נוצרים רק במסכי הספר (`combined_book_screen`, `simple_text_viewer` בטקסט הראשי), כלומר כשספר המפרש פתוח כספר. הם מרונדרים ב-`SmartTextWidget` או ב-`ReaderParagraphRun`. חלונית המפרשים בצד לא מוסיפה קישורים לכותרות.

## התיקון
התיקון נמצא ב-#7912: `text-decoration-color: currentcolor` לקישור (וגם בכלל ה-markdown), ו-`decorationColor` ב-`linkStyle` של המצב הרציף. ה-PR הזה מוסיף רק בדיקה שמכסה את המקרים מהדיווח: כותרת מפרש מקושרת וסמן "[סימן א]" מקושר, בערכה בהירה וכהה, בשני מסלולי הרינדור של `SmartTextWidget` ובמצב רציף.

Fixes #7888

## בדיקות
- בדיקה חדשה `test/widgets/smart_text/commentary_heading_underline_test.dart`: ב-upstream/dev a1ec75174 נכשלים 6 מתוך 8 מקרים (צבע הקו הוא צבע הטקסט של ערכת הנושא), ועם התיקון של #7912 עוברים 8/8.
- `flutter test -j 1 test/widgets/smart_text test/text_book/utils/section_source_links_test.dart test/text_book/utils/inline_section_markers_test.dart`: בענף 612 עברו, 0 נכשלו, 0 דולגו. בבסיס 601 עברו, 0 נכשלו, 0 דולגו (ההפרש: 3 הבדיקות של #7912 ו-8 החדשות).
- `dart analyze` ו-`dart format` נקיים. `ui_lint` בלי הפרות חדשות.

<!-- SUITE -->
