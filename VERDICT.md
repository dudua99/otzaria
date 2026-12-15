READY
QA לפי סעיף 4 ב-testaudit.md ל-prbody/ta7-13-fix. ענף test/audit-pdf-book-ta7-13, ראש aae8939b2. לא הוספתי קומיטים.
כותרת PR: בדיקות pdf_book: הסרת כפולות ובדיקות שלא בודקות דבר
כל 4 ההסרות נבדקו:
1. "קישור בטווח נכלל": "הסינון לפי שם הספר" ו-"תרגום נכלל" מכסים את אותו מסלול (index1 12 בתוך 10–20, hasLength(1)). מוטציה: קישור בתוך הטווח שאינו בקצה לא נכלל. 5 מהבדיקות שנשארו נכשלות.
2. "toJson כשה-controller לא מוכן": "toJson מכיל את המפתחות הנדרשים" עובר באותו מסלול (בקר לא מחובר, _persistedPageNumber) ובודק pageNumber=3. מוטציה: pageNumber+1. 2 נכשלות.
3. "ברירת המחדל יציבה": key() ו-key(types: const {}) הם אותו קלט (ברירת המחדל של העזר היא const {}), כלומר בדיקה שלא בודקת דבר.
4. "אותם קלטים מחזירים אותו מפתח": רק דטרמיניזם, ובדיקות הסדר כבר מכסות אותו. מוטציה: חותמת זמן במפתח. 4 נכשלות.
עמודת "מי משתמש היום" אומתה: pdfScopedCommentaryLinks ו-pdfVisibleContentCacheKey נמצאים ב-pdf_commentary_panel.dart, ו-toJson ב-lib/tabs/models/pdf_tab.dart.
השינוי הוא רק ב-test/ (20 שורות נמחקו). אף קובץ מ-testaudit-openprs.txt לא נגע. לא הוסרו תגיות issue.
ספירות: ארבעת הקבצים, 60 בענף מול 64 ב-dev. כל test/pdf_book: ‏1275/0 בענף, 1279/0 ב-dev (8e7cad385).
analyze ו-format נקיים. merge-tree מול dev נקי. מול 89 PR פתוחים אין התנגשות חדשה.
בדיקה חזותית: לא נדרשת.
