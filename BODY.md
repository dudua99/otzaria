## מה השתנה
הוסר הקובץ `test/pdf_book/pdf_search_result_mapping_benchmark_test.dart` (בדיקה אחת) — כפילות של בדיקות אחרות, ומדד זמנים שאינו בודק זמן. נבדקו בתיקייה כ-60 קבצים נוספים; כולם נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 5e0224baa | `pdf_search_result_mapping_benchmark_test.dart:12` — PDF search mapping: 1000 pages, 10 matches, wrap from page 501 | `PdfSearchResultList` — קורא יחיד בקוד הייצור: `pdf_search_screen.dart` (`_simpleResults`) | הבדיקה רק מדפיסה JSON של זמנים (`print(jsonEncode(...))`) ואינה מגבילה זמן. הקביעות היחידות הן ספירת אובייקטים: `baseline.created == 382500` סופר את העתק הקוד הישן שנמצא בתוך הבדיקה עצמה (לא קוד ייצור), ו-`changed.created == 10000` / `window.created <= 20` על המחלקה האמיתית מכוסות בבדיקות המקבילות | `pdf_search_incremental_results_test.dart:253` — 1000 עמודים בחיפוש מעגלי יוצרים כל תוצאה פעם אחת (אותו תרחיש: 1000 עמודים × 10 התאמות, התחלה באמצע, `created == pages * matchesPerPage`); `pdf_search_incremental_results_test.dart:135` — קיבוץ וכותרות אינם יוצרים תוצאות (יצירה עצלה) | הוסרה. מוטציות על `PdfSearchResultList`: (א) יצירה נלהבת של כל התוצאות ב-`update`; (ב) ביטול שמירת התוצאה במטמון; (ג) יצירה נלהבת רק בעדכון עם wrap; (ד) `visualIndexForPage` מחזירה 0 — הבדיקות שנשארו (`pdf_search_incremental_results_test.dart`, `pdf_search_result_limit_test.dart`, `pdf_search_screen_visual_index_test.dart`) נכשלות בכל ארבע |

## בדיקות
- `test/pdf_book` (Flutter 3.50.1): ב-dev (1b20b6096) **1279 עברו, 0 נכשלו, 0 דולגו**. עם השינוי **1278 עברו, 0 נכשלו, 0 דולגו**. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי: `--coverage` על `test/pdf_book` לפני השינוי ואחריו. **אף שורת lib שמכוסה ב-dev לא נשארה בלי כיסוי** (0 שורות).
- הבדיקה שהוסרה לא מגבילה זמן (הזמנים רק מודפסים). הקביעות שלה על `PdfSearchResultList`, יצירה חד-פעמית ויצירה עצלה בחלון, נבדקו במוטציות. ביטול המטמון של התוצאה, יצירה נלהבת בכל `update` ו-`visualIndexForPage` שמחזירה 0 מפילים כל אחד בדיקות שנשארו.
- שינוי בקובץ אחד בלבד תחת `test/` (מחיקה). אין התנגשות מול dev, ואף PR פתוח לא נוגע בקובץ.

<!-- SUITE -->
