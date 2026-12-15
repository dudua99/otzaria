## מה השתנה

בקובץ `test/tools/calendar/helpers/zmanim_time_format_test.dart` חוזקה בדיקה אחת. לא נוספו ולא הוסרו בדיקות, ולא שונה שום קובץ מחוץ ל-`test/`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 5fe5081f7 | `zmanim_time_format_test.dart:91` (לשעבר "Hebrew night label can be formatted independently", עכשיו "Hebrew night label names the night, the Hebrew day and the time") | `formatHebrewNightLabel` ב-`lib/tools/calendar/helpers/zmanim_time_format.dart`. הקורא היחיד: `zmanim_helpers.dart:254` (התווית "ליל … לחודש" בתצוגת הזמנים של לוח השנה) | הבדיקה בדקה רק `contains('לחודש')`, ורק עם `advanceToNextDay: false`. לכן היא לא הייתה נכשלת אם שם הלילה, היום בחודש, השעה או הקידום ליום הבא אחרי השקיעה היו שגויים | אין. אף בדיקה אחרת לא קוראת ל-`formatHebrewNightLabel` | חוזקה: נבדקת המחרוזת המלאה, גם עם `advanceToNextDay: false` ("ליל ראשון ט״ו לחודש 20:15:") וגם עם `true` ("ליל שני ט״ז לחודש 20:15:"). מוטציות: (א) הסרת `if (advanceToNextDay) jewishDate.forward();`, (ב) השמטת השעה מהתווית, (ג) שם לילה ריק. בכל אחת הבדיקה הישנה עוברת והחדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- כל 9 הקבצים ב-`test/tools/calendar/helpers/`: לפני (`dev`) 145 עברו, 0 נכשלו. אחרי (הענף) 145 עברו, 0 נכשלו. גם על `dev` העדכני: 145 עברו, 0 נכשלו.
- הבדיקה החדשה נכשלת בכל אחת משלוש המוטציות שלמעלה. הבדיקה הישנה עברה בכולן.
- כיסוי (`flutter test --coverage` על הקובץ, לפני ואחרי): אף שורה לא איבדה כיסוי. בענף מכוסה שורה אחת נוספת, הקידום ליום הבא (`jewishDate.forward()`).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים. השינוי מול `dev` כולל רק את הקובץ הזה.

<!-- SUITE -->
