NOT READY
COMMIT MISSING: הקומיט 520e7967f, שעליו מבוססים BODY ו-VERDICT של ta7-9, לא נדחף.
מה מצאתי:
- הענף test/audit-pdf-book-ta7-9 ב-origin מצביע על 85421b55e, שהוא "Merge pull request #6841". זה קומיט של upstream/dev ואין בו שום שינוי.
- git diff upstream/dev...origin/test/audit-pdf-book-ta7-9 ריק.
- git fetch origin 520e7967f נכשל: "couldn't find remote ref".
- אף ענף test/audit-pdf-book-* ב-origin לא מכיל קומיט שנוגע ב-pdf_scrollbar_test.dart.
לכן אין מה לבדוק. גם PR מהענף הזה יהיה ריק.
מה צריך לעשות: להריץ מחדש את ta7-9, כלומר להסיר את שלוש הבדיקות הכפולות ב-test/pdf_book/pdf_scrollbar_test.dart (שורות 244, 259, 365 לפי ה-BODY) ולדחוף את הקומיט לענף. אחר כך יידרש QA חדש.
את ההסרה לא שחזרתי בעצמי, כדי שה-QA יישאר עצמאי מהמחבר.
הקובץ אינו ברשימת הקבצים של PR פתוחים (testaudit-openprs.txt).
BODY.md: גוף ה-PR של המתקן, בלי שינוי.
