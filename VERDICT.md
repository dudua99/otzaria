READY
QA בלתי תלוי (T1, 29.12) של prbody/ta9e-g-fix — ענף test/audit-ta9e @ 10270bf2c (קומיט אחד של T3 על upstream/dev 113769dc5). אין קומיטי תיקון.
כותרת הקטע: בדיקות ספקי נתונים: חיזוק בדיקת חלון הקישורים הנכנסים בלי LINKER
1. החיזוק: «הקישורים הנכנסים לחלון נקראים לפי סוג במסד הרשמי, בלי LINKER» (:387) — בקלט של dev אין קישור LINKER, והבדיקה בודקת רק תוכנית שאילתה; התוספת מכניסה קישור LINKER נכנס לשורה שבחלון ובודקת שהחלון מחזיר בדיוק את כל הקישורים הנכנסים חוץ ממנו, עם LinkTypes.inverseQueryTypes — אותם סוגים שהקוד מעביר (database_library_provider.dart:555 → :585).
2. המוטציה שוחזרה ב-worktree נפרד: [...types, 'LINKER'] ב-wct.name IN (...) של officialInverseWindowLinksSql (database_library_provider.dart:447) — הקובץ מ-dev (עותק לצד הענף) עובר כולו, בענף נכשלת רק הבדיקה החזקה (45 עברו, 1 נכשלה בשני הקבצים יחד). הקוד שוחזר.
3. "מי משתמש היום" נכון: officialInverseWindowLinksSql נקראת ב-lib רק מ-:585 (git grep).
4. ספירות: test/data_providers בסיס 113769dc5 ‏628/0 נכשלו/2 דולגו = ענף 628/0/2. כיסוי: 10497 = 10497; database_library_provider.dart ‏1536 = 1536; link_types.dart ‏21 = 21.
5. analyze/format נקיים; רק test/ (+31); merge-tree מול upstream/dev 4cadac8d8 נקי; אף אחד מ-58 ה-PR הפתוחים (ראשים נמשכו 29.12 07:00Z) לא נוגע בקובץ; אין שורות שהוסרו.
BODY.md ללא שינוי מ-prbody/ta9e-g-fix (הטענות בו נבדקו ונכונות).
