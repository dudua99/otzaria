בדיקות models: הסרת כפולות ואיחוד בדיקת JSON

## מה נבדק
תיקייה `test/models/` — 10 קבצי בדיקה, נסקרו כל המקרים. 4 מקרים לא-KEEP: 3 כפילויות ב-links_test, ובדיקה אחת ב-book_source_test שההצהרות שלה אוחדו לבדיקה המקבילה ב-book_source_legacy_persistence_test. שאר המקרים KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 14b3af6a2 | links_test.dart — או"ח שמ, ג — תשעת הס"ק בסדר שב-DB | `sortLinksByCommentatorOrder` דרך `getLinksforIndexs` (lib/models/links.dart) — נקרא מ-lib/text_book/utils/link_processing.dart ומ-lib/printing/view/printing_screen.dart | אותו קלט ממוין (ט–יז) כמו בבדיקה המקבילה, רק עם מספרי שורות גדולים. המיון לפי index2 לא מושפע מגודל המספרים | links_test.dart "ס"ק ט–יח בסדר מספרי, טו/טז אינם קופצים אחרי ט" | הסרה |
| 2 | 14b3af6a2 | links_test.dart — יד וטו בלבד — טו אחרי יד | כנ"ל | קלט הפוך של שני פריטים. הזוג הזה כלול בקלט המעורב של ארבעה פריטים | links_test.dart "אחרי יד באים טו וטז, ורק אז יז" | הסרה |
| 3 | 14b3af6a2 | links_test.dart — טז אחרי טו | כנ"ל | כנ"ל | כנ"ל | הסרה |
| 4 | e5d7374fe + ab52bd3bb | book_source_test.dart — JSON חדש כותב גם source וגם isUserBook לגרסה ישנה | `Book.baseJson` / `TextBook.toJson` / `PdfBook.toJson` (lib/models/books.dart) | כל ההצהרות עברו לבדיקה המקבילה (נוספו source='d:lib' ו-PdfBook אישי עם 'u' ו-isUserBook=true) | book_source_legacy_persistence_test.dart "JSON חדש נקרא בגרסה ישנה לפי isUserBook" | איחוד ואז הסרה |

## בדיקות
- `test/models`: על dev עוברות 170, נכשלות 0, מדולגות 0. בענף עוברות 166, נכשלות 0, מדולגות 0. ההפרש של 4 הוא בדיוק המקרים שהוסרו.
- מוטציות (עותק נפרד של lib):
  - מיון בתוך מפרש לפי heRef במקום index2: הבדיקות שנשארו ב-links_test נכשלות (10 נכשלות, ביניהן "ס"ק ט–יח" ו"אחרי יד באים טו וטז").
  - מיון בתוך מפרש שמחזיר 0 (בלי מיון): 10 נכשלות, ביניהן "אחרי יד באים טו וטז" ו"הסדר אינו תלוי בסדר הקלט".
  - `'isUserBook': true` קבוע ב-baseJson: נכשלת "JSON חדש נקרא בגרסה ישנה לפי isUserBook".
  - `'source': 'u'` קבוע ב-baseJson: נכשלות בדיקות ב-book_source_test, ביניהן round-trip.
- כיסוי (`--coverage test/models`): 3002 שורות מכוסות ב-lib על dev ו-3002 בענף, ואין שורה שמכוסה רק על dev.
- `dart analyze test/models` נקי, `dart format --set-exit-if-changed` נקי. השינויים הם רק בקבצי test/, ואין קובץ מתוך רשימת ה-PRs הפתוחים. אין תגיות issue בשורות שהוסרו.

<!-- SUITE -->
