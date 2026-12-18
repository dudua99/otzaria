## מה השתנה
בקובץ `test/book_common/report_menu_entry_test.dart` הוסרה בדיקה אחת מתוך ארבע — כפילות של שתי בדיקות קיימות לאותה פונקציה. שלוש הבדיקות האחרות בקובץ נשארו בלי שינוי.

נבדקו: הקובץ כולו (4 בדיקות), מול כל קבצי הבדיקה שבונים את תפריט ההקשר של מפרש (`ContextMenuUtils.buildCommentaryContextMenu`) ובודקים את שורת "דווח על שגיאה": `test/utils/context_menu_optional_bloc_test.dart`, `test/text_book/view/commentary_right_click_selection_test.dart`, `test/reports/link_target_report_dialog_test.dart`, `test/utils/context_menu_target_line_links_test.dart`.
- נשארו: 3 (שורה אחת ותת-תפריט עם שתי הפעולות והפעלת "על יעד הקישור"; פעולה לא זמינה נשארת במקומה ומושבתת; פתיחת התת-תפריט בתפריט האמיתי).
- הוסרה — כפילות: 1.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 951899000 | `test/book_common/report_menu_entry_test.dart:104` — no report row when neither action is available | `buildReportMenuEntry` (`lib/book_common/utils/reader_context_menu.dart:89`) — מחזירה null כששתי הפעולות אינן זמינות. הקורא היחיד ב-lib: `ContextMenuUtils.buildCommentaryContextMenu` (`lib/utils/ui/context_menu_utils.dart:162`), שמשמש את תפריט ההקשר של מפרש ב-`commentary_list_items.dart`, `links_list_view.dart` ו-`pdf_commentary_panel.dart` | הקלט (מפרש מספר אישי, `BookSource.user`, בלי הקשר לדיווח על קישור) והבדיקה ("אין שורת דיווח") זהים לשתי בדיקות קיימות של אותה פונקציה עם אותו קלט. הבדיקה הנוספת שלה, שהשורות הישנות ("דווח על טעות בספר"/"דווח על יעד הקישור") אינן בתפריט, לא בודקת דבר בפונקציה הזו — אין בה תוויות כאלה — והיא נבדקת ממילא בתפריט האמיתי בבדיקה `the real menu opens the report submenu` באותו קובץ | `test/utils/context_menu_optional_bloc_test.dart:127` 'ספר אישי אינו מקבל פריט דיווח'; `test/text_book/view/commentary_right_click_selection_test.dart:421` 'מוסתר עבור ספר משתמש' | הוסרה — כפילות. מוטציה: מחיקת `if (onReportBookError == null && onReportLinkTarget == null) return null;` (`reader_context_menu.dart:93`) — הבדיקה שהוסרה נכשלת, וגם שתי המקבילות נכשלות (ועוד `attached-library commentary gets no report entry` ב-`context_menu_optional_bloc_test.dart:139`); שלוש הבדיקות שנשארו בקובץ עוברות |

## בדיקות
- `test/book_common` (37 קבצים): בסיס (dev 926007d86) — 540 עברו, 0 נכשלו, 0 דולגו; ענף — 539 עברו, 0 נכשלו, 0 דולגו. ההפרש: בדיוק הבדיקה שהוסרה.
- בדיקה חוזרת של ההסרה, שלוש מוטציות שונות ב-lib (כל אחת בנפרד, עם הקובץ מהענף) — בכל אחת נכשלות בדיקות שנשארו:
  - מחיקת `return null` כשאין אף פעולה (`reader_context_menu.dart:93`) — נכשלות `ספר אישי אינו מקבל פריט דיווח`, `attached-library commentary gets no report entry` ו-`מוסתר עבור ספר משתמש`.
  - ספר אישי מקבל דיווח (`isOfficial` הפך ל-`isOfficial || isUser`, `context_menu_utils.dart:163`) — נכשלות `ספר אישי אינו מקבל פריט דיווח` ו-`מוסתר עבור ספר משתמש`.
  - דיווח על יעד הקישור זמין גם בלי הקשר דיווח (`linkTargetReportAction`, `context_menu_utils.dart:261`) — נכשלות 4 בדיקות, בהן שלוש המקבילות.
- שלושת הקבצים הקשורים (`report_menu_entry_test`, `context_menu_optional_bloc_test`, `commentary_right_click_selection_test`) בבסיס: 33 עברו. עם המוטציה ועם הקובץ מהענף: 29 עברו, 3 נכשלו (שלוש הבדיקות המקבילות שלמעלה).
- כיסוי (`--coverage test/book_common`, בסיס מול ענף): אף שורה ב-lib שכוסתה בבסיס לא נשארה בלי כיסוי בענף (1773 קבצים בשני הדוחות; `reader_context_menu.dart` 13/13, `context_menu_utils.dart` 17/17 שורות מכוסות).
- `dart analyze` — אין בעיות; `dart format --output=none --set-exit-if-changed` — נקי.
- השינוי רק ב-`test/` (7 שורות נמחקו).

<!-- SUITE -->
