READY
QA בלתי תלוי (T2, 28.12) של prbody/ta1e-g-fix — ענף test/audit-ta1e @ 0174a532e (קומיט אחד של T3 על upstream/dev 0f9235cde). אין קומיטי תיקון.
כותרת הקטע: בדיקות צורת הדף: איחוד שתי בדיקות זהות של תפריט הטקסט הראשי
1. איחוד: הבדיקה המאוחדת היא על-קבוצה של שתיהן — אותו ספר (id 7), אותם שני מפרשים, כל 26 השורות של העותק שהוסר (עם האייקונים והטיפים). withIcons משנה רק את תיאור התפריט בבדיקה (describeContextMenu), לא את מסלול הקוד — לא אבד מסלול.
2. המוטציה שוחזרה ב-worktree נפרד: commentators_menu.dart:157 ‏take(1) — על הקובץ מ-dev רק «main text of an official book with commentators» נכשלת; בענף הבדיקה המאוחדת נכשלת.
3. "מי משתמש היום" נכון: buildCommentatorsContextMenuChildren (commentators_menu.dart:76) ← simple_text_viewer.dart:2883 (מ-_buildCommentatorsMenuItems :2837), combined_book_screen.dart:1705, pdf_book_screen.dart:1232; SimpleTextViewer מ-page_shape_screen.dart:1532 ו-:3384.
4. ספירות: test/text_book/view/page_shape בסיס 0f9235cde ‏395/0/0 → ענף 394/0/0 (‎-1 = האיחוד). כיסוי כל התיקייה 24912 = 24912 שורות, 0 אבדו.
5. analyze/format נקיים; רק test/ (‎+5 −42); merge-tree מול upstream/dev 39ade0388 נקי; אף אחד מ-69 ה-PR הפתוחים (22:00Z) לא נוגע בקובץ; ה-PR-ים שרשומים לו ברשימה הישנה (#6918, #7308) סגורים; אין תגי issue בשורות שהוסרו.
BODY.md ללא שינוי מ-prbody/ta1e-g-fix (כל הטענות בו נבדקו ונכונות).
