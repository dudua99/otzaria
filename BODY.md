## מה היה שבור
הקיצורים "תוצאת החיפוש הבאה/הקודמת" (F3 / Shift+F3 כברירת מחדל, ניתנים לשינוי בהגדרות הקיצורים) עבדו רק בקורא ה-PDF ובשדה החיפוש של ספר הטקסט. בשדה "חפש בתוך המפרשים המוצגים..." הם לא הזיזו את תוצאות המפרשים: המקש עלה לקורא שמסביב וניווט בחיפוש של הספר עצמו, או שלא עשה דבר.

## הסיבה
זו השמטה ולא רגרסיה. הקיצור חובר רק ל-`pdf_shortcut_bindings.dart` ול-`_handleGlobalKeyEvent` ב-`text_book_screen.dart` (#6197, 0dc818f23). שדות החיפוש של המפרשים קיבלו ב-#6152 וב-#6550 מונה, כפתורי ניווט וניווט ב-Enter, אבל לא את הקיצור.

## התיקון
`FindResultShortcuts` (‏`lib/shortcuts/find_result_shortcuts.dart`) תופס את הקיצור בשדה החיפוש המקומי, לפני שהמקש עולה לקורא. הוא קורא את הקיצור מההגדרות ברגע הלחיצה, כך ששינוי בהגדרות חל מיד, ומפעיל את פונקציות הניווט שכבר משמשות את החצים ואת Enter. הוא עוטף ארבעה שדות:
- חלונית המפרשים בספר טקסט (`commentary_list_base.dart`)
- חלונית המפרשים ב-PDF (`pdf_commentary_panel.dart`)
- כרטיסיית המפרשים (`commentary_search_pane.dart`)
- חלונית הקישורים (`links_list_view.dart`)

אין הגדרה חדשה. הקיצורים הקיימים `key-shortcut-find-next` / `key-shortcut-find-previous` משמשים כמו שהם.

מתוך הספר עצמו F3 ממשיך לנווט בחיפוש הספר, כמו ב-#6197. בתוך שדה המפרשים F3 מנווט במפרשים.

Closes #7440

## בדיקות
ארבע בדיקות חדשות, אחת לכל שדה. כולן נכשלות על upstream/dev (F3 לא עושה דבר) ועוברות בענף:
- `test/text_book/view/commentary_search_focus_test.dart`: חלונית המפרשים האמיתית (CommentaryListBase עם מנוע החיפוש). F3 עובר ל-1/3 ואז ל-2/3, ו-Shift+F3 חוזר ל-1/3.
- `test/book_common/view/commentary_search_pane_test.dart`: בכרטיסיית המפרשים F3 מפעיל "הבא" ו-Shift+F3 מפעיל "הקודם", והפוקוס נשאר בשדה.
- `test/pdf_book/pdf_commentary_search_scroll_test.dart`: בחלונית המפרשים של PDF, שני F3 מגיעים ל-2/3 ו-Shift+F3 חוזר ל-1/3.
- `test/widgets/commentary/links_search_navigation_test.dart`: בחלונית הקישורים F3 פותח את הקישור הבא (2/3), ו-Shift+F3 חוזר ל-1/3.

124 קובצי בדיקה, `flutter test -j 1`. הקבצים הם כל מה שמייבא את הקבצים שנגעו בהם, או את `shortcut_helper` / `shortcut_validator`:
- ענף: 2358 עברו, 0 נכשלו, 1 דולגה.
- בסיס (upstream/dev 4a51d40eb עם הבדיקות החדשות): 2354 עברו, 1 דולגה. נכשלו רק 4 הבדיקות של #7440.

`dart analyze` ו-`dart format --set-exit-if-changed` נקיים על כל הקבצים שנגעו בהם. `dart tool/ui_lint_cli.dart` מחזיר פלט זהה לבסיס.

<!-- SUITE -->
