## IndexWriterOptions::thread_start — פונקציה שרצה ראשונה בכל חוט של הכותב

**למה:** אוצריא מאנדקסת ברקע בזמן שהמשתמש קורא. במחשב חלש החוטים של הכותב (`thrd-tantivy-index*`) רצים בעדיפות רגילה ולוקחים מהחוט של הממשק כמחצית מהליבה.
המנוע (otzaria_search_engine) רוצה להוריד את העדיפות שלהם, אבל tantivy יוצר אותם בעצמו, ובחלונות חוט חדש אינו יורש עדיפות מהחוט שיצר אותו.

**מה השתנה:** שדה אופציונלי חדש ב-`IndexWriterOptions`: `thread_start: Option<fn()>`. הוא רץ בתחילת כל חוט אינדוקס (גם אלה שנוצרים מחדש אחרי כל commit), בחוט `segment_updater` ובחוטי המיזוג.
בלי השדה (ברירת המחדל) שום דבר לא משתנה. `fn()` ולא closure — כדי ש-`IndexWriterOptions` יישאר `Clone` וזול.

## בדיקות
`test_thread_start_runs_in_every_writer_thread` — כותב עם 2 חוטי אינדוקס ו-2 חוטי מיזוג, שני commits: הפונקציה רצה בדיוק ב-`merge_thread_0`, `merge_thread_1`, `segment_updater`, `thrd-tantivy-index0..5` (2 התחלתיים + 2 אחרי כל commit).

`cargo test --lib indexer::`: 166 עברו, 0 נכשלו, 2 מדולגים.

<!-- SUITE -->
