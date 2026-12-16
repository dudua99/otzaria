READY
QA בלתי תלוי ל-prbody/ta13-11-fix (לפי סעיף 4 של testaudit). ענף: test/audit-find-ref-ta13-11, ראש 71d1fa897 (10 קומיטים מעל upstream/dev 8e7cad385; dev התקדם — merge-tree נקי, לא נדרש מיזוג).
כותרת ה-PR: בדיקות find_ref: הסרת כפילויות וחיזוק בדיקות חלשות
תוקן ב-QA (קומיט חדש 71d1fa897): הבדיקה "שני clear()-ים רצופים באמצע warmUp עדיין מאפסים" הוחזרה — אינה כפילות. מוטציה `_generation++` -> `_generation ^= 1` ב-clear() של reference_books_cache.dart: כל test/find_ref (1243 עוברות) — רק היא נכשלת. BODY.md עודכן (10 בדיקות שונו נטו, 2 כפילויות במקום 3).
הסרות שאומתו במוטציה (הבדיקות שנשארו נכשלות):
- clear() אחרי כשל: הסרת `_generation++` → 2 בדיקות race נכשלות; סימון loaded אחרי כשל prewarm (`_loadedAcronyms = acronyms; _isLoaded = true`) → "כשל בבניית categoryPaths" ו"כשל ואז הצלחה" נכשלות.
- timeout רקע (attached_library): `if (!background)` -> `if (true)` → attached_find_ref_worker_background_test נכשלת.
- סנטינל currentSchemaVersion: 1 -> 2 → "decode של פורמט legacy" נכשלת.
חיזוקים: כל 7 המוטציות שוחזרו (M4 הסרת exact/direct/startsWith ב-compareFindRefMatchClass; isAltToc 4->6; penultimate >=2 -> >=1; fuzzyCandidates -> false; aq -> null; `ref.isPdf || bookId <= 0` -> `bookId < 0` ×2): הישנה עוברת, החדשה נכשלת בכל אחת.
"מי משתמש היום"/בדיקה מקבילה — נבדקו בקריאת הקוד (find_ref_ranking.dart, reference_books_cache.dart:323/1601/1666/1680, find_ref_repository.dart:1248, attached_find_ref_worker.dart:146).
בדיקות test/find_ref: ענף 1242/0/6, dev (4a51d40eb) 1244/0/6 (עברו/נכשלו/דולגו). הפרש 2 = 3 הוסרו − 1 חדשה.
כיסוי: 0 שורות lib/find_ref אבדו; ההבדלים היחידים (6↔6 שורות) הם הזזת שורות בקבצי tzurat_hadaf/rtl_selection שהשתנו ב-dev בין הבסיסים.
analyze + format נקיים על 7 הקבצים; רק test/; אף קובץ מ-testaudit-openprs; תגי issue נשמרו.
התנגשויות: merge-tree נקי מול dev; אין התנגשות חדשה מול 113 ה-PRs הפתוחים.
החלטות פתוחות: אין. בדיקה ויזואלית: לא רלוונטי.
