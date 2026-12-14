READY
QA בלתי תלוי ל-ta9-2 (notes/testaudit.md סעיף 4). ענף test/audit-data-ta9-2 @ 0aed8f345, מעל upstream/dev aa2dcb38d. לא נדחפו קומיטים חדשים.
כותרת PR: בדיקות data: הסרת כפילויות ב-book_locator_test
REMOVE 1 ("locateBook מוצא ספר ב-DB"): הבדיקה המקבילה בשורה 93 עוברת באותו מסלול (categoryId) ובודקת יותר (storage, כותרת, repository). המוטציה "הענף של categoryId לא מוצא אף ספר" מפילה אותה ו-3 בדיקות נוספות.
REMOVE 2 ("locateBook מחזיר null לספר לא קיים"): המוטציה "ספר שלא נמצא מחזיר BookLocation שאינו null" מפילה את הבדיקה שהוסרה (בקובץ הישן), וגם את שורה 183 ושתי בדיקות של קובצי ספרים בחבילה שנשארה. ההסרה בטוחה.
תיקון בגוף ה-PR: עמודת "מי משתמש היום" אמרה "8 קריאות, העיקרית ב-user_content_importer", וזה לא נכון. יש 3 קריאות ל-BookLocator.locateBook: personal_notes_repository, page_shape_screen ו-reader_shamor_zachor_actions. ב-user_content_importer יש רק פרמטר בשם locateBook שאינו קשור. BODY.md כאן מתוקן.
רק test/data/book_locator_test.dart השתנה. הקובץ לא נמצא ב-testaudit-openprs.txt, ולא היו תגיות או מספרי issue.
בדיקות test/data/*.dart: ענף 52 עברו / 0 / 0. בסיס 54 / 0 / 0.
כיסוי book_locator.dart: 60/114 בשני הצדדים.
dart analyze ו-format נקיים. merge-tree נקי, כי הענף כבר מעל dev.
אין שינוי חזותי.
