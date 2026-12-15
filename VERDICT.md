READY
QA עצמאי של ta13-6 (notes/testaudit.md סעיף 4). לא נדרשו קומיטים חדשים.
ענף: test/audit-indexing-ta13-6 — ראש f2ec1ee42 (ללא שינוי).
כותרת PR: בדיקות indexing: הסרת 2 בדיקות כפולות
הסרה 1 (whenIdle בזמן preflight): כפולה של "פינוי רקע ממתין לריצה בהכנה" — `_runStarted()` סינכרוני לפני ה-preflight, אותו מסלול. מוטציה whenIdle מיידי → ‎+4 -3 בקובץ.
הסרה 2 (takeReady null כשהחילוץ רץ): כפולה של "takeReady מחזיר את המוכנים בסדר התור". מוטציה הסרת `!slot.isReady` → ‎+20 -1; מוטציה readyCount סופר הכול → ‎+20 -1.
תיקון ב-BODY: המפיק כתב שמוטציה 2 מפילה "‎:179 ועוד 4 בדיקות" — בפועל נכשלת בדיקה אחת (‎:179). תוקן ב-BODY.md.
"מי משתמש היום": אומת ב-git grep (backup_service.dart:805, library_package_importer.dart:31; ה-prefetcher נוצר רק ב-indexing_repository.dart).
בדיקות test/indexing: בסיס 540/0 נכשלו, ענף 538/0 נכשלו. שני הקבצים: 30 מול 28.
כיסוי מול בסיס הענף (04dd3bb51): 0 שורות lib איבדו כיסוי. (מול upstream/dev העדכני יש הבדל בשורה אחת ב-talmud_daf_view.dart — נובע מכך ש-dev התקדם, הקובץ שונה ב-lib, לא מההסרות.)
רק test/ השתנה; הקבצים אינם ב-testaudit-openprs.txt; אין תגיות issue בבדיקות שהוסרו.
analyze/format נקיים.
קונפליקטים: merge-tree מול upstream/dev (1b20b6096) נקי; אף אחד מ-81 ה-PRs הפתוחים לא נוגע בשני הקבצים.
בדיקה ויזואלית: לא רלוונטית.
