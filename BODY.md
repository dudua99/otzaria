## test/semantic_search/ — בדיקה שנוספה עם התיקון של #7948

## מה השתנה
בדיקה אחת הוסרה כי היא כפילות, בקובץ `test/semantic_search/semantic_facet_tree_counts_test.dart`; לא שונה קוד ב-lib.
הבדיקה שנשארה בקובץ (עץ החיפוש החכם לא מציג מספרים, issue #7948) לא השתנתה.

מה נבדק: שני הקבצים בתיקיות האלה שהשתנו ב-dev מאז הבדיקה הקודמת, נקראו במלואם והושוו לבדיקות המקבילות:
- `test/semantic_search/semantic_facet_tree_counts_test.dart` (חדש, #8614): 2 בדיקות — אחת נשארה, אחת הוסרה.
- `test/core/windowing/app_virtual_window_frame_test.dart` (‏+1 בדיקה, #8597 "פסי שינוי הגודל לא מופיעים לקורא המסך"): נשארה. מוטציה `excludeFromSemantics: false` ב-`app_virtual_window_frame.dart:77` — היא הבדיקה היחידה מבין 478 הבדיקות ב-test/core/windowing שנכשלת.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | d285bef60 | `test/semantic_search/semantic_facet_tree_counts_test.dart:103` בעץ החיפוש הרגיל המספרים נשארים | `SearchNavigationTree` עם `showCounts` בברירת המחדל `true` (‏`search_navigation_tree.dart:93`, ‏`_shownCount` ב-`:112`) — העץ של החיפוש הרגיל, `full_text_facet_filtering.dart:397` (החיפוש החכם מעביר `showCounts: false` ב-`semantic_facet_filtering.dart:92`) | היא בונה את העץ הרגיל בברירת המחדל ובודקת רק `contains(5)` ברשימת הספירות של השורות. בדיוק אותו מסלול — ברירת המחדל, שורות קטגוריה וספר — נבדק חזק יותר בבדיקה המקבילה, שמשווה את הטקסט `($count)` המדויק לעשר ספירות שונות | `test/search/search_navigation_tree_test.dart:737` עדכון ספירות וסינון חולקים את סדר הקטלוג (ושורות הקטגוריות הסינתטיות: `:187` ו-`:255`, ‏`(12)`, ‏`(7)`, ‏`(2)`) | הוסרה — כפילות. מוטציות: (1) `this.showCounts = false` כברירת מחדל — נכשלות `:737`, ‏`:187`, ‏`:255`; (2) `count: null` בשורות הקטגוריה והספר (‏`:582`, ‏`:649`) — נכשלת `:737`. בשתיהן הבדיקה שהוסרה לא נחוצה כדי לתפוס את השבירה |

## בדיקות
- `test/semantic_search` (כל הקבצים בתיקייה): בסיס 23f98fdfd — 883 עברו / 13 דולגו / 1 נכשלה; הענף — 882 / 13 / 1. ההפרש הוא בדיוק הבדיקה שהוסרה. הכישלון זהה בבסיס ובענף (`semantic_models_test.dart` "מחיקה שנכשלה באמצע משאירה את סימן הבעלות"): הוא משתמש ב-chmod כדי שמחיקה תיכשל, וכאן הבדיקות רצו כ-root, שמוחק בכל זאת. לא קשור לשינוי.
- `test/search/search_navigation_tree_test.dart` (הבדיקה המקבילה): 55 עברו בענף.
- כיסוי (`--coverage test/semantic_search`): ‏19,938 → 19,934. ארבע השורות שנעלמו הן `lib/widgets/lists/nav_tree_tile.dart:346-350` (ציור הטקסט `($count)`), שרק הבדיקה שהוסרה הגיעה אליהן מהתיקייה הזאת; `test/search/search_navigation_tree_test.dart` מכסה את ארבען (`--coverage`: ‏346, 347, 348, 350 כולן עם פגיעות) ובודקת את הטקסט עצמו.
- `dart analyze` על הקובץ — No issues found (ה-import של `search_navigation_tree.dart` הוסר יחד עם הבדיקה); `dart format --output=none --set-exit-if-changed` — ללא שינוי.
- `git diff --stat 23f98fdfd...HEAD`: רק קובץ אחד תחת test/ ‏(−26).

<!-- SUITE -->
