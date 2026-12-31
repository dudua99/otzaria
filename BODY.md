## #8585 — שתי התקיעות שבדוח כבר תוקנו ב-dev

הדוח נשלח מגרסה 0.9.98+99803, שנבנתה מ-4630305394 (0.9.98.3, 2.11.2026). שתי התקיעות שבו תוקנו אחר כך ב-dev:

1. **32.4 שניות ב-`SeforimRepository.backfillMissingLineRefIndexes`** — בגרסת המדווח `UserBooksDatabaseHolder._initialize` הריץ את הסריקה המלאה של טבלת `line` ב-isolate של ה-UI. ב-a2b635ccd5 (PR #5392) היא עברה ל-`MyDatabase.openWritableInBackground(prepare:)`, כלומר ל-isolate ברקע. זה הקורא היחיד של הפונקציה, ו-`main.dart` לא פותח את `user_books.db` לפני `runApp`.
2. **18.7 שניות ב-`ReferenceBooksCache._loadInternal` ← `BookTitleIndex.installTitles` ← `bookNameMatchForm`** — בגרסת המדווח `installTitles` חישב את צורת ההתאמה ואת הטוקנים של כל הכותרות בבלוק סינכרוני אחד. ב-5912ae63f4 (PR #5297) החישוב עבר ללולאת הטעינה, שמשחררת את ה-event loop כל 1,000 כותרות, ו-`installTitles` מקבל את התוצאות מוכנות.

## מדידות על dev aa70ad07f

| מה | dev | כמו בגרסת המדווח |
|---|---|---|
| פתיחת user_books.db עם 1,000,000 שורות ואינדקס ישן: הפער הגדול ב-UI | 17.3ms (הבנייה עצמה 7.6 שנ' ברקע) | כל 7.6 השניות על ה-UI |
| אותו דבר ב-25% CPU | 196ms (הבנייה 83 שנ' ברקע) | כל 83 השניות על ה-UI |
| `warmUp` עם 8,372 כותרות v44 + 7,000 ספרים אישיים: הפער הגדול ב-UI | 22-23ms | 83-91ms |
| הבלוק הסינכרוני הגדול ב-`warmUp` | 13.8ms (1,000 כותרות) | — |

ב-cgroup של 25% CPU גם לולאה ריקה מגיעה לפער של 83ms בגלל ה-throttle, ולכן שם הפערים (~90-200ms) אינם מדד לקוד. 18.7 השניות בדוח נמדדו בעומס מערכת של 93% ובזיכרון פנוי נמוך.

## בדיקות
- `test/find_ref/reference_books_cache_install_titles_yield_test.dart` + `test/data_providers/user_books_database_holder_test.dart` על dev aa70ad07f: 22 עברו, 0 נכשלו.

<!-- SUITE -->

אין שינוי קוד. אפשר לסגור את #8585 כ"תוקן" (a2b635ccd5, 5912ae63f4).
