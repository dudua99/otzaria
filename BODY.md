## פיצול קבצים ארוכים: רשימת ההיקף של החיפוש והחיפוש בתוך PDF (split36)

שני קבצים ארוכים פוצלו לקבצים קצרים, וכל קובץ חדש עוסק בנושא אחד. הקוד רק הועבר ממקום למקום, בלי שום שינוי בהתנהגות.

### מה פוצל
| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/search/view/search_scope_menu.dart` | 1405 | 681 | `search_scope_summary.dart` (סיכום ההיקף בשורה אחת), `search_scope_menu_layout.dart` (איפה הרשימה נפתחת), `search_scope_menu_content.dart` (הקבוצות והשורות שברשימה, part), `search_scope_menu_view.dart` (הכותרת, שביל הניווט, השורות והשורה התחתונה, part) |
| `lib/pdf_book/view/pdf_search_screen.dart` | 1771 | 1435 | `pdf_search_result_tile.dart` (שורת תוצאה), `pdf_search_page_matches.dart` (מעבר להתאמה בעמוד והדגשת המילים בעמודים, part) |

- מה שלא צריך גישה למצב פרטי עבר לקובץ Dart רגיל עם ייבוא משלו: הפונקציות `isWholeLibrarySelection` ו-`searchScopeSummary`, המחלקה `SearchScopeMenuLayout` והווידג'ט `SearchResultTile`. הקובץ הישן מייצא אותם (`export ... show`), ולכן אף קובץ שמייבא אותו לא השתנה.
- מתודות שמשתמשות במצב הפרטי של ה-State עברו לקובץ `part` בתוך `extension` פרטי. הן לא קוראות ל-`setState`, ו-`build` ושאר מתודות ה-override נשארו במקומן. הסדר הפנימי נשמר.
- `pdf_search_screen.dart` לא פוצל יותר: מה שנשאר הוא State אחד שהמתודות שלו קוראות ל-`setState` או נקראות מבחוץ (`navigateSearchMatch`, `applySearchDialogResult`), ופונקציות static ציבוריות של הווידג'ט שהבדיקות קוראות להן בשם `PdfBookSearchView.xxx`. העברה שלהן הייתה משנה את הקוראים, ולא רק מזיזה קוד.

commit אחד לכל העברה. כל commit עובר `analyze` בפני עצמו, ולכן אפשר להשמיט כל אחד מהם.

## בדיקות
- `split_check.py`: ‏MISSING code 0, ‏ADDED code 0, ‏38 שורות ייבוא/part/extension/סוגריים נוספו, שמות ברמה העליונה 12 לפני ו-12 אחרי.
- מספר ההפניות לכל ארבעת השמות הציבוריים שעברו זהה לפני ואחרי (בלי שורות import/export): ‏`isWholeLibrarySelection` ‏3=3, ‏`searchScopeSummary` ‏5=5, ‏`SearchScopeMenuLayout` ‏5=5, ‏`SearchResultTile` ‏26=26.
- `flutter analyze` על כל הפרויקט: נקי. ‏`dart format`: נקי. ‏ui_lint: אין הפרות חדשות, ‏`baseline.json` לא השתנה.
- CI של ה-fork ‏(Flutter Tests, workflow_dispatch): הענף, ריצה 53056296973, ו-dev ‏b9993cfda באותו זמן, ריצה 53056315040. בשתיהן 18 מתוך 18 המשימות הצליחו (5 רסיסי Linux, ‏Test/Build/Goldens ב-Windows, ‏Analyze, ‏Build (Linux), ‏Responsive).
- מקומית: ‏`test/pdf_book` (136 קבצים) ו-`test/search/*scope*` + `test/search/search_dialog*`, עם `flutter test -j 2`. ‏dev: ‏+1571 ‏-1. הענף: ‏+1571 ‏-1. הכשל היחיד זהה בשניהם: ‏`scope_menu_harness.dart` הוא קובץ עזר ולא בדיקה, ונכלל בטעות בבחירה. בריצה הראשונה של הענף נכשלו עוד 40 בדיקות של תצוגת PDF ושל גופנים, בזמן שבניית Linux רצה באותה תיקייה. כשהורצו לבדן עברו 46 מתוך 46 הבדיקות שבששת הקבצים האלה.
- האפליקציה נבנתה ב-Linux (debug) ועלתה תחת Xvfb בעברית ל-70 שניות בלי FLUTTER ERROR.

- QA נפרד (‏prbody/split36-qa): ‏split_check חזר על עצמו (MISSING 0, ‏ADDED code 0). נבדק ביד שאף שם שבקוד שעבר ל-extension לא נתפס עכשיו על ידי שם ברמה העליונה או בייבוא (ב-extension שם כזה גובר על חבר של המחלקה), שהשדות ה-static שעברו עברו יחד עם הקוד שמשתמש בהם, ושכל מתודה שנרשמת כ-listener (`addListener`/`removeListener`) נשארה במחלקה, כי שתי tear-off של מתודת extension אינן שוות זו לזו. כל אחד מ-7 ה-commits עובר `dart analyze` בפני עצמו. הבדיקות הקשורות (327 קבצים: ‏`test/pdf_book`, ‏`test/search` וכל בדיקה שמייבאת את הקבצים) עם `flutter test -j 2`: ‏dev ‏+3985 ~5 -2, הענף ‏+3985 ~5 -2, אותם שני כשלים בשניהם (‏`library_index_life_test.dart`, תלוי סביבה מקומית, עובר ב-CI). ‏merge-tree: נקי מול dev העדכני ‏ca66bd5a2, ‏0 התנגשויות חדשות מול 77 ה-PRים הפתוחים (אף אחד מהם לא נוגע בקבצים) ומול ענפי split34/35, ‏func35-38, ‏split37 ו-perf/round-0101.

<!-- SUITE -->
