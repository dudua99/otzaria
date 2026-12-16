READY
QA חדש לענף test/audit-pdf-book-ta7-9, ראש 9558bcf5a (קומיט אחד, רק test/pdf_book/pdf_scrollbar_test.dart, 49 שורות נמחקו). מחליף את ה-NOT READY הקודם (שהתייחס לענף הריק).
כותרת PR: בדיקות pdf_scrollbar: הסרת בדיקות כפולות
1. שלוש ההסרות: הגוף של כל בדיקה שהוסרה זהה אות באות לבדיקה בלולאת "PdfScrollbar - כל הכיוונים" (right/left עם PdfViewerController, bottom עם _UnreadyController + pump). אין בהן תגי issue.
2. מוטציות (בעותק עבודה, הקובץ החדש):
   - מחיקת `if (!isReady) return` (שורה 202) + catch→rethrow (206): 10 בדיקות נכשלות, כולל "כיוון right/left לא קורס" (המקבילות להסרות 1–2).
   - רק catch→rethrow: נכשלות "כיוון bottom/left/right/top עם _UnreadyController לא קורס" + race-condition אנכי (המקבילה להסרה 3).
3. משתמשים בייצור: pdf_book_screen.dart:5004, book_preview_panel.dart:1053 — נכון.
4. test/pdf_book כולה, Flutter 3.50.1, -j 4: base upstream/dev 161265224 — 1274/0; הענף (בסיס 7ebeda0f2) — 1272/0. ההפרש: 3 הוסרו, ו-dev מחק בינתיים בנצ'מרק אחד (1275→1274). merge-tree מול dev נקי.
5. כיסוי pdf_scrollbar_test: 913 שורות lib בבסיס ו-913 בענף; ההבדלים רק הזזות שורה בקבצי lib שהשתנו ב-dev (main.dart, talmud_daf_view.dart). pdf_scrollbar.dart — זהה.
6. dart analyze נקי; dart format --set-exit-if-changed נקי. הקובץ אינו ברשימת קבצי PR פתוחים.
לא נוספו קומיטים לענף. BODY.md: גוף ה-PR עם שורת בדיקה חוזרת מול dev העדכני.
