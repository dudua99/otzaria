## test/text_book/

### מה השתנה
נבדקו 21 קובצי בדיקה שנוספו ל-`test/text_book/` מאז הסבב הקודם (כ-170 בדיקות). בדיקה אחת חוזקה, בקובץ `test/text_book/view/text_book_search_reader_content_test.dart`; כל השאר נשארו כמו שהן (בדיקות אמיתיות, בלי כפילויות). אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ea8f76c84 | `test/text_book/view/text_book_search_reader_content_test.dart:196` "שורה שלא נטענה: החיפוש קורא את הספר מהמסד כמו קודם" | `TextBookBloc.loadSearchContent` (`lib/text_book/bloc/text_book_bloc.dart:261`), הקורא היחיד: חיפוש בספר, `text_book_screen.dart:3101` | הבדיקה סימנה שורה כלא טעונה רק במצב שנשלח לקורא (`loadedLineFlags: [true, false]`), בלי שהקורא קיבל תוכן כלשהו. לכן הספר כלל לא היה במעקב, והקריאה מהמסד נבעה מבדיקת שם הספר — לא מהשורה החסרה שבשם הבדיקה | `test/text_book/bloc/search_content_from_reader_test.dart:123` (שחרור התוכן בהסתרת טאב) — היחידה שתופסת את התנאי, ברמת ה-bloc ולא דרך מסך החיפוש | חוזקה: הקורא מקבל את שורה 2 בלבד מתוך ספר של 2 שורות (שם וסך השורות במעקב), והבדיקה מוודאת שהשורה הראשונה מסומנת לא טעונה לפני שהיא סופרת קריאות. מוטציה: הסרת התנאי `!_loadedContentFlags.contains(false)` מ-`loadSearchContent` — הבדיקה הישנה עוברת, החדשה נכשלת (Expected 1, Actual 0) |

### בדיקות
- `test/text_book/view/` (108 קבצים): בסיס `upstream/dev` 8e3de824c — 1522 עברו / 0 נכשלו / 0 דולגו; הענף — 1522 / 0 / 0.
- כיסוי (`--coverage` על הקובץ ששונה, בסיס מול ענף): 0 שורות lib שכוסו בבסיס ולא בענף; 73 שורות נוספו (נתיב `ApplyBookContentRanges` ב-`TextBookBloc`).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק תחת `test/`.

<!-- SUITE -->
