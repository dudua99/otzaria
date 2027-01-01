READY
QA בלתי תלוי (T1, 01.01) של prbody/ta13f-g-fix — ענף test/audit-ta13f @ d285bef60 (קומיט אחד של T3 על upstream/dev 23f98fdfd). אין קומיטי תיקון.
כותרת הקטע: בדיקות semantic_search: הסרת בדיקה כפולה בעץ הספירות (#7948)
1. ההסרה: 'בעץ החיפוש הרגיל המספרים נשארים' (semantic_facet_tree_counts_test:103 ב-dev) — בלי תגית issue בשם (התגית #7948 בבדיקה שנשארה, שלא שונתה). היא בודקת רק contains(5) בשדה NavTreeTile.count; search_navigation_tree_test:737 בונה את אותו עץ בברירת המחדל ובודק find.text('($count)') לעשר ספירות — חזקה יותר (גם הציור).
2. מוטציות ב-worktree נפרד, הקובץ של dev (עם הבדיקה שהוסרה) מול הקבצים שנשארו:
   (א) search_navigation_tree.dart:93 showCounts = false — הבדיקה שהוסרה נכשלת; נשארות נכשלות 3 (:737, :187, :255).
   (ב) :582 + :649 count: null (שורות קטגוריה וספר יחד) — הבדיקה שהוסרה נכשלת; :737 נכשלת.
   (ג) :112 ‏!showCounts → showCounts — הבדיקה שהוסרה נכשלת; נשארות נכשלות 3 + בדיקת #7948.
   הערה: כל אחת מ-:582 / :649 לבדה לא נתפסת לא בבדיקה שהוסרה ולא ב-:737 (שתיהן מסתפקות בשורה אחת עם המספר) — ההסרה לא מחלישה כלום. הקוד שוחזר אחרי כל מוטציה.
3. "מי משתמש היום" נכון: showCounts: false רק ב-semantic_facet_filtering.dart:92; העץ הרגיל ב-full_text_facet_filtering.dart.
4. ספירות: test/semantic_search בסיס 23f98fdfd ‏883/13/1 → ענף 882/13/1, שוחזר; הכישלון בשניהם semantic_models_test 'מחיקה שנכשלה באמצע משאירה את סימן הבעלות' (chmod כ-root). כיסוי 19,938 → 19,934: רק nav_tree_tile.dart:346,347,348,350 — search_navigation_tree_test לבדה מכסה את ארבען (פגיעות 1/2/1/1).
5. analyze/format נקיים; רק test/ (−26); merge-tree מול upstream/dev 1c6c0fe91 נקי (הקבצים וה-lib לא השתנו מאז 23f98fdfd); אף אחד מ-71 ה-PR הפתוחים (refs/pull/*/merge, 01.01 03:40Z) לא נוגע בקובץ.
קטן: בגוף הקומיט כתוב :199/:267 במקום :187/:255 (BODY.md נכון); לא משנים היסטוריה.
BODY.md: זהה ל-prbody/ta13f-g-fix.
