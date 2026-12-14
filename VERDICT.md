READY
QA בלתי תלוי ל-ta7-8, לפי notes/testaudit.md סעיף 4.
ענף: test/audit-pdf-book-ta7-8 @ 0fba8dc02, בלי commits חדשים. כותרת ה-PR: "בדיקות pdf_book: חיזוק בדיקת outline חלשה".
FIX-WEAK, שורה 1: המוטציה ב-pdf_book_bloc.dart:359 (outline ריק) שוחזרה. עם הבדיקה הישנה 80 עברו ו-0 נכשלו. עם החדשה 79 עברו, 1 נכשלה, והיא הבדיקה המחוזקת.
‏pdf_book_bloc_test.dart: בבסיס 85421b55e ‏80 עברו ו-0 נכשלו. בענף 80 עברו ו-0 נכשלו.
עמודת "מי משתמש בו היום" תוקנה ב-BODY. הסרגל קורא את tab.outline, ואילו PdfBookLoaded.outline משמש רק בשוויון המצב (‏_outlineNodeSignature). החיזוק עדיין בודק התנהגות אמיתית של ה-bloc. לא נמצאה בדיקה מקבילה.
analyze ו-format נקיים. רק test/ השתנה, ואין חפיפה עם testaudit-openprs. ‏merge-tree מול upstream/dev נקי.
הערה, לא חוסמת: גם ענף copyWith (שורה 335, DocumentReady על מצב שכבר נטען) מעביר את outline, ושום בדיקה לא מכסה את התוכן שלו. מחוץ להיקף השינוי.
