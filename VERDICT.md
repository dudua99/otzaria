READY
QA בלתי תלוי ל-prbody/ta10-7-fix. ענף test/audit-update-sig-ta10-7, ראש 5fe623478 (קומיט אחד, ללא שינוי ב-QA).
כותרת PR: בדיקות update/signature: הסרת כפילות
- הבדיקה שהוסרה ("a deleted SHA256SUMS.asc …") היא בדיוק מעבר אחד בלולאה של "every missing signing asset blocks the update" (אותו קובץ, שורה 182): אותה קריאה ואותה ציפייה (unsigned).
- מוטציה ב-lib: ב-_download, כשחסר SHA256SUMS.asc מוחזרים בייטים ריקים. הבדיקה שנשארה נכשלת (unsigned→badSignature). ה-lib שוחזר.
- "מי משתמש היום" נכון: ReleaseVerifier.verifyFile נקרא ב-lib/update/my_update_widget.dart:1226.
- test/update: בענף 585/5/2, ב-dev 586/5/2. אותם 2 כשלים בשני הצדדים, ותלויים בסביבה (live gpg; תיקייה 0700 כשמריצים כ-root).
- כיסוי של release_verification.dart זהה ב-dev ובענף. היצרן לא הריץ השוואה זו; היא נוספה ב-BODY.
- analyze ו-format נקיים; השינוי רק ב-test/; אין תג issue בבדיקה שהוסרה; הקובץ לא ברשימת הקבצים של PR-ים פתוחים, ואף PR פתוח לא נוגע בו. הערת היצרן ("לא ברשימה — לוודא") אומרת בדיוק שמותר לגעת בקובץ.
- מתמזג נקי מול upstream/dev.
- BODY נכתב מחדש: שורה ומוטציה בטבלה, ספירות וכיסוי.
