READY
ענף test/audit-indexing-bloc-ta13-22, ראש 46eb384a1 (בסיס upstream/dev b038fc184)
כותרת PR: בדיקות indexing/bloc: בדיקת אזהרת הכונן מריצה ישנה בודקת את זיהוי הריצה
ספירות: חוזקה 1, הוסרו 0. test/indexing/bloc: 81/0 בבסיס ובענף; כיסוי: 0 שורות אבדו.
נקראו במלואם ונשארו: find_ref_personal_books_refresh_test (13), find_ref_visibility_test (17), ושאר indexing_bloc_test (75 בדיקות).
להחלטת המתאם: PR #6283 הפתוח מוסיף שורה אחת ל-indexing_bloc_test.dart, והקובץ חסר ב-notes/testaudit-openprs.txt (כמו indexing_repository_test של ta13-2). git merge-tree: אין קונפליקט חדש מול #6283 (רשימת הקונפליקטים של #6283 זהה מול dev ומול הענף). שאר ה-PRs הפתוחים לא נוגעים בקובץ.
פער כיסוי (לא שונה): התנאי `book.source.isOfficial` ב-find_ref_visibility.dart:28 (ספר אישי מוסתר לא מסתיר מפרש רשמי באותו שם) — מחיקתו לא מפילה אף בדיקה ב-find_ref_visibility_test.
