READY
QA בלתי תלוי (99-U8) של fix/parallel-edition-icon-7925 @ 465a1c1f7 — ללא קומיטים חדשים.
כותרת PR: תיקון issue #7925 — כפתור מהדורה מקבילה שאינה מובנית מציג סמל ספר ולא סמל PDF. Fixes #7925.
שורש: buildParallelEditionsAction השתמש תמיד ב-companionIcon לכפתור הראשי (32a753c54, הקובץ נולד כך — לא נסיגה). התיקון: iconOf אחד לכפתור הבודד, למפוצל ולתפריט — מינימלי.
נבדק: מהדורה מובנית ראשונה שומרת את סמל הקורא (PDF בטקסט, עמודת טקסט ב-PDF); בקורא ה-PDF מהדורה שאינה מובנית מקבלת עכשיו סמל ספר כמו בתפריט; tooltip לא השתנה; ActionButtonData.icon (overflow) והווידג'ט עקביים.
בדיקה נכשלת על dev (U+0E001 מול U+0F3AD), עוברת בענף (4/4 בקובץ).
סוויטה רחבה (80 קבצים, -j 1): ענף 874/0/0; dev+קובץ הבדיקה 873 עברו, נכשלה רק בדיקת #7925. (שגיאת טעינה של קובץ העזר pdf_reader_position_fixture.dart בשתי הריצות — לא בדיקה, תוצר של בחירת הקבצים.)
analyze/format נקיים, ui_lint בלי שינוי; merge-tree נקי מול dev ומול 41 PR פתוחים (אין קונפליקט חדש).
צילומים: qa-shots/7925-real @ 2f4f87b9f מהאפליקציה האמיתית (Linux/Xvfb, v44), צולמו אחרי ראש הענף (12:57Z > 12:49Z). המהדורה החיצונית הוזרקה ברתמה דרך ParallelEditionsService.builtInExternalIdsFor + externalBooksLoader (@visibleForTesting, shots_7925_test.dart בענף הצילומים) — בלי שינוי בקוד האפליקציה; היומן: לפני icon=document_pdf, אחרי icon=book_24.
פתוח: אין. ה-issue פתוח, 0 תגובות. REPLY.md קצר למדווח.
