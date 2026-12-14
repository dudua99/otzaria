READY
QA ל-ta10-1 (לפי notes/testaudit.md סעיף 4). ענף: test/audit-tabs-models-ta10-1, ראש 82a37d78e (קומיט QA חדש מעל dbfa72421, דחיפה רגילה, בלי force).
כותרת PR: בדיקות tabs/models: חיזוק בדיקה חלשה
ממצא: ההסרה ב-dbfa72421 הפרה את כלל "שם מול קלט": שם הבדיקה מבטיח fallback של fileType ריק, וה-fallback קיים ב-lib (books.dart:593 `fileType ?? fallbackFileType`) — לכן FIX-WEAK ולא REMOVE-DUP.
הוכחה: מוטציה `fileType ?? fallbackFileType` → `fileType` — על הענף כפי שהיה (בלי הבדיקה) 641 בדיקות רלוונטיות עוברות, כלומר שום בדיקה לא שמרה על ה-fallback. הבדיקה החדשה (קלט `fileType: null`) נכשלת במוטציה; הבדיקה מ-dev עוברת בה.
תיקון: 82a37d78e מחזיר את הבדיקה עם קלט null מפורש. השינוי הנטו: חיזוק בדיקה אחת + שורה ריקה ב-imports מ-dart format.
בדיקות: test/tabs/models/ base 278 / branch 278, 0 נכשלות. analyze/format נקיים. merge-tree מול dev נקי. רק test/ השתנה.
לרכז: בהיסטוריה יש הסרה ואחריה החזרה — כדאי squash merge. BODY.md עודכן (פסק דין FIX-WEAK במקום REMOVE-DUP).
