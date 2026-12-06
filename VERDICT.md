READY
#6780 (feature-default): גרירת טקסט נבחר החוצה (SelectedTextDragRegion הקיים) חוברה גם לרשימת המפרשים ולחלונית הקישורים.
ענף: feat/drag-selected-text-panels-6780, ראש 61c8c707d75bf53df56756aeba8e00724d193931, מעל upstream/dev e5a695d0c (נקי גם מול 8f1d3850b).
כותרת PR: תיקון issue #6780 — גרירת טקסט נבחר החוצה גם ממפרשים ומקישורים
מה מכוסה: CommentaryListBase (חלונית המפרשים, הטור הימני בצורת הדף, טאב המפרשים המלא) ו-LinksListView (חלונית הקישורים, גם ב-PDF). טורי המפרשים בצורת הדף (SimpleTextViewer) כבר תמכו בזה ב-dev.
לא מכוסה: צורת הדף החדשה (tzurat_hadaf, דף וילנא, palmoni5) — אין בה בחירת טקסט בכלל; זה דורש שינוי בחבילה. לכן Refs #6780 ולא Closes.
ברירת מחדל שנבחרה: אותו תוכן ואותה הגבלת מו"ל כמו Ctrl+C במפרש (copyFormattedText), ואותם כללי גרירה כמו בקורא. אין הגדרה חדשה.
שינוי לוואי: _multiItemCopyGuard לוכד את הבחירה לפני ה-await (נדרש לגרירה; ב-Ctrl+C אין שינוי בהתנהגות).
בדיקות חדשות (2): נכשלות על dev (0 SelectedTextDragRegion) ועוברות בענף.
סוויטה text_book + widgets/commentary + pdf_book: ענף 4896/3 דולגו/1 נכשלה, dev 4894/3/1 — אותו כישלון קיים (page_shape_super_commentary_wait_test).
analyze/format נקי; ui_lint 0 חדשות; merge-tree מול 69 PR פתוחים — אין התנגשות חדשה.
אין שינוי חזותי, ולכן אין צילומים. כדאי לבדוק ידנית ב-Windows: גרירה מחלונית המפרשים ומהקישורים לוורד, ושבחירה רגילה ולחיצה על קישורים לא נפגעו.
