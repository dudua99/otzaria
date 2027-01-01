## מה היה איטי
בכל פתיחה וסגירה של התצוגה המקדימה בתוצאות החיפוש, כל הכרטיסים הגלויים נבנו מחדש בכל פריים של האנימציה. אותו דבר קרה בגרירת הגבול של החלונית. לחיצה אחת על תוצאה במסך רחב פותחת את התצוגה המקדימה, ולכן זה קורה כמעט בכל פתיחה של תוצאה.

## הסיבה
`LayoutBuilder` סביב רשימת התוצאות (`_buildListenerArea` ב-`tantivy_search_results.dart`) נשאר רק כדי למסור את רוחב הרשימה לעוגן של התוצאה שנבחרה (#6716). האנימציה של `AdaptiveSidePane` משנה את רוחב הרשימה בכל פריים, ואז הבונה רץ מחדש, ואיתו ה-`BlocBuilder` וכל כרטיסי הרשימה.
- da2462ec7 הסיר את השימוש האחרון ברוחב בתוך ה-`LayoutBuilder`. הפרמטר `constrains` של `_buildResultsContent` לא היה בשימוש מאז.
- 1f0f90446 (#6716) השתמש בו שוב רק כדי להעביר את הרוחב לעוגן.

## התיקון
`SelectedResultAnchorWidth` (ב-`selected_result_anchor.dart`) הוא `RenderProxyBox` שמוסר את הרוחב לעוגן בזמן הפריסה. כשהרוחב משתנה, הכרטיסים נפרסים מחדש ברוחב החדש, אבל לא נבנים מחדש. העוגן עצמו לא השתנה: כמו קודם, הוא מחזיר את התוצאה למקומה אחרי הפריים.
בשביל המשתמש לא משתנה כלום: אותה אנימציה, אותו עיגון, ואותה פריסה.

## מדידה
בדיקת ווידג'ט (debug, היחס בלבד): 6 כרטיסים, פתיחה וסגירה של התצוגה המקדימה, 40+40 פריימים.
| | dev | ענף |
|---|---|---|
| בניות של כרטיס תוצאה | 228 | 0 |
| זמן הבדיקה (3 הרצות) | 1,529–1,567 ms | 525–559 ms |

Refs #1692

## בדיקות
- `test/search/search_results_width_rebuild_test.dart` (חדשה): נכשלת ב-dev (228 בניות, ציפייה 0) ועוברת בענף.
- `flutter test -j 1 test/search test/semantic_search test/design_system/responsive/search_tools_responsive_test.dart`: בענף 3,205 עברו, 18 דולגו, 3 נכשלו. ב-dev ‏3,204 עברו, 18 דולגו, 3 נכשלו. אותם שלושה כישלונות בשני הצדדים, והם קיימים כבר ב-dev (הרצה כ-root): `library_index_life_test` ‏(2) ו-`semantic_models_test` ‏(1). העוגן של #6716 נבדק ב-`selected_result_anchor_test.dart` וב-`search_preview_keeps_clicked_card_test.dart`, ושתיהן עוברות.
- `dart analyze` ו-`dart format` נקיים על הקבצים ששונו. `dart tool/ui_lint_cli.dart` בלי הפרות חדשות.

<!-- SUITE -->
