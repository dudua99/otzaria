## ביצועים: מעבר כרטיסייה אינו בונה מחדש את כרטיסיית מפרשי ה-PDF

**מה היה:** לפני שכרטיסיית מפרשי ה-PDF ממקדת את שדה החיפוש בחלונית הניווט, היא בודקת שהכרטיסייה נראית. הבדיקה השתמשה ב-`TickerMode.valuesOf(context)`, ששואל את הערך ובאותה פעולה רושם את המסך כתלוי בו (`pdf_commentators_tab_screen.dart`, `_focusNavigationSearch`). הבדיקה רצה רק אחרי שחלונית הניווט נפתחה, ולכן רק אז נוצרה ההרשמה.

‏`ReadingScreen` מכבה את `TickerMode` של כרטיסייה שעוברת לרקע ומדליק אותו כשהיא חוזרת. לכן כל מעבר אל כרטיסיית מפרשי ה-PDF או ממנה בנה אותה מחדש כולה. לכרטיסייה הזו אין סיבה אחרת להיבנות במעבר.

אותו דפוס יש במסך ה-PDF (`pdf_book_screen.dart`, `_focusActiveLeftPaneSearchField`). שם הוא הריץ שוב את `didChangeDependencies` בכל מעבר: קריאת `WorkspaceScope` ובדיקת הסימניות של הספר. המסך עצמו נבנה במעבר גם בלי זה: ה-`BlocListener` של `_isShown` קורא ל-`setState`, כי הבנייה קוראת את `_isPdfVisible`. לכן שם החיסכון הוא רק הריצה הנוספת של `didChangeDependencies`.

**התיקון:** `TickerMode.getValuesNotifier(context).value.enabled` בשני המקומות. זה אותו ערך באותו רגע, בלי הרשמה, כמו שכבר נעשה ב-`combined_book_screen.dart` וב-`text_book_screen.dart`. שתי שורות, בלי מצב חדש. המיקוד עצמו לא השתנה: הוא עדיין נבדק באותם רגעים ובאותם תנאים.

**מספרים** (בדיקות ווידג'טים, שני מעברים הלוך-חזור, ספירה ב-`debugOnRebuildDirtyWidget`):

| | לפני | אחרי |
|---|---|---|
| כרטיסיית מפרשי PDF, חלונית ניווט פתוחה: בניות של המסך | 4 | 0 |
| כרטיסיית מפרשי PDF, חלונית ניווט פתוחה: ווידג'טים שנבנו מחדש | 2,738 | 50 |
| מסך PDF, מעבר אמיתי דרך `TabsBloc`: בניות של המסך | 4 | 4 |
| מסך PDF, `TickerMode` לבדו: בניות של המסך (חלונית פתוחה) | 4 | 0 |

כלומר כ-670 ווידג'טים בכל מעבר אל כרטיסיית מפרשי ה-PDF או ממנה, כשחלונית הניווט שלה פתוחה.

## בדיקות
- `pdf_commentators_tab_screen_test.dart` (+1): כרטיסיית מפרשי ה-PDF עם חלונית ניווט פתוחה. נכשלת על הבסיס (4 בניות) ועוברת בענף.
- `test/pdf_book/pdf_tab_switch_rebuild_test.dart` (חדש, 2): מסך ה-PDF אינו נרשם ל-`TickerMode`, עם חלונית ניווט פתוחה וסגורה. עם חלונית פתוחה הבדיקה נכשלת על הבסיס (4 בניות) ועוברת בענף.
- `flutter test -j 3 test/pdf_book test/tabs test/attached_libraries/attached_external_links_test.dart`: בענף 2,445 עברו ו-0 נכשלו. בבסיס 0b92e019ed ‏(#8678) 2,442 עברו ו-0 נכשלו. ההפרש הוא 3 הבדיקות החדשות.
- `dart analyze lib/pdf_book test/pdf_book`: נקי. `dart format --set-exit-if-changed` על הקבצים שנגעו בהם: נקי.
<!-- SUITE -->
