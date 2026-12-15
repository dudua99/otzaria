READY
QA בלתי תלוי ל-ta6-9 (notes/testaudit.md סעיף 4). לא נדחפו קומיטים — הענף נשאר כפי שהוא.
ענף: test/audit-search-view-ta6-9 , head 643a03f6b
כותרת PR: בדיקות search/view: חיזוק בדיקת סגנון שם הקודש
- שורת FIX-WEAK היחידה: המוטציה שהוצהרה (replaceHolyNames בלי style) חוזרה — הבדיקה הישנה מ-dev עוברת (+2), החדשה נכשלת. הציפייה מילולית ("ויאמר ה' אל משה") בסגנון שאינו ברירת המחדל (hehApostrophe), ולכן לא מחושבת מאותו קוד.
- "מי משתמש היום": אומת — text_book_search_screen.dart:1064/1076, pdf_search_screen.dart:1552/1721.
- רק test/ שונה (קובץ אחד); לא ב-testaudit-openprs.txt ואף PR פתוח לא נוגע בו; אין תגיות issue בבדיקה.
- test/search/view: בסיס (upstream/dev 1b20b6096) 2/0/0, ענף 2/0/0; test/search על הענף 1615/0/4 — זהה לטענה.
- dart analyze + dart format נקיים; merge-tree מול upstream/dev נקי.
- אין שינוי חזותי; אין צורך בבדיקה מקומית.
