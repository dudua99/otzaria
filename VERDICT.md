READY
חיפוש חכם: שורה קצרה שהמפתח שלה מהטקסט שלה בלבד לא מכסה ספר ולא נמצאת כהעתק בספר שהסט לא ממקם אותה בו (Otzaria/otzaria#7318)
QA בלתי תלוי ל-7318e. לא נדרשו שינויים: שני הפאצ'ים ב-prbody/7318e-fix/patches חלים נקי (git am) על Otzaria/otzaria_search_engine refactor @ 14ebd78. זה עדיין ראש refactor ב-15.12 22:40Z. BODY.md זהה לזה של ה-fix.
ענף ל-PR: fix/semantic-coverage-context-free-heading-7318. הקומיטים: aedc93d בדיקה, 0a552c7 תיקון. המחבר dudua99 <99@9900.co.il>, בלי ייחוס AI.
כשל על הבסיס: הבדיקה החדשה הועתקה ל-refactor ונכשלה, כי "/books/personal.txt" ברשימת המכוסים (without column). בענף היא עוברת.
סקירה:
- keyed_alone_short שקול לכלל ההשאלה של ה-chunker (build_context_text ב-otzaria-semantic-search e8b1af6). אותו trim וספירת תווים מול min_meaningful_chars. השאלה נעצרת בשכן הראשון מ-section אחר.
- הכלל שמרני: אם יש שורה מאותו section רק במרחק 2, הכלל אומר "לא לבד". לכן הוא לא יפסול שורה שבאמת שואלת הקשר.
- המפתחות לא השתנו. ערכי ה-hex נעוצים בבדיקה.
- המסלולים: הכיסוי (עם העמודה ובלעדיה), arrivals/plan, ופגיעות שזזו. ספר שרשומה ממקמת בו לא נפסל.
cargo (rustc 1.99.0, Linux), ענף מול refactor:
- test --features semantic-mock: ענף 1644 עברו, 0 נכשלו, 48 ignored. בסיס 1642, 0, 48.
- test בברירת מחדל: ענף 1273 עברו, 0 נכשלו, 42 ignored. בסיס 1272, 0, 42.
- fmt --check נקי.
- clippy בברירת מחדל, mock ו-onnx: עובר. 2 אזהרות dead code קיימות בקבצים שהתיקון לא נוגע בהם (search_engine.rs:12979, note_spans.rs:439).
- check --lib --features semantic-integration: עובר.
התנגשויות: אין PR פתוח במנוע (חיפוש 15.12), ואין PR פתוח שמכסה את #7318 באף ריפו. ה-issue פתוח.
החלטות פתוחות: אין. לא נבדק benchmark על קורפוס אמיתי, ולא הספר של המדווח.
ויזואלי: אין שינוי באפליקציה. אחרי bump של המנוע כדאי לבדוק מקומית שספר אישי בלי וקטורים מציג את ההודעה unsupportedScope.
