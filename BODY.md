## מה היה שבור
במצב יד בצפיין ה-PDF (הכפתור "מצב יד — גלילה בגרירת העכבר") הסמן הוא יד פתוחה. גם בזמן שלוחצים על העכבר וגוררים את הדף הוא נשאר יד פתוחה, ואין סימן לכך שהיד "תפסה" את הדף. כך מתנהגות תוכנות PDF אחרות (PDF-XChange, דפדפנים), וזה מה שהמדווח ביקש.

## הסיבה
מאז שמצב היד נוסף (7b9e77370, #916) ה-MouseRegion סביב הצפיין מחזיר תמיד `AppCursors.grabOf(context)`. סמן הגרירה `AppCursors.grabbingOf` כבר קיים ומשמש בדפדוף בתצוגת ספר, אבל מצב היד לא משתמש בו.

## התיקון
ה-Listener שכבר עוטף את הצפיין מעדכן `ValueNotifier<bool>`: ערך true בלחיצה על הלחצן הראשי, וערך false בשחרור או בביטול. רק ה-MouseRegion מאזין לו (הצפיין מועבר כ-child), ולכן לחיצה לא בונה מחדש את המסך כולו. במצב יד הסמן הוא `grabbingOf` כשהלחצן לחוץ, ו-`grabOf` כשהוא לא לחוץ. מחוץ למצב יד לא השתנה כלום (`MouseCursor.defer`).

**הערה ל-Windows:** ב-Windows `AppCursors.grabbing` זהה ל-`grab`, כי ל-Fluent אין גליף של אגרוף (ראו ההערה ב-`app_cursors.dart`, וגם flutter#99323). בלינוקס ובמק המערכת מציגה יד סגורה כבר עכשיו. ב-Windows יש צורך ביד סגורה מצוירת ב-`AppCursors._grabbing`, וזו החלטת עיצוב. כשהיא תתווסף, מצב היד והדפדוף בתצוגת ספר יקבלו אותה בלי שינוי נוסף כאן.

Refs #7146

## בדיקות
- בדיקה חדשה `test/pdf_book/pdf_hand_mode_grabbing_cursor_test.dart`: PDF אמיתי (pdfium) ב-`PdfBookScreen` עם מצב יד פעיל. היא בודקת את הסמן הפעיל של העכבר ב-MouseTracker: בריחוף grab, אחרי לחיצה grabbing, בגרירה grabbing, ואחרי שחרור שוב grab. על upstream/dev היא נכשלת (`Expected: grabbing, Actual: grab`), ועל הענף היא עוברת.
- 136 קובצי בדיקה קשורים (כל test/pdf_book, וכל מה שמייבא את pdf_book_screen.dart או app_cursors), `flutter test -j 1`:
  - הענף: 1374 עברו, 0 נכשלו
  - הבסיס (upstream/dev + הבדיקה החדשה): 1373 עברו, 1 נכשלה (הבדיקה החדשה)
  (ה-[E] היחיד שהופיע בריצה הוא טעינת `test/pdf_book/support/pdf_reader_position_fixture.dart`. זה קובץ עזר בלי main שנכלל ברשימה בטעות, והוא נכשל בטעינה גם בבסיס.)
- בדיקת QA בלתי תלויה (137 קבצים: כל test/pdf_book ומה שמייבא את pdf_book_screen.dart או app_cursors.dart), `flutter test -j 1`: בענף 1377 עברו ו-0 נכשלו. בבסיס, בלי הבדיקה החדשה, 1376 עברו ו-0 נכשלו. הבדיקה החדשה לבדה נכשלת בבסיס (`Expected: grabbing, Actual: grab`).
- `dart analyze` ו-`dart format` על הקבצים שנגעו: נקי. `ui_lint`: 0 הפרות חדשות.
<!-- SUITE -->
