## מה השתנה

הסרת כפילות (1). קבצים: test/tools/tikkun_korim/export/tikkun_pdf_bytes_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | tikkun_pdf_bytes_test.dart:248, 'ביטול בזמן כתיבת עמוד מפסיק לפני המשך הציור' | lib/tools/tikkun_korim/export/tikkun_pdf_writer.dart | אותה בדיקת ביטול שנבדקת גם אחרי טעינת הגופנים, עם בדיקת שחרור משאבים | tikkun_pdf_bytes_test.dart:409, 'cancellation after font loading releases every native reference' | הוסרה. מוטציה: כל קריאות throwIfCancelled בוטלו — הבדיקה הנשארת נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 32 → 31.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.

<!-- SUITE -->
