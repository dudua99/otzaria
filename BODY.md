## מה השתנה
בקובץ `test/pdf_book/pdf_search_submit_test.dart` שתי בדיקות כמעט זהות אוחדו ללולאה אחת על שני מצבי החיפוש. אף קלט או הצהרה לא אבדו; מספר הבדיקות שרצות לא השתנה.

| # | קומיט | בדיקה | הקוד הנבדק | הבעיה | פעולה |
|---|---|---|---|---|---|
| 1 | b45a95067 | "no matches ahead wraps to the first match" (שורה ~450) ו-"advanced: no matches ahead wraps to the first match" (~472) | חיפוש בתוך PDF — מעבר לתוצאה הראשונה כשאין תוצאות קדימה | אותו שאילתה (`שלום שלום`), אותו `startPage: 2` ואותה הצהרה; רק `SearchMode` שונה | אוחדו ללולאה `for (final mode in [exact, advanced])` כמו הקבוצה שמעליהן |

## בדיקות
- הקובץ: 27 עברו, 0 נכשלו — לפני ואחרי (איחוד, לא הסרה).
- `dart analyze` ו-`dart format`: נקי.

- בדיקה עצמאית (QA): לפני האיחוד ואחריו בשתי הבדיקות אותו קלט (`שלום שלום`, `startPage: 2`) ואותה הצהרה (`[_page1Dy]`). הלולאה מריצה את שני המצבים, וזה מופיע בפלט: "no matches ahead wraps to the first match (SearchMode.exact)" ו-"(SearchMode.advanced)". בקובץ 27 עברו גם ב-dev וגם בענף. השמות הישנים לא מופיעים בשום מקום אחר במאגר.

<!-- SUITE -->
