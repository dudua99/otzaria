## מה היה שבור

Ctrl+W (סגירת כרטיסייה) לא עבד בכרטיסיית PDF של ספר אישי שהקובץ שלו נמחק ("הספר איננו קיים").

לפי הדוח, המיקוד היה רגע לפני כן ב-WebView של תוסף (פתקים ותזכורות). כרטיסיית התוסף הוסתרה, ונפתחה כרטיסיית ה-PDF עם הקובץ החסר. מאותו רגע ועד הדיווח (32 שניות) לא היה מיקוד בשום מקום בתוכן.

## הסיבה

כשהצומת הממוקד בכרטיסיית התוסף יוצא מהעץ, Flutter מעביר את המיקוד ל-scope שמעליו (בבדיקה: ה-scope של ה-route; בדוח: "none", כלומר root). ה-scope הזה נמצא מעל מאזין הקיצורים, ולכן Ctrl+W לא מגיע אליו.

במעבר לכרטיסייה, `reading_screen` מבקש מיקוד לתוכן הכרטיסייה דרך `FocusRepository.requestTabContentFocus`. ב-886c13501 (#7109) מסך ה-PDF רשם מבקש שממקד את `_pdfViewFocusNode`. אבל ה-`Focus` שמחזיק את הצומת הזה נבנה רק כשיש צפיין, כלומר כש-`_resolvedPdfPath != null` (מאז 9ad627a27).

כשהקובץ חסר, הבלוק עובר מ-Initial ישר ל-`PdfBookError` ולא דרך Loading, ולכן `_resolvedPdfPath` נשאר null. הצומת לא מחובר, הבקשה לא עושה כלום, והמיקוד נשאר מחוץ לכרטיסייה.

## התיקון

ב-`pdf_book_screen.dart`, כשאין צפיין, נבנה `Focus` עם אותו `_pdfViewFocusNode` סביב `SizedBox.shrink()` במקום `SizedBox.shrink()` לבד. כך מבקש המיקוד של הכרטיסייה תמיד ממקד צומת מחובר בתוך הכרטיסייה, ו-Ctrl+W עולה ממנו אל הקיצורים כרגיל.

כשהצפיין נבנה, זה אותו `Focus` באותו מקום בעץ, ולכן המיקוד לא אובד במעבר.

אין הגדרה חדשה ואין שינוי חזותי.

## מה לא נכלל

גם במצב `TextBookError` של ספר טקסט אין בכרטיסייה יעד מיקוד: המבקש נרשם רק ב-CombinedView, וזה לא נבנה במצב שגיאה (`text_book_screen.dart`, הענף `if (state is TextBookError)`). הדוח הזה הוא על PDF, ולכן זה לא תוקן כאן.

Closes #7029

## בדיקות

- בדיקה חדשה: `test/pdf_book/pdf_missing_file_focus_test.dart`. PDF אישי שהקובץ שלו חסר (המסלול האמיתי של `PdfBookBloc`, עד `PdfBookError`). צומת של "תוסף" ממוקד ואז יוצא מהעץ, והמיקוד עובר ל-scope של ה-route. אחר כך `requestTabContentFocus(tab)`, ואז Ctrl+W.
  - על dev היא נכשלת: המיקוד נשאר ב-`FocusScopeNode` של ה-route ולא בתוך הכרטיסייה.
  - בענף המיקוד בתוך הכרטיסייה, ו-Ctrl+W מגיע למאזין שמעליה.
- `test/pdf_book/pdf_tab_switch_focus_test.dart` (#7109) עובר.
- `flutter test -j 1` (Flutter 3.50.1) על test/pdf_book, test/shortcuts, test/tabs וכל קובץ בדיקה שמייבא את pdf_book_screen.dart, keyboard_shortcuts.dart, focus_repository.dart או reading_screen.dart (61 נתיבים):
  - ענף: 4176 עברו, 3 דולגו, 0 נכשלו.
  - upstream/dev 161265224 עם הבדיקה החדשה: 4175 עברו, 3 דולגו, 1 נכשלה (הבדיקה החדשה בלבד).
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- `git merge-tree` מול upstream/dev נקי. גם מול upstream/dev העדכני (832400ee1). אין קונפליקט חדש מול 101 ה-PR הפתוחים.

<!-- SUITE -->
