READY
QA עצמאי ל-ta2-5 לפי סעיף 4 ב-notes/testaudit.md. ענף test/audit-plugins-models-ta2-5, ראש 5b7c7f7eb. לא נדחפו קומיטים, כי לא נדרש תיקון.
כותרת PR: בדיקות plugins/models: חיזוק בדיקות חלשות
4 שורות FIX-WEAK, ו-3 מוטציות שוחזרו. בכל אחת הבדיקה הישנה (מ-merge-base 04dd3bb51) עוברת והחדשה נכשלת:
- keyOf עם source 'library' קבוע: ישנה 8/8, חדשה 7 עוברות ו-1 נכשלת.
- allowlist מחזירה 'x' בשורות 191–193: ישנה 21/21, חדשה 20 עוברות ו-1 נכשלת.
- loopback מחזירה 'x' (שורות 92 ו-96): ישנה 21/21, חדשה 18 עוברות ו-3 נכשלות. זה מכסה את שורות 3 ו-4.
אין שורות REMOVE.
העמודות נכונות: ל-PluginBookIdentity.keyOf אין קורא ב-lib (קוד מת, כמו שכתוב), ויש לו 2 שימושים ב-external_catalog_repository_test. ‏resolver:74/78 אומת.
שונה רק test/. הקבצים לא מופיעים ב-testaudit-openprs.txt, ואין בהם תגיות issue.
ספירות test/plugins/models/: בענף 211/0, ב-dev 8e7cad385 ‏211/0.
analyze ו-format נקיים. merge-tree מול dev נקי, ואף אחד מ-59 ה-PR הפתוחים לא נוגע בקבצים.
אין צורך בבדיקה ויזואלית.
