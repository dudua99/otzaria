READY
QA בלתי תלוי (T2, 31.12) של prbody/ta12e-g-fix — ענף test/audit-ta12e @ cae83f2c7 (קומיט אחד של T1 על upstream/dev 7c7efc06c, ‎+26 −12, קובץ אחד). אין קומיטי תיקון.
כותרת הקטע: בדיקות plugins/services: חיזוק בדיקת דחיית קישור סימבולי בהשוואת התקנה לארכיון החנות
1. החיזוק: 'קישור סימבולי בתיקיית ההתקנה → אין סימון' הפכה לקבוצה של שני מקרים (קישור במקום js/app.js — המקרה הקיים; קישור extra.js ליד כל קובצי הארכיון — חדש), ובשניהם גם downloads באורך 1.
2. המוטציה שוחזרה ב-worktree נפרד: plugin_installed_archive_prover.dart:140 ‏`return null;` ← `continue;` — קובץ הבדיקות של dev עובר 8/8; קובץ הענף 8/1 (נכשל רק 'ליד כל קובצי הארכיון': Expected none, Actual verified).
   מוטציה נוספת שלי: :139 ‏followLinks: false ← true — נכשל רק 'במקום קובץ של הארכיון' (הקישור נקרא כקובץ זהה). כלומר לכל אחד משני המקרים ערך משלו.
3. "מי משתמש היום" נכון: PluginInstalledArchiveProver נבנה ב-plugin_updates_cubit.dart:165 ו-prove נקרא ב-:178 (המקום היחיד ב-lib). בדיקה מקבילה: אין (אף קובץ אחר לא יוצר Link מול ה-prover).
4. ספירות: test/plugins/services בסיס 7c7efc06c ‏2471/0/12 → ענף 2472/0/12 (שוחזר בדיוק; +1 = המקרה החדש). כיסוי plugin_installed_archive_prover.dart מהקובץ לבדו: 54 = 54.
5. analyze/format נקיים; רק test/; merge-tree מול upstream/dev 7c7efc06c נקי; אף אחד מ-78 ה-PR הפתוחים (ראשים נמשכו 31.12 ~19:05Z) לא נוגע בקובץ; הקובץ אינו ב-testaudit-openprs; אין שורות עם תג issue שהוסרו.
6. QA.md סעיף 8: לא רלוונטי — שינוי בבדיקות בלבד, אין שינוי התנהגות. אין הגדרה חדשה.
BODY.md ללא שינוי מ-prbody/ta12e-g-fix (כל הטענות בו נבדקו ונכונות).
