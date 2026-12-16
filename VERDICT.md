READY
QA לענף test/audit-find-ref-new-files-ta13-20, ראש 95b503a87 (שלושה קומיטים על upstream/dev a25131627, merge-tree נקי). שלושה קבצים תחת test/find_ref. לא נוספו קומיטים.
כותרת PR: בדיקות find_ref: הסרת כפולות וחיזוק בדיקה חלשה
הסרות (4). בכל אחת נקראו הבדיקה שהוסרה והבדיקה המקבילה, ובכל אחת שוחזרה מוטציה:
1. book_by_id:97 (ספר אישי באותו id): הקלט שלה כלול ב'מסכים עם הסריקה' (id=3, אישי לפני רשמי). מוטציה: הסרת isOfficial בשורה 55 של _collect. 'מסכים עם הסריקה' נכשלת.
2. book_by_id:117 (PDF באותו id): כלול ב'מסכים' (id=2, PDF לפני טקסט). מוטציה: resolveCommentatorBook לוקח את _bookBySourceAndId[(official,id)]. 'מסכים' נכשלת.
3. library_not_ready:76: הגוף שלה זהה לחצי הראשון של :97. מוטציה: הסרת ה-return אחרי "BooksCache not loaded". :97 נכשלת.
4. library_not_ready:207: כפולה של find_ref_bloc_test:407, שבודקת גם kind==failed. מוטציה: ה-catch הכללי פולט FindRefNotReady. bloc_test:407 נכשלת.
חיזוק: line_level:208. 'טור שט ג' מתאים לשני ספרים (380 ו-4021). מוטציה: resolve([id], key) לכל ספר בנפרד. הקובץ הישן עובר (22/22), והחדש נכשל.
משתמשים בייצור (נבדק ב-git grep): find_ref_dialog.dart:479, main.dart:1454, find_ref_repository.dart:1764, window_scope_providers.dart:201. כולם נכונים.
test/find_ref, Flutter 3.50.1, -j 4: בבסיס 1244/0/6, בענף 1240/0/6. שוחזר.
analyze ו-format נקיים בשלושת הקבצים. אין קבצים מרשימת ה-PR הפתוחים. אין תגי issue בשורות שהוסרו.
