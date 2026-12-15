## מה השתנה

בבדיקות של update: בדיקה אחת חוזקה (differential_update_service_test.dart) ובדיקה אחת שאינה בודקת דבר הוסרה (signature/openpgp_matrix_test.dart).

| # | קומיט | בדיקה | הקוד הנבדק | למה | בדיקה מקבילה | פעולה (+מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 583679fa7 | differential_update_service_test: 'אין חבילה לגרסה הזאת — אין מסלול מצומצם' | DifferentialUpdateService.prepare (קוראים: tryPrepareDifferentialUpdate) | הרשימה downloads לא חוברה ל-callback של download, ולכן expect(downloads, isEmpty) עבר תמיד | אין | חוזקה: ה-callback מתעד הורדות. מוטציה: הורדה לפני הזריקה ב-prepare — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | 5e9989dfc | openpgp_matrix_test: 'summary of the table' | בדיקת הטבלה | expect(same+bothReject+stricter, cases.length) נכון מבנית; הבדיקה רק מדפיסה | קבוצות הטבלה ו-live gpg באותו קובץ | הוסרה — לא בודקת דבר |

## בדיקות

differential_update_service_test: 12/12 עוברות. openpgp_matrix_test: בבסיס 69 עוברות ו-1 נכשלת, בענף 68 ו-1 — ההפרש הוא בדיוק הבדיקה שהוסרה. הכשל ('live gpg every case Dart accepts…') קיים גם בבסיס, בגרסת gpg של המכונה הזו, ואינו קשור לשינוי. dart analyze ו-format נקיים. לא הורצה השוואת כיסוי lcov.

בדיקה בלתי תלויה (QA): differential_update_service_test עובר 12/12 בענף. openpgp_matrix_test: בענף 68 עוברות ו-1 נכשלת, בבסיס 04dd3bb51 ‏69 עוברות ו-1 נכשלת. הכישלון היחיד, 'live gpg …', הוא אותו כישלון בשניהם (gpg 2.4.4 של המכונה).

<!-- SUITE -->
