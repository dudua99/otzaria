READY
ענף: feat/book-bookmark-last-position-7985-tests @ 3c205aafe (commit בדיקות אחד, fast-forward מעל ראש ה-PR a0e4f5b79; ענף ה-PR לא נגע). שינוי בבדיקות בלבד, אין שינוי ב-lib.
מה נבדק (לבקשת Nathaniel-260 ב-#8022):
1. תפריט הקליק הימני האמיתי — קורא משולב (בלי בחירה / עם בחירה, עם מפרשים), צורת הדף (SimpleTextViewer טקסט ראשי + טור מפרש; תפריט ה-daf עם ובלי בחירה), PDF (עם ובלי בחירה): אין פריט סימניית ספר, גם בתתי-תפריטים ורמזי כלי; "הוסף סימניה לקטע/לעמוד זה" נשאר.
2. הסימניות שהתפריטים שומרים (addBookmark — טקסט, PDF, מפרשים; addPdfCommentatorsBookmark) נשמרות עם followsLastPosition == false (BookmarkBloc אמיתי).
3. addBookBookmark( ו-followsLastPosition: true מופיעים ב-lib רק ב-bookmark_bloc.dart/bookmark_screen.dart, והתווית רק במסך הסימניות; מסך הסימניות הכללי (בלי bookFilter) לא מציע את הכפתור, ו"סימניות בספר זה" כן (בקרה חיובית).
4. הערה בעברית בבדיקות ובעזר test/test_helpers/book_bookmark_guard.dart: החלטת מתחזקים ב-PR #8022, מכוון.
הוכחה שהשומר עובד: הוספה זמנית של הפריט ל-buildReaderContextMenu → 16 בדיקות נכשלות (5 בדיקות #8022 + סריקת המקור + תפריטים מקובעים); החלפה זמנית של רמז כפתור במסך הכללי לתווית → בדיקת המסך הכללי נכשלת. שוחזר.
בדיקות: test/bookmarks + pdf_context_menu_pin + combined_view_context_menu + test/text_book/view/page_shape + test/tzurat_hadaf — ענף 1211 עברו, 9 דולגו; בסיס (a0e4f5b79) 1200 עברו, 9 דולגו (11 בדיקות חדשות). 7 הקבצים: 77/77.
dart analyze נקי, dart format ללא שינוי, ui_lint ללא הפרות חדשות. pubspec.lock לא נכלל.
פעולה: לדחוף את 3c205aafe לענף ה-PR #8022 (fast-forward) או לבקש מהמחבר; REPLY.md — תגובה קצרה ל-Nathaniel.
