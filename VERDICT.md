NOT READY
STEP1: READY
STEP2: NOT READY — priority inversion: optimize() (and set_economy_indexing) holds the engine exclusively while its merges run on the lowered threads; with a busy UI on one core a search during optimize waits 5.8 s instead of 1.2 s.

QA של שני שלבי המנוע (wip/fix-btn-search5-engine, בסיס otzaria_search_engine e5b040a), 99-U9, 24.12 22:50–23:55Z, קונטיינר 4 ליבות Linux, root. לא נגעתי בענף; אין commits חדשים.

## שלב 1 — b565f12 "Searches do not wait for a commit" — READY (יכול לצאת לבד, בלי tantivy)
- קריאת קוד: מנעול FRB הוא tokio RwLock (הוגן, FIFO). סדר יחיד: מנוע ← WriterSlot; commit = מנוע משותף + כותב לכתיבה; add_library_books = מנוע משותף + כותב לקריאה; שום דבר לא לוקח את מנעול המנוע תוך החזקת מנעול הכותב, ושום דבר בתוך add_library_books (book_number, מאגר ההכנה, חוטי scope) לא נועל את הכותב שוב. קריאת &mut שמחכה מאחורי commit משחררת אחריו — אין מעגל.
- snapshot: run_search וחבריו מחזיקים searcher אחד עד סוף התוצאות. בניית שאילתה (הרחבת מונחים) לוקחת searcher משלה, כך ש-commit יכול לנחות בין הבנייה להרצה באותה קריאה — התוצאה היא מצב ביניים חוקי (הרחבה מה-snapshot הקודם על המסמכים החדשים), והחיפוש הבא מלא. אותה חשיפה קיימת כבר היום מטעינת OnCommitWithDelay אחרי מיזוגים. עמוד 2 אחרי commit — כמו ב-dev (קריאות FRB נפרדות).
- RetiredSnapshots: יותר מ-8 commits בזמן חיפוש אחד ⇒ התוצאה נשמרת במפתח של snapshot שאיש לא יבקש ⇒ זיכרון בלבד, נמחק ב-retain_snapshot של ה-commit הבא. לא מוגש.
- close_index_writer / optimize / rollback / set_economy_indexing / dispose נשארו &mut ⇒ עדיין מחכים ל-commit. commit כפול (לולאת האינדוקס + _deleteIndexedFilePaths) מסודר על מנעול הכותב. האפליקציה (indexing_repository.dart:149,194,1157,1228,1247,2581,2909) ממתינה לכל commit; אף מקום לא הסתמך על "חיפוש לא רץ בזמן commit".
- FRB: יצרתי מחדש עם flutter_rust_bridge_codegen 2.13.0 (Flutter 3.50.1) ⇒ diff ריק.
- cargo test --locked --lib: 1,222 עברו / 0 נכשלו / 36 מדולגים (כמו אצל המחבר). clippy --locked --all-targets: 2 אזהרות dead-code קיימות (ensure_semantic_projection, DisplayText::plain — לא בשינוי). fmt --check נקי.
- בדיקות משלי (QA בלבד, לא ל-commit; wip/qa-btn-search5 qa_stress_tests.rs): עומס 120 ש' של שלב 1 לבד — 3 חוטי חיפוש + add_library_books + 2 חוטי commit + סגירה ופתיחה כל 7 ש': 1,987 אצוות, 1,382 commits, 67,948 חיפושים, 16 פתיחות; בלי קיפאון; בכל snapshot מספר המסמכים כפולה של אצווה שלמה (commit אף פעם לא תפס חצי add_library_books), לא חזר אחורה, ספירה סופית מדויקת גם אחרי פתיחה מחדש. kill -9 ×6 עם חיפושים במקביל (5 באמצע commit): נפתח, בדיוק ה-commits שהסתיימו (m/k9s1.txt).

## שלב 2 — 1d33398 + PATCH-tantivy — NOT READY
- מה טוב: רק חוטי tantivy (index/merge/segment_updater), otzaria-prepare ו-docstore-compressor (יורש ב-Linux) יורדים ל-nice 10. חוטי חיפוש, tantivy-search-*, מאגר rayon הכללי (גם כשהחיפוש הראשון מתחיל 15 ש' אחרי האינדוקס), watch-callbacks וחוטי הקריאה — 0. עומס 600 ש' (4,278 אצוות, 3,285 commits, 9,271 חיפושים, 66 פתיחות): בלי קיפאון, ספירה מדויקת. ה-0 שנראה לרגע בכמה שמות tantivy = חוט חדש שנדגם לפני ש-thread_start רץ (חלון יצירה), לא חוט חיפוש. מהירות אינדוקס בלי עומס: 549–567 מול 547–584 ms. kill -9 ×6: תקין. בדיקת tantivy test_thread_start_runs_in_every_writer_thread עוברת.
- הבעיה: optimize() מחזיק את המנוע בבלעדיות (כל חיפוש מחכה) ובתוכו writer.commit (segment_updater), wait_merging_threads (merge_thread_*) ו-optimize_committed_segments עם כותב מ-open_writer ⇒ גם הוא עם thread_start. כלומר החוט שהחיפוש מחכה לו רץ ב-nice 10 = היפוך עדיפויות, אותו סוג ששלב 1 תיקן ל-commit. מדידה (release, taskset -c 0, 300 segments, חוט "ממשק" עסוק 100%, 3 חזרות לסירוגין, qa_optimize_inversion): שלב 1: optimize 1,228/1,272/1,180 ms, חיפוש מחכה 1,230/1,274/1,182 ms; שלב 1+2: 5,764/5,932/5,736 ms, חיפוש מחכה 5,769/5,937/5,737 ms (פי 4.8). בלי עומס: 615/572 מול 605/587 ms — כלומר הפער כולו מהעדיפות. באפליקציה optimize רץ בסוף אינדוקס הספרייה כולה / החלפה (indexing_repository.dart:1233), בדיוק כשמשתמש במחשב חלש קורא וגולל. set_economy_indexing (מהמתג בזמן אינדוקס, indexing_bloc.dart:556) עושה commit + wait_merging_threads תחת אותה בלעדיות — אותו דבר, לפי קריאת קוד.
- תיקון מוצע (למחבר): כותב התחזוקה של optimize בלי thread_start (open_writer עם פרמטר), ולשקול את ההמתנה למיזוגי הרקע תחת &mut (optimize/set_economy_indexing) — למשל לא להוריד את merge_thread/segment_updater, או להמתין להם לפני שלוקחים את המנוע בבלעדיות. אחרי התיקון: QA קצר שמריץ שוב qa_optimize_inversion.

## הערות
- clippy --all-targets של 1+2: רק אותן 2 אזהרות קיימות.
- cargo test --lib של 1+2 אצלי: 1,223/1 נכשל/41 — הכישלון native_build_info_reports_the_pinned_revisions_and_this_build הוא בגלל pin מקומי `path =` ל-tantivy שלי (הבדיקה דורשת git pin); לא בעיה בשינוי. fmt של קבצי השינוי נקי.
- המספרים של "לפני/אחרי commit" ב-BODY-step1 הם של המחבר; אני בדקתי נכונות, קיפאון, snapshot, kill -9 ו-FRB, לא חזרתי על מדידת ההמתנה.
- לא נבדק: Windows/macOS/Android (שינוי שלב 1 לא תלוי מערכת), האפליקציה האמיתית.
- קבצים: PATCH-step1.diff, PATCH-step2.diff, PATCH-tantivy.diff (ללא שינוי), BODY-step1.md, BODY-step2.md (עם סעיף פתוח), BODY-tantivy.md (ללא שינוי; יוצא רק עם שלב 2), m/ (לוגים). כלי ה-QA: wip/qa-btn-search5.
