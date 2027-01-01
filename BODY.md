## מה היה שבור
בספר מקרא מחולק (שמואל א, מלכים א, דברי הימים א, עזרא), כשהמפרשים מוצגים ככרטיסים בתוך הטקסט, גלילה בתוך כרטיס מפרש ארוך עד סופו הציגה לרגע (פריים אחד) את הפס "המשך ל…" שבתחתית, גם בראש הספר.

## הסיבה
ב-e8578b019 (PR #7839) הכפתור `SplitBookNextPartButton` מאזין להודעות הגלילה של כל מה שמתחתיו, ולא רק של רשימת הטקסט. כרטיס מפרש מורחב הוא רשימה מקוננת. כשהוא מגיע לסופו, ה-`extentAfter` שלו הוא 0, והכפתור חשב שהגענו לסוף הספר.

## התיקון
`_onScrollMetrics` מטפל רק בהודעות עם `depth == 0`, כלומר רק בהודעות של רשימת הטקסט עצמה. כך כבר עושים שאר המאזינים על אותה רשימה: `ScrollablePositionedListScrollbar`, `LineScrollController.trackUserScroll` וה-`ScrollStartNotification` שעוטף את הכפתור ב-combined_book_screen.

אין issue פתוח. זה תיקון לבאג שנכנס ב-#7839.

## בדיקות
- בדיקה חדשה: `test/text_book/view/split_book_next_part_nested_scroll_test.dart`. היא גוללת כרטיס מפרש בראש שמואל א בעשרה צעדים. על dev הפס מופיע בפריים אחד (Expected: 0, Actual: 1), ועם התיקון הוא לא מופיע.
- `test/text_book/view/split_book_next_part_button_test.dart` עובר במלואו (הפס עדיין מופיע בסוף הספר, גם בשינוי גודל החלון).
- בדיקות קשורות (112 קבצים שמייבאים את split_book_next_part_button, combined_book_screen, page_shape_screen או simple_text_viewer), `flutter test -j 1`:
  - בענף: 1,136 עוברות, 3 נכשלות, 0 מדולגות.
  - ב-dev ‏b06af8482: 1,135 עוברות, 4 נכשלות, 0 מדולגות.
  - 3 הכישלונות בשניהם הם קבצי עזר בלי `main` (`issue6516_notes_marker_fixture.dart`, `page_shape_commentary_no_links_harness.dart`, `page_shape_inline_markers_harness.dart`), שנכנסו לרשימה רק בגלל ה-grep. הכישלון הנוסף ב-dev הוא הבדיקה החדשה.
- `dart analyze` ו-`dart format` נקיים על הקבצים שנגעתי בהם. ב-`tool/ui_lint_cli.dart` אין הפרות חדשות.

<!-- SUITE -->
