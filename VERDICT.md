READY
QA בלתי תלוי ל-feat/companion-urim-tumim-6675 (מיזוג dev, PR #6691). ראש הענף: e0b8e10ae24268911e53afe302aa6fe98312ba0d — לא נדחפו קומיטים חדשים (לא נדרש תיקון).
כותרת PR: ללא שינוי (נושא קומיט התיקון המקורי). Closes #6675 (האיסיו פתוח; PR 6691 פתוח, לא טיוטה).
upstream/dev (fe27a1750) כלול בענף; ההבדל מול dev: 6 שורות ב-companion_books.dart + 35 בבדיקה בלבד. הקומיט של Y-PLONI (6159405dd) כבר נמצא ב-dev כ-e432312ef, ולכן אינו מופיע בהבדל — תקין.
פתרון ההתנגשות נבדק שורה-שורה: שני הזוגות ב-kCompanionBookTitles, תוויות לשני הצדדים ב-_kCompanionBookLabels, הכיוון ההפוך נגזר אוטומטית ב-_kPartnerBookTitles, ולא נוספו ל-_kHeadingSyncedTitles (עוקבים לפי קישורי בסיס) — בדיוק לפי notes/6691m.md. אין הגדרה חדשה (key-show-companion-book קיים).
הוכחת כישלון על dev: companion_books_test על dev עם קובץ הבדיקה של הענף — 25 עברו, 1 נכשלה (companionTitleOf החזיר null לאורים); בענף 26 עברו.
סט קשור (test/text_book/companion, test/tabs, וכל 19 קובצי הבדיקה שמזכירים companion): ענף 1,398 עברו / 2 דולגו / 0 נכשלו; dev 1,397 / 2 / 1 (רק בדיקת #6675).
dart analyze ו-dart format על שני הקבצים — נקי; ui_lint — פלט זהה בענף וב-dev (אין הפרות חדשות).
התנגשויות: merge-tree מול dev נקי; מול 71 PR פתוחים — אין התנגשות חדשה לעומת dev.
BODY.md: גוף ה-PR של המפיק, בתוספת שורת הסט הקשור בפרק הבדיקות. הצילומים (בניית Linux אמיתית) כבר קיימים בגוף.
בדיקה חזותית מקומית: לא נדרשת מעבר לצילומים הקיימים (שינוי נתונים בלבד).
Flutter 3.50.1.
