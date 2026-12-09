READY
QA בלתי תלוי ל-prbody/6877v2-fix (סבב הסקירה של palmoni5 על #6915). ענף feat/find-ref-death-year-order-6877, ראש 2f3c376b2, ללא קומיטים נוספים מה-QA.
כותרת PR ללא שינוי: "תיקון issue #6877 — באיתור, מפרשים מאותו דור לפי שנת פטירת המחבר". Closes #6877.
שתי הבקשות של הסקירה טופלו:
(1) catalogAuthorYears מפענחת ב-isolate ומחזירה רק שם→שנה. החבילה לא נשמרת ב-_loading, וחבילה שכבר טעונה משמשת כמות שהיא. knownDeathYear היא static, ולכן ה-closure נשלח ל-compute.
(2) prewarmDeathYears נקראת ב-initState של הדיאלוג, ולא בעליית האפליקציה. בלי דירוג מחדש, כפי שהוסבר בגוף.
_commonDeathYear שקולה ל-deathYearForBook הקודמת: גם שם וגם ביוגרפיה בלי שנה מחזירים null. אין הגדרה חדשה.
בדיקת כשל: 2 הבדיקות של e7dcc4fd6 נכשלות על b1db2bb6e. נבדק בפועל: "the years by book id do not keep the biographies bundle" ו"פתיחת הדיאלוג מתחילה לטעון...".
test/find_ref + test/book_common + test/tools + text_reader_responsive:
  ענף: 3591 עברו, 25 דולגו, 0 נכשלו.
  b1db2bb6e: 3586 עברו, 25 דולגו, 0 נכשלו.
  זהה לדיווח של המפיק.
flutter analyze (כל הפרויקט): אין בעיות. dart format נקי ב-11 הקבצים.
השינוי ב-find_ref_dialog_view_test (binding =) הוא עיצוב בלבד: הקובץ ב-dev לא עבר format.
merge-tree מול upstream/dev (34fbed7eb) נקי. מול 21 ה-PR הלא ממוזגים שמבוססים על dev מאז 20.11 אין קונפליקט חדש (api.github.com חסום, ולכן לא נבדקה רשימה רשמית של PR פתוחים).
צילומים: הסדר הנראה לא השתנה בסבב הזה, ולכן אין צורך בצילומים חדשים.
פעולה לבעלים: לעדכן את גוף ה-PR מ-BODY.md ולבקש מ-palmoni5 סקירה חוזרת.
