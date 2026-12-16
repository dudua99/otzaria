## מה היה שבור
בדיווח #7514 נכתב שפס הגלילה בספרי PDF "נראה מיושן". המדווח הוסיף במייל: "הנוכחות הרחבה והמורגשת שלו לעומת הנוכחות שלו בספרי טקסט".
ב-dev האגודל האנכי של PDF ממלא את כל רוחב המסילה (16 פיקסלים). הוא בצבע primary באטימות 0.82, ומספר העמוד כתוב עליו. בספרי טקסט האגודל דק, 8 פיקסלים, בתוך רצועה של 12, ובצבע `AppSurfaces.scrollbarThumb` הנייטרלי.
מדידה מהאפליקציה האמיתית (בניית Linux, upstream/dev, חלון 1280x800):
- PDF: מסילה 16, אגודל ברוחב 16, צבע primary@0.82, הטקסט "12" על האגודל.
- ספר טקסט: רצועה 12, אגודל ברוחב 8, צבע onSurfaceVariant@0.65.

## שורש הבעיה
- e4450b101 ("תצוגת ספר בPDF") יצר את האגודל ברוחב מלא, בצבע primary ועם מספר עמוד.
- 29b1b7f9c (#4485) נתן לפס תעלה משלו ברוחב 16.
- a6b7d68c7 העביר את פס הגלילה של ספרי הטקסט לטוקנים של מערכת העיצוב: `AppTokens.scrollbarGutter/Thickness/Margin` ו-`AppSurfaces.scrollbarThumb`. ה-PDF לא הועבר.

## התיקון
- `pdf_book_screen.dart`: התעלה של הפס האנכי היא עכשיו `AppTokens.scrollbarGutter` (12) ולא 16.
- `pdf_scrollbar.dart` (הפס האנכי של הקורא):
  - האגודל בעובי `AppTokens.scrollbarThickness`, במרחק `AppTokens.scrollbarMargin` מהקצה.
  - הצבע הוא `AppSurfaces.scrollbarThumb`, במנוחה ובגרירה, כמו בספרי טקסט.
- מספר העמוד כבר לא כתוב על האגודל. בזמן גרירה הוא מופיע בתווית היעד שליד הסמן: "עמוד N", או "<כתובת מתוכן העניינים> · עמוד N" כשיש תוכן עניינים. ריחוף בלי גרירה מציג רק את הכתובת, כמו קודם.
- לחיצה, גרירה, ריחוף ושמירת המיקום לחזרה לא השתנו. לא נוספה הגדרה.
- `tool/ui_lint/baseline.json`: הוסרה החריגה UIL-016 של האגודל הישן (צבע primary עם אטימות ידנית), שכבר לא קיימת.

חלק חלונית הניווט בדיווח ("צפה מעל הספר ולא דוחפת אותו") כבר תוקן ב-dev: baba2cbe6, PR #5737. ריחוף על הכפתור מציץ, ולחיצה דוחקת, גם ב-PDF.

Closes #7514

## להחלטת המתחזקים
- **מה מומש (ברירת מחדל):** הפס האנכי ב-PDF נראה בדיוק כמו בספרי טקסט. מספר העמוד מוצג רק בזמן גרירה, בתווית שליד הסמן.
- **חלופה א:** להשאיר את מספר העמוד גלוי גם במנוחה, למשל כתווית קטנה ליד האגודל.
- **חלופה ב:** ליישר גם את הפס האופקי ל-8 פיקסלים בצבע הטוקן. היום הוא 10 פיקסלים בצבע outline@0.75, ובתיקון הזה לא נגעתי בו.
- תצוגה מקדימה של PDF בספרייה (המסלול של `PdfViewerScrollThumb`) לא השתנתה.

## בדיקות
- `test/pdf_book/pdf_scrollbar_text_look_test.dart` (חדש), בבהיר ובכהה. הבדיקה בודקת:
  - האגודל ברוחב 8, במרחק 2 מהקצה, בצבע `scrollbarThumb` במנוחה ובלי מספר עמוד.
  - בגרירה הצבע מתחלף לצבע הגרירה ומופיעה התווית "עמוד N".
  - אחרי השחרור התווית נעלמת.
  - על upstream/dev שתי הבדיקות נכשלות.
- `test/pdf_book/pdf_vertical_scrollbar_gutter_test.dart`: רוחב המסילה במסך ה-PDF האמיתי הוא `AppTokens.scrollbarGutter`. על dev היה 16, והבדיקה נכשלת.
- `test/pdf_book/pdf_scrollbar_test.dart`:
  - הבדיקה הישנה "מספר עמוד ב-FittedBox על האגודל" הוחלפה בבדיקה "במנוחה אין מספר עמוד".
  - בבדיקה של #7115 נקודת הלחיצה הוזזה אל נתיב האגודל הדק. ההתנהגות הנבדקת לא השתנתה.
- הרצה רחבה עם `flutter test -j 1`: 193 קבצים, כל `test/pdf_book/*` וכל קובץ ב-test שמייבא את `pdf_scrollbar.dart`, `pdf_book_screen.dart`, `app_tokens.dart` או `app_surfaces.dart` (כולל `test/design_system/ui_lint_test.dart`):
  - ענף: 2668 עברו, 0 נכשלו, 0 דולגו.
  - בסיס (upstream/dev 6693398b7): 2666 עברו, 0 נכשלו, 0 דולגו.
  - בשניהם אותה שגיאת טעינה אחת: `test/pdf_book/support/pdf_reader_position_fixture.dart`, שהוא קובץ עזר ולא קובץ בדיקה.
- כלים:
  - `dart analyze` על הקבצים שהשתנו: נקי.
  - `dart format --set-exit-if-changed` על הקבצים שהשתנו: נקי.
  - `dart tool/ui_lint_cli.dart`: 86 ממצאים בענף וגם ב-dev, ואין חריגות חדשות. ה-baseline ירד מ-562 ל-561 מופעים.

<!-- SUITE -->

## צילומים מהאפליקציה
<!-- REAL SHOTS NEEDED: Linux build on Xvfb, library v41, window 1280x800, a 40-page PDF opened at page 12 and the book בראשית. BEFORE (upstream/dev) and AFTER (this branch): (1) the PDF at rest, light; (2) the text book at rest, light; (3) the PDF at rest, dark; (4) the text book at rest, dark; (5) AFTER only: the PDF while dragging the thumb, light — the "עמוד N" label next to the cursor. -->
