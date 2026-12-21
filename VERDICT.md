READY
ענף: feat/notes-hover-preview-7926 @ 169539e88 (2 קומיטים על upstream/dev a1ec75174: בדיקה ecadca3cb, תיקון).
כותרת PR: תיקון issue #7926 — הצצה בריחוף על "הערות" בתפריט המפרשים
פער: ההצצה של #7203 נבנית רק מקישורים (paragraphCommentatorLinks); "הערות" נוספות לתפריט (paragraphCommentators) בלי hoverPreviewBuilder.
תיקון: paragraphNotes (inline + מסד, סדר חלונית ההערות) → previewNotes ב-buildCommentatorsContextMenuChildren → CommentatorNotesPreview (כותרת "הערות" + פתיחה, 3 הערות ו"הצג עוד" כמו הצצת מפרש, העתקה בהגנת הספר). מסלול אחד לשני התפריטים (קורא משולב + צורת הדף); PDF ללא הערות — לא שונה. בלי הגדרה חדשה.
בדיקות: מבחן התפריט האמיתי נכשל על dev בשני המצבים (hoverPreviewBuilder null) ועובר בענף; test/book_common + test/text_book + test/widgets/misc: ענף 4748 עברו/1 דולגה/0 נכשלו, בסיס 4745/1/-3 (הבדיקות החדשות בלבד).
analyze/format נקיים, ui_lint 0 חדשות. merge-tree מול 33 ה-PRים הפתוחים: אין קונפליקט חדש.
להחלטת המתחזקים: עיצוב ההצצה (כותרת "הערות" אחת וההערות ברצף, ללא כותרת לכל הערה).
צילומים: לא צולמו בהרצה הזו (סביבת WPE לא הוקמה) — REAL SHOTS NEEDED: ספר עם הערות, ימני על פסקה עם הערה → מפרשים על פסקה זו → ריחוף על "הערות", לפני/אחרי, בשתי התצוגות.
