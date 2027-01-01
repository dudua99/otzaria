## ביצועים: מעבר כרטיסייה אינו בונה מחדש את מסך ה-PDF כשחלונית הניווט פתוחה

**מה היה:** לפני שמסך ה-PDF ממקד את שדה החיפוש בחלונית הניווט, הוא בודק שהכרטיסייה נראית. הבדיקה השתמשה ב-`TickerMode.valuesOf(context)`, ששואל את הערך ובאותה פעולה רושם את המסך כתלוי בו. הבדיקה רצה רק כשחלונית הניווט פתוחה (`pdf_book_screen.dart`, `_focusActiveLeftPaneSearchField`), ולכן רק אז נוצרה ההרשמה.

‏`ReadingScreen` מכבה את `TickerMode` של כרטיסייה שעוברת לרקע ומדליק אותו כשהיא חוזרת. לכן כל מעבר אל כרטיסיית PDF עם חלונית ניווט פתוחה, או ממנה:
- בנה מחדש את כל המסך: הסרגל, חלונית הניווט, הצופה וחלונית המפרשים.
- הריץ שוב את `didChangeDependencies` של המסך: קריאת `WorkspaceScope` ועדכון הסימניות של הספר.

כשהחלונית סגורה זה לא קרה. אותו דפוס יש גם בכרטיסיית מפרשי ה-PDF (`pdf_commentators_tab_screen.dart`, `_focusNavigationSearch`), כשחלונית הניווט שלה פתוחה.

**התיקון:** `TickerMode.getValuesNotifier(context).value.enabled`. זה אותו ערך באותו רגע, בלי הרשמה, כמו שכבר נעשה ב-`combined_book_screen.dart` וב-`text_book_screen.dart`. שתי שורות, בלי מצב חדש. המיקוד עצמו לא השתנה: הוא עדיין נבדק באותם רגעים ובאותם תנאים.

**מספרים** (בדיקת ווידג'טים על `PdfBookScreen` אמיתי עם PDF של 30 עמודים, `TickerMode` נכבה ונדלק פעמיים כמו בשני מעברים הלוך-חזור, ספירה ב-`debugOnRebuildDirtyWidget`):

| | לפני | אחרי |
|---|---|---|
| בניות של `PdfBookScreen`, חלונית ניווט פתוחה | 4 | 0 |
| ווידג'טים שנבנו מחדש, חלונית ניווט פתוחה | 3,912 | 44 |
| ווידג'טים שנבנו מחדש, חלונית ניווט סגורה | 36 | 36 |
| בניות של `PdfCommentatorsTabScreen`, חלונית ניווט פתוחה | 4 | 0 |

כלומר כ-980 ווידג'טים בכל מעבר אל כרטיסיית ה-PDF או ממנה. זה אותו סדר גודל כמו כל המסך ב-speed56 (974). במעבר טאב של טקסט, speed58 ספר כ-4,000 ווידג'טים לכל מעבר.

## בדיקות
- `test/pdf_book/pdf_tab_switch_rebuild_test.dart` (חדש, 2): חלונית ניווט פתוחה וסגורה. עם חלונית פתוחה הבדיקה נכשלת על הבסיס (4 בניות) ועוברת בענף.
- `pdf_commentators_tab_screen_test.dart` (+1): כרטיסיית מפרשי ה-PDF עם חלונית ניווט פתוחה. נכשלת על הבסיס (4) ועוברת בענף.
- `flutter test -j 3 test/pdf_book test/tabs test/attached_libraries/attached_external_links_test.dart`: בענף 2,445 עברו ו-0 נכשלו. בבסיס 0b92e019ed ‏(#8678) 2,442 עברו ו-0 נכשלו. ההפרש הוא 3 הבדיקות החדשות.
- `dart analyze lib/pdf_book test/pdf_book`: נקי. `dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `tool/ui_lint_cli.dart`: יצא ב-0.
<!-- SUITE -->
