READY
QA בלתי תלוי (T1) של test/audit-ta13e @ 901c09591 (תוצאת היצרן prbody/ta13e-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות indexing ו-semantic_search: חיזוק שלוש בדיקות חלשות
חיזוקים (3 שורות, 5 מוטציות — כולן חזרו; בכל אחת הקובץ הישן מ-dev עובר כולו והחדש נכשל רק בבדיקה שחוזקה):
- release_index_builder_cli: `libraryPath: libraryPath!` → old 22/0, new 21/1; `dataPath: p.absolute(indexPath!)` → old 22/0, new 21/1.
- semantic_keyed_update: מחיקת `found[...] = local` (:291) → old 25/0, new 24/1; `_verifyModelFile` בלי SHA → old 25/0, new 24/1.
- indexing_pause_economy: שמירה תמידית של normal (:223) → old 9/0, new 8/1.
"מי משתמש היום": indexing_bloc.dart:562 ‏(setEconomyIndexing), main.dart:1607 ‏(ReleaseIndexBuilderCli.run), semantic_keyed_update.dart:230 ‏(_downloadedModelFiles) — נכון.
ספירות: test/indexing/services + test/semantic_search — ענף 916/12/1; בבסיס e34af2750 הריצה המקבילה נתנה 915/12/2, אבל הכישלון הנוסף (semantic_drive_files_test 'כונן תקוע…', תזמון תחת עומס) עובר לבד פעמיים (20/0) → בסיס 916/12/1 = ענף, כמדווח. הכישלון המשותף: semantic_models_test 'מחיקה שנכשלה באמצע…' (root). test/indexing/repository ‏333/0/0 = 333/0/0.
כיסוי: 0 שורות אבדו; נוספה semantic_keyed_update.dart:291 (ההצעה של מודל תקין). test/indexing/repository ‏7,452 = 7,452.
analyze/format נקיים; רק test/ (3 קבצים, ‎+76 −5); אף אחד מ-62 ה-PR הפתוחים לא נוגע בקבצים (#8282/#6283 נוגעים בקבצים אחרים ב-test/indexing) ואף אחד מהם לא ב-testaudit-openprs; הענף מכיל את upstream/dev e34af2750.
סעיף 8 של QA.md — לא רלוונטי: שינוי בבדיקות בלבד.
