## מה היה שבור

חיפוש חכם בספר אישי שאין לו וקטורים החזיר מספר קבוע של תוצאות, כולן כותרות, בלי "עוד תוצאות", בכל שאילתה (Otzaria/otzaria#7318: 15 תוצאות אצל המדווח). האפליקציה לא הציגה את ההודעה הקיימת שהספר לא נתמך בחיפוש חכם, כי המנוע החזיר את הספר ברשימת הספרים המכוסים.

## הסיבה

- שורה קצרה (פחות מ-`min_meaningful_chars`) שואלת הקשר רק מהשכנות שלה באותו section (`build_context_text`, ‏`short_lines_borrow_context_from_the_same_section_only` ב-otzaria-semantic-search, ‏30d5fdc). כותרת שאחריה באה מיד תת-כותרת, או שורה ריקה, כמו "פרשת במדבר" או "סימן פז", מקבלת מפתח מהטקסט שלה בלבד (שורה ריקה מוסיפה רק רווח, וה-trim מסיר אותו). המפתח הזה זהה בכל ספר שיש בו כותרת כזו.
- ספר נחשב מכוסה אם יש בו שורה אחת שיש לטקסט שלה וקטור בסט (`LiveResolver::coverage`, ‏4c7ab64; ‏`semantic_covered_books`, ‏3545373). כך ספר אישי שיש בו רק כותרות כאלה נחשב מכוסה.
- חיפוש מסונן מחפש בספרים שבהיקף גם טקסטים שהגיעו אליהם מספרים אחרים (`LiveResolver::plan` ו-`arrivals`, ‏8fb96d6), וטקסט שזז נמצא בכל הספרייה (`find_everywhere`, ‏979cf33). בספר אישי בלי וקטורים, הטקסטים היחידים שיש להם וקטור הם הכותרות האלה. לכן התוצאות היו רק הכותרות, והחיפוש "מוצה" אחריהן (`has_more=false`).

## התיקון

- כלל אחד, `semantic_keys::keyed_alone_short`, מוגדר לפי מה שהמתכון מצרף בפועל: השורה קצרה מ-`min_meaningful_chars`, וכל שורות ה-section שלה שהמתכון היה מצרף כהקשר (עד `context_window_lines` לכל צד, עד שבירת section) ריקות אחרי trim. כלומר, המפתח של השורה הוא המפתח של הטקסט שלה לבדו. אותו כלל משמש בכיסוי, בתכנון ובטקסט שזז.
- שורה כזו:
  - לא מכסה ספר (`LiveResolver::coverage`, עם עמודת `chunkKey` ובלעדיה). ספרי הסט מכוסים כרגיל, כי יש בהם שורות אחרות.
  - לא נחשבת טקסט שהגיע לספר שהסט לא ממקם אותה בו (`drop_alone_short` ב-`gather_arrivals`, ומשם `plan`).
  - לא נמצאת כטקסט שזז בספר שאף רשומה של הפגיעה לא ממקמת אותה בו (`find_everywhere`).
- העתק אמיתי של קטעים נשאר מכוסה ונמצא. ספר רשמי ממשיך למצוא את הכותרות שלו, כי הסט ממקם אותן בו.
- לא השתנו המפתחות, החלוקה ל-chunks, האינדקס או פורמט הווקטורים. הקוד רק קורא אותם.
- עלות:
  - בתכנון הבדיקה רצה רק אחרי החיפוש בסט, ורק לערכים שהסט מחזיק. ספר שאין לו כלום משותף עם הסט לא נקרא בכלל.
  - שורה שלידה שורה מאותו section שיש לה מפתח בעמודה נענית מהעמודות, בלי קריאה. את השאר קוראים יחד: `DocumentLoader` אחד וקריאת טקסטים אחת לכל קבוצה, עם עמודת ה-section של ה-resolver. בכיסוי הקבוצות נקראות במקביל, רק לספר שאף שורה אחרת לא מכסה.
  - התשובה לכל שורה נשמרת ב-`BookLines` כל עוד הספר במטמון של ה-resolver. קריאה חוזרת של `semantic_covered_books` לא קוראת שוב.
  - שורה שהטקסט שלה לא קריא עכשיו (`TextStatus::Unavailable`) נחשבת "לא לבד", ולכן ממשיכה לכסות כמו קודם, במקום להכשיל את כל `semantic_covered_books`.
- תיעוד: `README.md`, ‏`API_DOCUMENTATION.md` וה-doc של `semantic_covered_books` מתארים עכשיו את הכלל ואת העלות שלו.

## זמנים

הבדיקה `short_lines_alone_timing` (`#[ignore]`): ספר רשמי עם 3000 סימנים, ושני ספרים אישיים עם 3000 כותרות לבד כל אחד. בספר א הכותרות קיימות בסט, ובספר ב אף אחת מהן לא קיימת בו. כל שורה בטבלה נמדדה בסשן חדש. dev build, ‏semantic-mock, ‏Linux עם 4 ליבות, חציון של 3 הרצות.

| מה נמדד | refactor ‏14ebd78 | סבב ראשון | ענף |
|---|---|---|---|
| חיפוש חכם לא מסונן, ראשון | 212ms | 1,201ms | 243ms |
| חיפוש מסונן לספר ב, ראשון | 86ms | 655ms | 97ms |
| חיפוש מסונן לספר א, ראשון | 159ms | 691ms | 154ms |
| `semantic_covered_books`, ראשון בסשן | 16ms | — | 39ms |
| `semantic_covered_books`, חוזר | 13ms | 536–717ms | 20ms |
| חיפוש שני (במטמון) | 0.8–1ms | 0.9ms | 0.8–1ms |

- החיפושים זהים ל-refactor, בטווח הרעש.
- בקריאה הראשונה, `semantic_covered_books` משלם קריאה אחת של הטקסט של 3000 הכותרות של ספר א. אין דרך לדעת מהעמודות אם שורה קצרה, ולכן צריך לקרוא את הטקסט. בקריאות החוזרות התשובה כבר במטמון.
- הסבב הראשון נמדד פעם אחת, בגרסה הקודמת של בדיקת הזמנים, שלא מדדה כיסוי בסשן חדש.

## בדיקות

- `tests/semantic_artifact.rs` (כולן עם semantic-mock):
  - `a_short_line_alone_in_its_section_covers_no_book_and_is_found_only_where_recorded` (סבב ראשון), עם עמודה ובלעדיה. ספר אישי שיש לו עם הסט רק כותרות כאלה לא מכוסה, וחיפוש מסונן אליו לא מחזיר כותרות. העתק אמיתי מכוסה ונמצא. הספר הרשמי מוצא את "פרשת נשא" שלו. נכשלת על refactor.
  - `a_short_line_with_only_blank_lines_of_its_section_beside_it_covers_no_book` (חדש), עם עמודה ובלעדיה: שורה ריקה, או שורה של רווחים, אחרי כל כותרת. נכשלת עם הסבב הראשון (הספר האישי מכוסה), ועוברת בענף.
  - `a_short_line_alone_in_its_section_is_not_found_as_moved_text` (חדש): הסט ממקם את "פרשת נשא" בחומש, והחומש מוחלף בגרסה בלי הכותרת. חיפוש לא מסונן לא מחזיר את הכותרת מהספר האישי. בדיקת מוטציה: כשמבטלים את `elsewhere_alone` הבדיקה נכשלת. כשמבטלים את `drop_alone_short`, נכשלות שלוש הבדיקות.
  - `short_lines_alone_timing` (`#[ignore]`): המדידה שלמעלה.
- `semantic_keys::tests`:
  - `a_line_keyed_alone_short_is_keyed_from_its_own_text_alone` (סבב ראשון): מפתחות דוגמה נעוצים כ-hex, וזהים ב-refactor.
  - `a_short_line_with_only_blank_lines_of_its_section_beside_it_is_keyed_alone` (חדש): כותרת שאחריה שורות ריקות היא "לבד", והמפתח שלה שווה למפתח של הטקסט שלה לבדו בכל `keyed_chunkings`. שורה ריקה ליד כותרת, ותת-כותרת שיש אחריה טקסט, לא נחשבות "לבד".
- כמו ב-rust-quality.yml (Linux, ‏rustc 1.97.0, ‏`--no-fail-fast`):
  - `cargo fmt --all -- --check`: נקי.
  - `cargo clippy --locked --all-targets`: עובר. 2 אזהרות dead code (`plain`, ‏`ensure_semantic_projection`), זהות ב-refactor. עם `--features semantic-mock`: עובר, בלי אזהרות.
  - `cargo check --locked --lib --features semantic-integration`: עובר.
  - `cargo test --locked --all-targets --features semantic-mock`: בענף 1647 עברו, 0 נכשלו, 49 ignored. ב-refactor ‏1642, ‏0, ‏48. ההפרש: 5 בדיקות חדשות, ובדיקת הזמנים ב-ignored.
  - `cargo test --locked --all-targets`: בענף 1274 עברו, 0 נכשלו, 42 ignored. ב-refactor ‏1272, ‏0, ‏42. ההפרש: 2 בדיקות היחידה.
  - שתי הבדיקות שידועות כ-flaky (`a_cancel_mid_scan…`, ‏`whole_book_range_scopes_one_book…`) עברו בהרצות האלה, גם בענף וגם ב-refactor.
- לא הרצתי: clippy עם semantic-onnx (בסבב הראשון עבר, ולא נוספה תלות), release build, וקורפוס אמיתי.

Refs Otzaria/otzaria#7318
