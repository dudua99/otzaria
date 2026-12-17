## מה היה שבור
בהקשר החלון שנשלח עם דיווח מהתוכנה ועם האבחון, לכל קורא טקסט יש שדה `partiallyLoaded`. השדה היה `true` בכל ספר שנפתח בטעינה חלקית (טווח שורות), גם אחרי שהספר נטען כולו. בגלל זה הדיווח ב-#7630 נראה כאילו הספר היה טעון רק בחלקו, וזה הטעה את הניתוח.

## שורש הבעיה
בקומיט f4937f61b ("דיווח: מצב החיפוש בספר ותצוגת הקורא בהקשר החלון", #3574) השדה חושב כ-`state.loadedLineFlags != null`.
אבל אחרי טעינה מלאה (`ApplyFullBookContent` וה-warming ב-`TextBookBloc`) הרשימה `loadedLineFlags` לא חוזרת ל-null. היא נשארת, וכל הערכים בה `true`. לכן הבדיקה `!= null` נותנת `true` גם לספר טעון במלואו.

## התיקון
`lib/core/diagnostics/app_context_snapshot.dart`: השדה הוא עכשיו `state.loadedLineFlags?.contains(false) ?? false`. כלומר `true` רק אם יש שורה שעדיין לא נטענה. שורה אחת השתנתה, ושום דבר אחר בדיווח לא השתנה.
בדקתי שני מקומות נוספים שבודקים אם `loadedLineFlags` הוא null (`text_book_state.dart` copyWith, `reading_extent_estimates.dart`). שם הבדיקה היא לפי שורה, ולכן אין בעיה ולא שיניתי אותם.

Refs #7630. זה לא פותר את בעיית הגלילה עצמה, רק את השדה המטעה באבחון.

## בדיקות
- בדיקה חדשה ב-`test/app_report/app_report_collector_test.dart`: `partiallyLoaded: רק כשיש שורה שלא נטענה (#7630)`. היא בודקת שלושה מצבים: null נותן false, רשימה שכולה true נותנת false, ורשימה עם false נותנת true. על upstream/dev 48208cfd8 היא נכשלת (Expected: false, Actual: true), ובענף היא עוברת.
- `flutter test -j 1 test/app_report test/core/diagnostics test/text_book/view/page_shape/page_shape_sync_diagnostics_test.dart` (Flutter 3.50.1):
  - ענף: 620 עברו, 0 נכשלו, 3 דולגו.
  - בסיס (עם הבדיקה החדשה): 619 עברו, 1 נכשלה (הבדיקה החדשה), 3 דולגו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי.
- `dart tool/ui_lint_cli.dart --check`: אין הפרות חדשות.

<!-- SUITE -->
