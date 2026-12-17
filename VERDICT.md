READY
שים לב: הקובץ ברשימת הקבצים שנחסמו ב-14.12 בגלל PR #7262. ה-PR הזה נסגר בינתיים (search API). אף אחד מ-71 ה-PRs הפתוחים כרגע לא נוגע בקובץ: הראשים שלהם נמשכו וה-diffs נבדקו. לכן הקובץ נבדק עכשיו. אם המתאם מעדיף להמתין לעדכון הרשימה, אפשר לדחות.
ענף test/audit-pdf-book-ta7-21, ראש de160a268 (בסיס upstream/dev 48208cfd8). השינוי רק ב-test/pdf_book/pdf_book_screen_test.dart, ‎229-.
כותרת PR: בדיקות pdf_book: הסרת בדיקות כפולות של כללי התפריט ותפריט הקישורים
הוסרו 16 (כולן כפילויות): 11 בדיקות עטיפה שהוגדרו בקובץ הבדיקה סביב כללים משותפים שכבר נבדקים ב-commentators_context_menu_test וב-combined_book_screen_test, ו-5 בדיקות של פריט הקישורים שכבר מכוסות בתיאור התפריט המלא ב-pdf_context_menu_pin_test. חוזקו 0.
הוכחת הסרה: 9 מוטציות ב-commentators_menu.dart וב-pdf_context_menu_builders.dart, וכל אחת מהן נתפסת על ידי בדיקה שנשארה.
test/pdf_book: בבסיס 1275/0, בענף 1259/0. כיסוי: אף שורה לא אבדה. analyze ו-format נקיים.
קוד מת לדיווח: resolveReadyPdfPageNumber, בלי קורא ב-lib.
