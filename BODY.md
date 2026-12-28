## test/text_book/view/page_shape

### מה השתנה
קובץ אחד, `simple_text_viewer_menu_entries_test.dart`: שתי בדיקות כמעט זהות של תפריט הקליק הימני בטקסט הראשי של צורת הדף אוחדו לאחת. בדיקה אחת פחות, ושום טענה לא אבדה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0174a532e | `test/text_book/view/page_shape/simple_text_viewer_menu_entries_test.dart:202` «main text of an official book with commentators» | תפריט הקליק הימני של `SimpleTextViewer` (‏`lib/text_book/view/page_shape/simple_text_viewer.dart:2837`, ‏`_buildCommentatorsMenuItems`), שבונה את תת־התפריט «מפרשים על פסקה זו» דרך `buildCommentatorsContextMenuChildren` (‏`lib/book_common/utils/commentators_menu.dart:76`). התצוגה נפתחת מ-`page_shape_screen.dart:1532` ו-`:3384`; אותה פונקציית תפריט משמשת גם את `combined_book_screen.dart` ואת `pdf_book_screen.dart` | אותו ספר (id 7), אותו תפריט, אותן שורות בדיוק כמו בבדיקה שבשורה 164, רק בלי אייקונים. ההבדל היחיד היה מפרש שני ברשימה (`'  רמב"ן'`), ולכן אי אפשר היה פשוט להסיר אותה | `:164` «icons of the main text menu» — אותו תפריט עם אייקונים וטיפים, אבל עם מפרש אחד | אוחדה: בדיקת האייקונים (שמה עכשיו «main text of an official book with commentators, with icons») מקבלת שני מפרשים ומצמידה גם את `'  רמב"ן'`, והעותק בלי אייקונים הוסר. מוטציה `commentators_menu.dart:157`: ‏`...commentators.map(buildItem)` ← `...commentators.take(1).map(buildItem)` — על dev רק הבדיקה שהוסרה נכשלת (בדיקת האייקונים הישנה עוברת, כי יש בה מפרש אחד); בענף הבדיקה המאוחדת נכשלת |

### בדיקות
- `test/text_book/view/page_shape` (כל הקבצים בתיקייה): בבסיס (upstream/dev 0f9235cde) ‏395 עברו / 0 נכשלו / 0 דולגו → בענף 394 / 0 / 0. ההפרש הוא בדיוק הבדיקה שאוחדה.
- כיסוי (`--coverage` על הקובץ שהשתנה): 5912 שורות מכוסות בבסיס = 5912 בענף; אף שורה לא אבדה.
- המוטציה הורצה ב-worktree נפרד, והקוד שוחזר אחריה.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ — נקיים. רק `test/` השתנה. אף אחד מ-67 ה-PR הפתוחים לא נוגע בקובץ. אין תגי issue בשורות שהוסרו.

<!-- SUITE -->
