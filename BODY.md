בדיקות migration (קבצים ברמה העליונה): הסרת כפילות ושתי בדיקות ללא הצהרות

## מה נבדק
`test/migration/*.dart` — 19 קבצים (הקובץ commentators_for_reference_test.dart דולג: נמצא ב-PR פתוח). 3 מקרים לא-KEEP, כל השאר KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 909b01090 | seforim_repository_toc_cache_test.dart:439 — טוקן יחיד מחזיר entry ברמה 1 בלבד | `SeforimRepository.getTocEntriesForReference` — מחפש הפניות מ-find_ref | אותו ספר, אותו `queryTokens: ['א']` ואותן שלוש הצהרות (אורך 1, level 1, reference) | seforim_repository_toc_cache_test.dart:162 "סינון רמה רדודה — level 1 ניצח את level 2" | הסרה |
| 2 | 981feb356 | generator_create_and_process_book_test.dart:73 — 1. הכנסה ראשונה של ספר עם שורה לפני h1 לא קורסת | `DatabaseGenerator.createAndProcessBook` — 3 קריאות ב-lib | אין בה אף `expect` (רק `await`); אותה קריאה על אותו קלט היא הצעד הראשון של הבדיקה הבאה, וקריסה היתה מפילה גם אותה | generator_create_and_process_book_test.dart:~227 "2. קריאה שנייה מפיקה רק עודכן ספר" | הסרה |
| 3 | 4827d7cc9 | rebuild_line_toc_test.dart:100 — 1. ספר עם שורה ריקה לפני h1 — rebuildLineTocForBook לא קורס | `SeforimRepository.rebuildLineTocForBook` — 2 קריאות ב-lib | אין `expect`; אותה שרשרת קריאות על אותה צורת נתונים נבדקת עם הצהרות; ב-lib אין טיפול מיוחד בשורה ריקה | rebuild_line_toc_test.dart:~101 "2. שורות לפני heading ראשון לא נמצאות ב-line_toc" | הסרה |

## בדיקות
- `test/migration/*.dart`: בסיס 199 עברו / 0 נכשלו; ענף 196 / 0 / 0 — ההפרש 3 = המקרים שהוסרו.
- כיסוי: אף שורה מכוסה בבסיס שאינה מכוסה בענף.
- analyze נקי, format נקי, ה-diff רק test/.

<!-- SUITE -->
