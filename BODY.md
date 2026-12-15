## מה השתנה

חיזוק בדיקה חלשה (1). קבצים: test/tools/calendar/helpers/zmanim_time_format_test.dart.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | test/tools/calendar/helpers/zmanim_time_format_test.dart, 'Hebrew night label can be formatted independently' | lib/tools/calendar/helpers/zmanim_time_format.dart — משמש את תצוגות הזמנים בלוח השנה | הבדיקה רק וידאה שהטקסט מכיל 'לחודש', ולכן לא זיהתה אם ליל המעבר ליום הבא חושב נכון | בדיקות 'Hebrew …' הסמוכות באותו קובץ בודקות פורמטים אחרים | חוזקה: נבדקים כעת המחרוזות המלאות עם advance=false ו-advance=true. מוטציה: הסרת `jewishDate.forward()` — הבדיקה הישנה עוברת, החדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 5 → 5.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.

<!-- SUITE -->
