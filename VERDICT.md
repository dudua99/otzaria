READY
חיפוש חכם: שורה קצרה שהמפתח שלה מהטקסט שלה בלבד לא מכסה ספר ולא נמצאת כהעתק בספר שהסט לא ממקם אותה בו (Otzaria/otzaria#7318)
base: Otzaria/otzaria_search_engine refactor @ 14ebd78c2 (14ebd78). ענף ל-PR: fix/semantic-coverage-context-free-heading-7318. patches/ = 2 קומיטים (בדיקה, תיקון), dudua99, חלים נקי על refactor (אותו tree).
- כלל יחיד: semantic_keys::keyed_alone_short (קצרה מ-min_meaningful_chars, ואין שורה מה-section שלה בחלון ההקשר). keyed_alone_short_at קורא מהאינדקס. משמש בכיסוי (שני המסלולים), ב-arrivals/plan ובפגיעות שזזו (find_everywhere), רק לספר שאין רשומה שממקמת בו.
- המפתחות לא השתנו: אין שינוי בקוד המפתחות, בחלוקה או בפורמט. מפתחות דוגמה נעוצים וזהים ב-refactor.
- סינון זול בעמודות (sectionId של מסמך סמוך, שכולל את הספר). קריאת טקסט רק לשורות שאולי לבד, ורק בספר שלא כוסה אחרת או לערך שהסט לא ממקם. זמני בדיקות הכיסוי שווים (חציון 0.28 שניות מול 0.28).
- הבדיקה החדשה נכשלת על refactor (personal.txt מכוסה) ועוברת בענף. בדיקת יחידה חדשה מוכיחה שמפתח שורה כזו = מפתח הטקסט שלה לבדו בכל keyed_chunkings.
- CI כמו rust-quality.yml: fmt נקי. clippy ‏default/mock/onnx עובר (2 אזהרות dead code קיימות גם ב-refactor). check semantic-integration עובר.
- בדיקות: mock 1644/0 (refactor 1642/0), default 1273/0 (refactor 1272/0).
- בלי bump גרסה ובלי CHANGELOG (CI דורש CHANGELOG רק בתג release). בלי שינוי באפליקציה.
- גבול: בלי עמודת chunkKey, חיפוש מסונן לא מוצא העתקים גם ב-refactor. לא שונה. הכיסוי והסינון עובדים גם בלי העמודה.
- לא נבדק: הספר של המדווח עצמו (אין גישה), ו-benchmark על קורפוס אמיתי.
