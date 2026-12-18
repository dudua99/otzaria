READY
בדיקה עצמאית של ענף test/audit-text-book-utils-ta1-10, ראש 38c466796 (בסיס upstream/dev 1ac6201a7, העדכני). לא נוספו קומיטים.
כותרת PR: בדיקות text_book/utils: הסרת כפולות וחיזוק בדיקות חלשות
הסרות (2, שתיהן נבדקו):
- quote ב-reader_menu_entries: 3 מוטציות (>= במקום >; take(maxChars); '…' במקום '...') — בכל אחת נכשלת בדיקה שנשארה (:32).
- 'מקבץ קישורים לפי index1': 2 מוטציות (_starts דורס במקום להוסיף — 4 נכשלות בענף; [] במקום null לשורה ריקה — 3 נכשלות בענף).
חיזוקים — כל המוטציות שבטבלה שוחזרו, בכל אחת הקובץ מ-dev ירוק והקובץ מהענף נכשל:
- link_preview_utils: מחיקת anchor — dev 3/0, ענף 2/1.
- reader_menu_entries: isEmpty || isLoading — dev 47/0, ענף 45/1.
- reading_segments: endOffset = lineCount ו-startOffset = 0 — dev 37/0, ענף 36/1 בכל אחת.
- inline_notes_utils: רווח במקום גוף ההערה — dev 3 נכשלות (בדיקות אחרות), ענף 6 נכשלות (שלוש החדשות נוספות).
מי משתמש: נבדק ב-git grep לכל השורות (isPreviewHoverableUrl 4 קריאות, buildParagraphLinksMenuChildren 3, buildLinksByLineMap, sourceLineIndicesForSegmentViewports, stripInlineNotes 8) — נכון.
test/text_book/utils: בסיס 784/0/0, ענף 782/0/0 — שוחזר. כיסוי: 1773 קבצים בשני הדוחות, 0 שורות lib אבדו; חמשת הקבצים זהים למספרים שבטבלה.
analyze/format נקיים; רק test/ השתנה; אין תגיות issue בשורות שהוסרו; אף קובץ לא ברשימת הקבצים של PRים פתוחים; git merge-tree מול upstream/dev נקי.
BODY.md ללא שינוי מגרסת התיקון.
