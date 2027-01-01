READY
QA עצמאי של prbody/noidx8711-fix (‏#8711). לא נוספו קומיטים. ענף: fix/no-index-without-library-8711 @ efce97b47.
כותרת PR: תיקון issue #8711 — בלי ספרייה אין ריצת אינדוקס ואין הודעת כשל
Fixes #8711. ה-issue פתוח, ואין PR פתוח שמכסה אותו (חיפוש 1.1).
כשל ב-dev: שתי הבדיקות החדשות ב-indexing_repository_test.dart נכשלות על dev ‏b06af8482 ועוברות בענף.
סיבת השורש (e34af2750, ‏#8213) נכונה: hasUnindexedBooks מחזיר true כשהכותב לא נפתח, ובלי seforim.db הוא לא נפתח אף פעם (seforim_backend.dart:1186).
awaitReady (מ-dc121c711) מיותר: hasUnindexedBooks עצמו ממתין ל-_writer ול-indexedBooksReady. ‏git grep: אין שימוש שנשאר בשום מקום (lib, ‏test, ‏integration_test, ‏tool, ‏docs), ואין PR פתוח שקורא לו.
ההסקה "ספרייה ריקה = אין מה לאנדקס" כבר קיימת ב-requiresManualReindex (shouldSkipManualReindexCheck). קריאת ספרייה ריקה בזמן ש-seforim.db תפוס לכתיבה חיצונית: ב-dev הריצה נחסמה בשקט, ובענף מתקבל Complete. הרענון שאחרי השחרור מאנדקס דרך newBooksToIndex.
ספרייה שמותקנת באותה הפעלה: LibrarySetupHost → RefreshLibrary → newBooksToIndex → buildRefreshIndexingPlan. המסלול הזה לא תלוי במצב של IndexingBloc ולא ב-hasUnindexedBooks. פתיחה שנכשלה לא נשמרת במטמון (‏_start מאפס את _opening), ולכן הפתיחה הבאה מצליחה.
נשאר כמו ב-dev: משתמש עם ספרים אישיים בלבד ובלי seforim.db עדיין רואה את ההודעה, כי המנוע לא נפתח בלי seforim.db. זה לא שינוי שהענף הכניס.
מצב אינדקס ידני: lostLibraryIndex לא פותח את המנוע (‏_ready == null → false). חלון משני: CheckIndexStatus בלי awaitReady, וההתנהגות זהה.
עלות: getIndexableBooks נבנית פעם אחת לפני הפתיחה, רשימה בזיכרון בלבד. אין קריאה נוספת ל-DB.
בדיקות קשורות (73 קבצים), ‏-j 1: ענף 2184 עברו ו-2 נכשלו. dev ‏b06af8482: ‏2182 עברו ו-2 נכשלו. אותם 2 כישלונות בשניהם (chmod כ-root ב-library_index_life_test.dart).
‏flutter analyze על כל הפרויקט נקי. ‏dart format על 4 הקבצים נקי. ui_lint: קוד יציאה 0, וה-baseline לא השתנה.
merge-tree מול dev ‏b06af8482 נקי (‏17 קומיטים קדימה, אף אחד מהם לא נוגע בקבצים האלה). מול 67 ה-PR הפתוחים אין קונפליקט חדש. ‏#6283 מתנגש כבר מול dev.
אין הגדרה חדשה ואין שינוי חזותי, ולכן אין צורך בצילומים.
בדיקה מקומית מומלצת (לא נבדקה באפליקציה, כי צריך להוריד ספרייה): התקנה נקייה, הורדת ספרייה מהמסך הריק, ולוודא שהאינדוקס מתחיל בלי הפעלה מחדש.
