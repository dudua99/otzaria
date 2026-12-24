## IndexWriterOptions::thread_start — פונקציה שרצה ראשונה בכל חוט של הכותב

**למה:** אוצריא מאנדקסת ברקע בזמן שהמשתמש קורא. במחשב חלש החוטים של הכותב (`thrd-tantivy-index*`, `merge_thread_*`, `segment_updater`) רצים בעדיפות רגילה ולוקחים את הליבה מחוט הממשק.
המנוע (otzaria_search_engine) רוצה להוריד את העדיפות שלהם, אבל tantivy יוצר אותם בעצמו, וב-Windows חוט חדש לא יורש עדיפות מהחוט שיצר אותו.

**מה השתנה:** שדה אופציונלי חדש ב-`IndexWriterOptions`: `thread_start: Option<fn()>`. הוא רץ בתחילת כל חוט אינדוקס (גם אלה שנוצרים מחדש אחרי כל commit), בחוט `segment_updater` ובחוטי המיזוג.
בלי השדה (ברירת המחדל) שום דבר לא משתנה. `fn()` ולא closure, כדי ש-`IndexWriterOptions` יישאר `Clone` וזול.
לא מכוסה: `docstore-compressor-thread`, שנוצר מתוך חוט האינדוקס (ב-Linux/Android/macOS יורש את העדיפות; ב-Windows לא — 0.2% מהמעבד במדידה של אוצריא).

## בדיקות
`test_thread_start_runs_in_every_writer_thread` — כותב עם 2 חוטי אינדוקס ו-2 חוטי מיזוג, שני commits: הפונקציה רצה בדיוק ב-`merge_thread_0`, `merge_thread_1`, `segment_updater`, `thrd-tantivy-index0..5`.
`cargo test --lib --workspace`: 2,031 עברו, 0 נכשלו, 8 מדולגים. `cargo clippy --all-features --workspace` נקי, `cargo +nightly fmt --all -- --check` נקי.

<!-- SUITE -->
