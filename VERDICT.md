READY
QA של ta7-19 (T3). ענף test/audit-printing-shaped-text-ta7-19 @ 9deaaeaaa, בלי שינוי, לא נוספו קומיטים.
כותרת PR: בדיקות printing/shaped_text: חיזוק בדיקה חלשה של פריסת טקסט מעוצב על כמה עמודים
המוטציה מהטבלה שוחזרה: ב-restoreContext, startLine = endLine + (endLine > 0 ? 1 : 0).
- הבדיקה הישנה (dev) עוברת.
- הבדיקה החדשה נכשלת: הגובה שצויר הוא 1317.6, במקום 1360.8.
- כל test/printing (450 בדיקות) עובר עם המוטציה. כלומר אין בדיקה אחרת שתופסת את זה, כמו שכתוב ב-BODY.
test/printing/shaped_text/: בבסיס 45/0, בענף 45/0. המספרים זהים לאלה שב-BODY.
dart analyze ו-dart format נקיים. רק test/ השתנה (קובץ אחד). הקובץ אינו ברשימת ה-PR-ים הפתוחים. merge-tree מול dev נקי.
העמודה "מי משתמש בזה היום" אומתה ב-git grep: ShapedText נוצר ב-printing_screen.dart וב-calendar_print_helpers.dart.
BODY.md: גוף ה-PR של המתקן, בלי שינוי.
