<!-- QA 7735: NOT READY — לא לפתוח PR מהענף fix/economy-indexing-toggle-7735 במצבו הנוכחי. הנימוקים המלאים ב-VERDICT.md. -->
## מה נבדק
הענף fix/economy-indexing-toggle-7735 (ראש 60aa007a9) מוסיף listener שמעביר כל שינוי של `indexingResourceMode` ל-`SetEconomyIndexing` מיד, כשאינדוקס רץ.

## ממצאים
- גם ב-dev הבחירה חלה על הריצה הנוכחית. `_applyResourcePolicy` מחילה אותה לפני כל ספר ולפני כל אצווה.
- הלחצן עדיין לא נראה לחוץ בזמן ההחלפה. הסיבה: `_onSetEconomyIndexing` פולטת את המצב רק אחרי ה-commit וההמתנה למיזוגים במנוע.
- החלפה מיידית יכולה לחתום ספר חלקי באמצע אינדוקס. אם התהליך מת לפני שהספר נגמר, הספר החלקי ייחשב "מאונדקס" (ראו את ההערה ב-indexing_repository.dart ליד `_discardPartialBookWrites`).

Refs #7735

## בדיקות
- test/indexing עם `-j 1`: בענף 539 עברו ו-0 נכשלו, בבסיס 536 עברו ו-0 נכשלו.
- בדיקה זמנית עם IndexingBloc אמיתי ו-repository מושהה: ‏isEconomy נשאר false עד שהחלפת המנוע מסתיימת.

<!-- SUITE -->
