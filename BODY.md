בדיקות data: הסרת כפילויות ב-book_locator_test

## מה נבדק
`test/data/*.dart` (4 קבצים: book_identity, book_locator, db_capabilities, my_database_official_capabilities). 2 מקרים לא-KEEP, שניהם כפילויות; כל השאר KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 0aed8f345 | book_locator_test.dart:412 — locateBook מוצא ספר ב-DB | `BookLocator.locateBook` — 3 קריאות ב-lib: personal_notes_repository, page_shape_screen, reader_shamor_zachor_actions | מצהירה רק `isNotNull` על אותו נתיב שבדיקה מקבילה מצהירה עליו במלואו | book_locator_test.dart:93 "מאתר ספר ב-seforim DB לפי categoryId" (storage, כותרת, repository) | הסרה |
| 2 | 0aed8f345 | book_locator_test.dart:420 — locateBook מחזיר null לספר לא קיים | כנ"ל | אותה תוצאה (null) שמתקבלת בשתי בדיקות אחרות | book_locator_test.dart:183 "ספר שלא קיים בשום DB"; שורה ~261 "categoryId:22 → null" | הסרה |

## בדיקות
- `test/data/*.dart`: בסיס 54 עברו / 0 נכשלו; ענף 52 / 0 / 0 — ההפרש 2 = המקרים שהוסרו.
- כיסוי lib/data/book_locator.dart (flutter test --coverage על test/data/*.dart): בסיס 60/114, ענף 60/114.
- מוטציות: (1) הענף של categoryId לעולם לא מוצא ספר, והבדיקה בשורה 93 נכשלת (יחד עם 3 נוספות). (2) ספר שלא נמצא מחזיר מיקום שאינו null, והבדיקה בשורה 183 נכשלת יחד עם 2 בדיקות של קובצי ספרים. כלומר הבדיקות שנשארו תופסות את מה שהבדיקות שהוסרו בדקו.
- analyze נקי, format נקי, ה-diff רק test/.

<!-- SUITE -->
