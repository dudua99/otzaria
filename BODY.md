## מה השתנה
בקובץ `test/tzurat_hadaf/talmud_daf_view_test.dart` חוזקה בדיקה אחת, 'continuous page budget follows the prepared pages memory'. לא נגעתי בקוד ייצור.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 46961e167 | `talmud_daf_view_test.dart:770` 'continuous page budget follows the prepared pages memory' | `TalmudDafPagerState.continuousBudget` (`lib/tzurat_hadaf/view/talmud_daf_view.dart:369`). בייצור הוא קובע כמה עמודים מוצגים יחד בגלילה הרציפה (`talmud_daf_view.dart:1709`, `:2156`). `TalmudDafView` נוצר ב-`talmud_daf_strategy.dart:1279` | עמודי הבדיקה קטנים (כ-28KB לעמוד מוכן), ולכן התקציב תמיד מגיע לתקרה, 32. התנאי `budget == 5 \|\| budget == 32 \|\| budget * perPage <= continuousBytesBudget` מתקיים כבר בחלק השני, כך שהחישוב לפי הזיכרון לא נבדק בכלל. | אין. `a wide prefetch radius keeps a usable page budget` (:1047) בודקת רק את הרצפה כשרדיוס הטעינה רחב. | חוזקה: הבדיקה מוודאת ש-32 עמודים בגודל הזה נכנסים בתקציב, ושהתקציב הוא בדיוק 32. מוטציה: ב-`talmud_daf_view.dart:372`, `perPage` הוא תמיד `6 << 20`, כלומר החישוב מתעלם מהזיכרון של העמודים המוכנים. הבדיקה הישנה עוברת (כל 41 הבדיקות בקובץ עוברות), והחדשה נכשלת (התקציב 16). |

## בדיקות
- תיקיית `test/tzurat_hadaf/` כולה, Flutter 3.50.1. בבסיס (upstream/dev a25131627): 494 עברו, 0 נכשלו, 8 דולגו. בענף: 494 עברו, 0 נכשלו, 8 דולגו.
- כיסוי (`--coverage` על `talmud_daf_view_test.dart`): 3311 שורות lib מכוסות בבסיס ו-3311 בענף, אותה קבוצה בדיוק.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/ (קובץ אחד, 4 שורות נוספו ו-6 נמחקו).

<!-- SUITE -->
