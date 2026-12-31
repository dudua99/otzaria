READY
QA בלתי תלוי (T2, 31.12) של prbody/ta9f-g-fix — ענף test/audit-ta9f @ 62231beab (6 קומיטים של T1 על upstream/dev aa70ad07f, ‏5 קבצים, רק test/). אין קומיטי תיקון.
כותרת הקטע: בדיקות עדכון הספרייה, חיפוש הספרים וספקי הנתונים: חיזוק בדיקות, הסרת כפילויות ואיחוד בדיקות חוזרות
1. הסרות (3, כולן מוטצו ב-worktree נפרד; הקוד שוחזר אחרי כל אחת):
   - scan_external_books «10. פעולה שנייה...»: personal_books_operation_queue.dart:19 ‏Future.value().then במקום _tail.then → נכשלת personal_books_operation_queue_test:13 (שם גם secondStarted==false וערכי החזרה — חזקה יותר).
   - «12. כישלון בפעולה...»: ‏:27 בלי catchError → נכשלת :47; הורדת הספירה מחוץ ל-finally → נכשלת :47 (שם גם busyCount==0 אחרי כישלון).
   - book_search_fuzzy_match «ספר בלי נושאים נופל...»: ‏data_repository.dart:764 רשומה בלי נושאים עוברת כל סינון → 4 בדיקות שנשארו נכשלות (כולל #956). המקבילה `[0]` מדויקת ⊇ isNot(contains(2)).
2. איחודים (2): `[1, 0]` ⊇ contains(0) + indexOf; `[0]` + `[3, 0]` ⊇ contains(0) + indexOf. מוטציות: :707 בלי מילות הנתיב → המאוחדת נכשלת (+2 אחרות); :704 בלי מילות הכינויים → המאוחדת נכשלת (+5 אחרות).
3. חיזוקים (3) — כל המוטציות שוחזרו, הישנה עוברת והחדשה נכשלת:
   - library_changes_notes :81 בלי `if (!_isOffline())`.
   - library_mirror_http_client :176 הנתיב המלא במקום basename — גם כל test/library_update/mirror (עם הקובץ הישן) עובר 327/0.
   - link_visibility_sql: מוטציה שחלה רק בסכמה בלי link_suppressed_side (‏:1072 ‏WHERE לפי hasLinkSuppressedSide: בסכמה הישנה targetBookId != sourceBookId) — כל test/data_providers עם הקובץ הישן 630/2/0 עובר, החדשה נכשלת. (מוטציה רחבה יותר שחלה על שתי הסכמות נתפסת גם בבדיקות אחרות — לכן הניסוח "בסכמה הישנה" ב-BODY נכון.)
4. "מי משתמש היום" נבדק ב-git grep: operationQueue ‏25 מופעים ב-lib; LibraryMirrorHttpClient ב-library_mirror_source.dart:30 ו-semantic_keyed_update.dart:79; filterBookSearchEntries ב-book_search_worker / commentator_search_index; _loadBookLinksRowsInIsolate (:1007, נקרא מ-:2009/:2941) — נכון.
5. ספירות שוחזרו בדיוק: test/data בסיס 295/1/0 → ענף 290/1/0 (‎-5 = 3 הסרות + 2 איחודים); test/data_providers ‏630/2/0 = 630/2/0; test/library_update ‏797/4/4 = 797/4/4 (4 בדיקות הרשאה שנכשלות כ-root בשני הצדדים).
   כיסוי (שלוש התיקיות יחד): אף שורה שכוסתה בבסיס לא אבדה; נוספו 2 שורות תזמון ב-seforim_backend.dart. לפי קובץ: operation_queue 7=7, data_repository 441=441, database_library_provider 1612=1612, library_changes_notes 36=36, library_mirror_http_client 118=118.
6. analyze/format נקיים על 5 הקבצים; merge-tree מול upstream/dev aa70ad07f נקי; אף אחד מ-68 ה-PR הפתוחים (ראשים נמשכו 31.12 13:25Z) לא נוגע בקבצים; הקבצים אינם ב-testaudit-openprs; אין תגי issue בשורות שהוסרו.
BODY.md: זהה ל-prbody/ta9f-g-fix, נוספו רק מספרי הכיסוי מההרצה החוזרת.
QA.md סעיף 8: לא רלוונטי — שינוי בבדיקות בלבד.
