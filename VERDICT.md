READY
ענף: test/audit-tzurat-hadaf-ta7-18, ראש 46961e167 (קומיט אחד על upstream/dev a25131627). merge-tree נקי מול dev.
כותרת PR: בדיקות tzurat_hadaf: חיזוק בדיקה חלשה של תקציב העמודים בגלילה הרציפה
חיזוק אחד: talmud_daf_view_test:770. התנאי `budget == 32 || ...` היה ריק מתוכן, כי ב-fixture התקציב תמיד 32 (נבדק ב-probe: perPage=28672, budget=32).
מוטציה: perPage = 6<<20 קבוע ב-talmud_daf_view.dart:372. הקובץ הישן: 41/41 עוברות. החדש: הבדיקה הזו נכשלת.
test/tzurat_hadaf: בבסיס 494/0/8, בענף 494/0/8. הכיסוי זהה (3311 שורות).
הקובץ לא ברשימת ה-PR הפתוחים. analyze ו-format נקיים.
