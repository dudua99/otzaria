## מה השתנה

שלושה קובצי בדיקה בתיקייה `test/find_ref/`: הוסרו 4 בדיקות שבדיקה אחרת כבר בודקת את אותו מסלול עם אותו קלט ובאותה רמה או חזקה יותר, וחוזקה בדיקה אחת שהקלט שלה לא בדק את מה שהשם שלה מבטיח. אין שינוי בקוד האפליקציה.

נבדקו 6 קבצים (85 בדיקות): `test/find_ref/find_ref_book_by_id_test.dart`, `test/find_ref/find_ref_library_not_ready_test.dart`, `test/find_ref/find_ref_line_level_test.dart`, `test/search_feedback/search_feedback_identity_test.dart`, `test/search_feedback/search_feedback_privacy_test.dart`, `test/semantic_search/semantic_dwell_tracker_test.dart`. כל גוף בדיקה נקרא והושווה לבדיקות האחרות של אותו קוד.
- נשארו בלי שינוי: 80
- הוסרו כי הן כפולות: 4
- חוזקה: 1

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 68aa25e9a | `find_ref_book_by_id_test.dart:97` 'מדלג על ספר אישי בעל אותו id ומחזיר את הרשמי' (קבוצת LibraryBookIndex) | `LibraryBookIndex.resolveCommentatorBook`. נקרא מ-`find_ref_dialog.dart:479`, הקריאה היחידה ב-lib | אותו קלט (ספר אישי לפני הספר הרשמי, עם אותו id) נבדק ב-'מסכים עם הסריקה על כל מזהי העץ' עבור id=3. שם האינדקס מושווה לסריקה, והסריקה עצמה מוצמדת לספר הרשמי בבדיקה המקבילה של `findOfficialTextBookById` | `find_ref_book_by_id_test.dart:219` + `:53` | הוסרה — כפילות. מוטציה: ב-`_collect` הוסר התנאי `book.source.isOfficial`, ובדיקה `:219` נכשלה |
| 2 | 68aa25e9a | `find_ref_book_by_id_test.dart:117` 'מדלג על PdfBook בעל אותו id ומחזיר את ספר הטקסט' (קבוצת LibraryBookIndex) | כמו בשורה 1 | אותו קלט (PdfBook לפני ספר הטקסט, עם אותו id) נבדק ב-'מסכים עם הסריקה על כל מזהי העץ' עבור id=2, מול הסריקה שמוצמדת בבדיקה `:71` | `find_ref_book_by_id_test.dart:219` + `:71` | הוסרה — כפילות. מוטציה: החיפוש לפי id ב-`resolveCommentatorBook` לוקח כל ספר רשמי (גם PDF), ובדיקה `:219` נכשלה |
| 3 | 8322ef346 | `find_ref_library_not_ready_test.dart:76` 'מטמון הספרים לא נטען → isLoaded נשאר false' | `ReferenceBooksCache.warmUp`. נקרא מ-6 מקומות ב-lib, למשל `main.dart:1454` ו-`find_ref_repository.dart:1764` | כל גוף הבדיקה הוא החצי הראשון של הבדיקה הסמוכה: אותו `warmUp` בלי ספרים ואותו `expect(isLoaded, isFalse)` | `find_ref_library_not_ready_test.dart:97` 'ה-DB עולה מאוחר יותר → ה-warmUp הבא מצליח' | הוסרה — כפילות. מוטציה: הוסר ה-`return` אחרי "BooksCache not loaded", ובדיקה `:97` נכשלה |
| 4 | 8322ef346 | `find_ref_library_not_ready_test.dart:207` 'חריגה אחרת עדיין מגיעה כ-FindRefError' | `FindRefBloc`, ה-`catch` הכללי של החיפוש. הבלוק נוצר ב-`window_scope_providers.dart:201` | אותה חריגה כללית מהמאגר, ואותו רצף מצבים Loading ואחריו Error. הבדיקה המקבילה בודקת גם ש-`kind == failed` | `find_ref_bloc_test.dart:407` 'שגיאה במאגר מחזירה FindRefError אחרי Loading' | הוסרה — כפילות. מוטציה: ה-`catch` הכללי פולט `FindRefNotReady`, ובדיקה `find_ref_bloc_test.dart:407` נכשלה |
| 5 | 95b503a87 | `find_ref_line_level_test.dart:208` 'שאילתה מאוגדת אחת לכל מפתח — לא פנייה לכל ספר' | `FindRefRepository._resolveExactLines`, דרך `findRefs`, המסלול שבו המשתמש מקליד הפניה | "ישעיהו לב יא" מתאים לספר מועמד אחד בלבד. לכן גם פנייה נפרדת לכל ספר הייתה נותנת שאילתה אחת, והבדיקה עוברת | אין | חוזקה: הקלט הוחלף ל-"טור שט ג", שיש לו שני ספרים מועמדים (טור, טורי זהב). הבדיקה מוודאת שהשאילתה היחידה כוללת את שניהם. מוטציה: `resolve([id], key)` לכל ספר בנפרד. הבדיקה הישנה עוברת, והחדשה נכשלת |

בכל הסרה, הבדיקות שנשארו נכשלו תחת המוטציה. כלומר ההתנהגות עדיין שמורה.

## בדיקות

- `test/find_ref/` (כל התיקייה), `flutter test -j 2 --coverage`:
  - בסיס (dev): 1244 עברו, 0 נכשלו, 6 דולגו
  - ענף: 1240 עברו, 0 נכשלו, 6 דולגו
  - ההפרש הוא בדיוק 4 הבדיקות שהוסרו.
- כיסוי (`coverage/lcov.info` של אותה הרצה): אין אף שורה ב-lib שמכוסה בבסיס ולא מכוסה בענף. גם ב-`library_book_index.dart`, `reference_books_cache.dart`, `find_ref_bloc.dart` ו-`find_ref_repository.dart` מספר השורות המכוסות זהה בשני הצדדים.
- כל קובץ נבדק אחרי הקומיט שלו, וכל הבדיקות בו עברו (12, 8 ו-22).
- `dart analyze` על שלושת הקבצים: אין בעיות. `dart format --set-exit-if-changed`: אין שינוי.
- השינוי נוגע רק בקבצים תחת `test/`. ה-merge מול dev נקי.

<!-- SUITE -->
