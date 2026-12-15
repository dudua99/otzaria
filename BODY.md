## מה השתנה

בקובץ `test/user_content_import/user_headings_import_test.dart` הוסרה בדיקה אחת (קריאת קובץ גרסאות) שכלולה במלואה בבדיקה אחרת של אותו פענוח. 271 ← 270 בדיקות בתיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `be7c83f2b` | `test/user_content_import/user_headings_import_test.dart:58` — «קורא ראשי, גרסה ושם» | `UserImportParser.parseVersions` (`lib/user_content_import/services/user_import_parser.dart`) — ייבוא גרסאות של המשתמש | אותם שדות (ראשי, גרסה, שם, עדיפות) נבדקים בבדיקה המקבילה, שמוסיפה עמודת הערות ובודקת גם מקור וקטגוריה | `test/user_content_import/user_import_parser_test.dart:640` «קובץ ישן בלי עמודות מקור — ראשי אישי» | הוסרה. מוטציות: `priority: null` בשורה 238; שינוי שם עמודת העדיפות — הבדיקה הנותרת נכשלת |

## בדיקות

- בסיס (dev ‏`8e7cad385`) מול הענף — הרצת כל התיקייה: 271 עברו ← 270 עברו. (‎-1 = הבדיקה שהוסרה).
- כיסוי (`flutter test --coverage` על התיקייה, בסיס מול ענף): אף שורת קוד ב-`lib/` שהייתה מכוסה בבסיס לא איבדה כיסוי. 
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקבצים ששונו: נקי.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות משיכה פתוחות לא נגע; תגיות issue בבדיקות שהוסרו — אין.

<!-- SUITE -->
