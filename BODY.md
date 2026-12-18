## מה השתנה
השינויים כולם בתיקייה `test/text_book/utils/`, בחמישה קבצי בדיקה. לא שונה קוד מחוץ ל-`test/`.
- הוסרו 2 בדיקות כפולות.
- חוזקו 6 בדיקות חלשות.

נקראו במלואם 24 קבצים בתיקייה, כ-408 הגדרות בדיקה (בלי לספור את הלולאות שמכפילות אותן). כל בדיקה הושוותה לשאר הבדיקות של אותו קוד, גם בקבצים אחרים.
- נשארו בלי שינוי: 400.
- הוסרו, כי הן כפילות: 2.
- חוזקו: 6.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת או לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 2cb1433c6 | `link_preview_utils_test.dart:24` 'כל סוגי הקישורים הרלוונטיים מאפשרים ריחוף' | `isPreviewHoverableUrl` — 4 קריאות: `inline_html_text.dart:98,161`, `smart_text_widget.dart:642`, `continuous_reading_paragraph.dart:561` (ריחוף לתצוגה מקדימה) | השם מבטיח את כל הסוגים, אבל נבדק רק `inline-link`. ארבעת הסוגים האחרים שהפונקציה מקבלת (`anchor`, `book-note`, `note-marker`, `note`) לא נבדקו באף בדיקה. | אין (`smart_text_touch_preview_test.dart:130` בודק את `isTouchPreviewUrl`, פונקציה אחרת) | חוזקה: נבדקים חמשת הסוגים, וגם `book://`, שלא אמור לקבל ריחוף. מוטציה: מחיקת `url.startsWith('otzaria://anchor') \|\|` (`link_preview_utils.dart:7`). הבדיקה הישנה עוברת, החדשה נכשלת. |
| 2 | 0188e54cb | `reader_menu_entries_test.dart:48` 'quotes up to the given number of characters' | `ReaderMenuSelection.quote`. יש לו 2 קוראים: תווית "חפש … בספר זה" (`reader_menu_entries.dart:203`) ותווית "חיפוש … בכל הספרים" (`reader_context_menu.dart:131`). | אותו מסלול נבדק גם ב-:32. הבדיקה שם בודקת קיצור, החזרה מלאה בדיוק בגבול (`quote(3)`), `quote(0)` וצירוף גרפמות. הבדיקה שהוסרה בודקת רק קיצור והחזרה מלאה רחוק מהגבול. | `reader_menu_entries_test.dart:32` 'a tooltip preserves graphemes and only truncates longer selections' | הוסרה, כי היא כפילות. נבדקו 4 מוטציות ב-`reader_menu_entries.dart:39-40`, וכל אחת מהן מכשילה גם את הבדיקות שנשארו: `>` ← `>=`; `'...'` ← `'…'`; `take(maxChars - 1)`; `take(maxChars)` במקום `maxChars + 1`. |
| 3 | 2f9d3d94c | `reader_menu_entries_test.dart:509` 'without an open pane entry lists only the links' | `buildParagraphLinksMenuChildren` — תפריט "קישורים" בקורא הרגיל (`combined_book_screen.dart:1811`), בצורת הדף (`simple_text_viewer.dart:2361`) וב-PDF (`pdf_context_menu_builders.dart:53`) | הקלט מעביר `isLoading: true` יחד עם קישור, אבל נבדק רק `hasLength(1)`. לכן גם רשומת "טוען קישורים…" במקום הקישור עצמו הייתה עוברת. | אין | חוזקה: נבדק שהרשומה היחידה פעילה ושהיא פותחת את הקישור. מוטציה: `if (visibleLinks.isEmpty)` ← `if (visibleLinks.isEmpty \|\| isLoading)` (`:294`). הבדיקה הישנה עוברת, וכל הקובץ ירוק. החדשה נכשלת. |
| 4 | e78a44677 | `link_processing_test.dart:278` 'מקבץ קישורים לפי index1' | `buildLinksByLineMap` — `text_book_bloc.dart:473,3666` ו-`processLinksForState` (מפת הקישורים לפי שורה) | הבדיקה בונה שלושה קישורי נקודה ובודקת רק `hasLength` ו-`isNull`. הבדיקה המקבילה משווה רשימות מלאות מול חיפוש נאיבי, על 2000 קישורים: כמה קישורים לאותה שורה, טווחים, ושורות בלי קישורים. | `link_processing_test.dart:290` 'תוצאה זהה לחיפוש נאיבי גם בשאילתה חוזרת לאותה שורה' | הוסרה, כי היא כפילות. נבדקו 3 מוטציות, וכל אחת מהן מכשילה גם את הבדיקות שנשארו: `_starts` דורס במקום להוסיף (`:100`); `[]` במקום `null` בשורה ריקה; החזרת `null` כשאין טווחים. |
| 5 | 602baa18a | `reading_segments_test.dart:393` 'סגמנט רב-שורתי — חישוב fraction מחזיר תת-קבוצה של שורות' | `sourceLineIndicesForSegmentViewports` — `reading_position.dart:187,192` (השורות הגלויות במצב קריאה רציפה) | השם מבטיח תת-קבוצה, אבל החלון כיסה את כל הסגמנט והציפייה הייתה כל השורות. לכן גם החזרת כל שורות הסגמנט בלי חישוב הייתה עוברת. | אין | חוזקה: נוסף מקרה של 10 שורות שהתצוגה רואה רק את השליש האמצעי שלהן. התוצאה הצפויה היא `[2..7]`: שורות 3..6 ועוד שורת ריפוד מכל צד. המקרה המלא נשמר. מוטציות `endOffset = lineCount;` (`:567`) ו-`startOffset = 0;` (`:562`): הבדיקה הישנה עוברת, וכל הקובץ ירוק. החדשה נכשלת. |
| 6 | 38c466796 | `inline_notes_utils_test.dart:322,333,348` — שלוש בדיקות של `stripInlineNotes` ('מסיר <i class="footnote"> מהשורה…', 'מטפל במספר הערות באותה שורה', 'מטפל ב-<i> שאינו footnote…') | `stripInlineNotes` — 8 קוראים, בהם `text_renderer_service.dart:78`, `selected_text_copy.dart:63`, `section_search_utils.dart:521` | הבדיקות בדקו רק `contains` / `isNot(contains)`, אף שהפלט המדויק ידוע. | בדיקות אחרות בקובץ משוות לפלט מלא, אבל על קלט אחר | חוזקו: כל אחת משווה עכשיו לשורה המלאה. מוטציה: רווח במקום כל גוף שהוסר (`:244`, `copy(body.start); result!.write(' ');`). שלוש הבדיקות הישנות עוברות, ושלוש החדשות נכשלות. |

מספרי השורות בטבלה הם לפי dev.

בדיקות שנבדקו ונשארו, אף שיש להן חפיפה חלקית:
- `reading_history_selection_test.dart` 'choice after disposal is ignored': אין בה `expect`, אבל היא בודקת שאין קריסה. בלי הבדיקה `_disposed` ב-`line_scroll_controller.dart:254` היא נכשלת עם השגיאה "ValueNotifier was used after being disposed".
- `reading_position_test.dart`: שתי בדיקות "אין פריט שחוצה את הקו" עוברות באותה פונקציה פנימית. הן נשארו, כי הן בקבוצות שמסומנות #7015 ו-#4798.
- `dibburim_structure_test.dart`: שתי הדוגמאות של `truncateDibbur` חופפות לבדיקת השקילות מול המימוש הקודם. הן נשארו, כי הן הדוגמאות היחידות שמתארות את ההתנהגות עצמה.

## בדיקות
- `flutter test test/text_book/utils/` (51 קבצים):
  - בבסיס (dev 1ac6201a7): 784 עברו, 0 נכשלו, 0 דולגו.
  - בענף: 782 עברו, 0 נכשלו, 0 דולגו.
  - ההפרש הוא בדיוק 2 הבדיקות שהוסרו.
- כל קומיט הושאר ירוק בקובץ שלו.
- כיסוי (`--coverage test/text_book/utils/`): 0 שורות שכוסו בבסיס ואינן מכוסות בענף. אותו מספר שורות מכוסות בבסיס ובענף, בכל אחד מהקבצים הנבדקים:

  | קובץ | מכוסות / סה"כ |
  |---|---|
  | `inline_notes_utils.dart` | 286/314 |
  | `reader_menu_entries.dart` | 123/131 |
  | `link_processing.dart` | 174/180 |
  | `link_preview_utils.dart` | 14/21 |
  | `reading_segments.dart` | 255/265 |
- `dart analyze` ו-`dart format --set-exit-if-changed` על חמשת הקבצים: נקיים.

<!-- SUITE -->
