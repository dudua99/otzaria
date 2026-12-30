NOT READY
ENGINE: Otzaria/SeforimSearchEngine v0.3.5 (pin של dev) — otzaria/lib/async_search.dart:793-795: סגירת writer ב-worker היא w.close() ולא closeAndWait, ולכן פתיחה מחדש של אינדקס המשתמש (SeforimBackend startMerge, ‏lib/search/seforim/seforim_backend.dart:1573-1588) בזמן שה-merges של ה-writer עוד רצים משאירה קובצי מקטע יתומים (.store/.fast) שאינם ב-meta.json ולא ב-.managed.json, ושום דבר לא מוחק אותם לעולם. מתוקן ב-master של המנוע ב-007abe70 ("Closing an index waits for the merges its closed writers left", 27.12), שעוד לא נכנס ל-dev. יתומים שכבר נוצרו לא נמחקים גם ב-master (נבדק).

מדידה (בלי ניחוש, פירוט ב-TABLE.tsv וב-BODY.md):
- מסמכי PDF אישיים, אותו קורפוס בשני המנועים: 3,000 עמודים 15.18MB (ישן) מול 15.47MB (חדש, +1.9%); ‏10,000 עמודים 47.29MB מול 47.98MB (+1.4%). היחס יציב — המנוע החדש אינו גדול יותר במצב יציב.
- אינדקס הספרייה v41: ישן 2.48GB, חדש 1.85GB (קטן ב-25%); שיא בדיסק בזמן הבנייה 5.03GB.
- הבאג: 10,000 עמודים עם הרבה commits ופתיחה מחדש לפני סוף ה-merges של ה-writer = ‏98.15MB במקום 47.98MB (פי 2), ‏4 קבצים יתומים 50.2MB. האפליקציה מגינה רק דקה אחת (_filesSettled, ‏seforim_backend.dart:1602); מהירות merge נמדדה ~40MB/s, כך שבאינדקס של כמה GB (כמו אצל המדווח) ה-merges נמשכים יותר מדקה והיתומים נשארים ומצטברים בכל ריצה. זה מתאים ל-"8GB → 11GB ועוד ממשיך לגדול".
- עם closeAndWait במקום close (שינוי מקומי בחבילה) או עם master של המנוע: 0 יתומים (2 ריצות כל אחד).

מה נדרש: (1) להצמיד את otzaria_search ל-commit של המנוע שכולל 007abe70 (העדכון עצמו אינו בתחום שלי); (2) ניקוי חד-פעמי של קבצים יתומים שכבר נוצרו (במנוע: GC בפתיחה של קובצי מקטע שאינם ב-meta.json ולא ב-.managed.json) — אחרת משתמשים שכבר נפגעו נשארים עם הנפח העודף.

בנוסף, ענף קטן ומוכן באפליקציה (Refs #8533, לא Fixes): fix/index-size-8533 @ 0fd39578d — האינדקס הישן נמחק, אבל קובצי סדר הספרים שלו (otzaria_book_order.json ‏543,320 בתים, otzaria_book_numbers.json, otzaria_book_order.lock) נשארים. כותרת PR: "תיקון issue #8533 — מחיקת קובצי סדר הספרים של האינדקס הישן". בדיקות test/search/seforim/: ענף 161 עברו / 1 דילוג / 2 נכשלו; בסיס dev ‏160 / 1 / 2 — אותן 2 נכשלות קיימות גם ב-dev (library_index_life_test). התנגשויות: רק #8445 נוגע בקובץ, ללא התנגשות. dart analyze ו-dart format נקיים. אין שינוי חזותי.
