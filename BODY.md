## מה השתנה
בקובץ `test/printing/shaped_text/shaped_text_layout_test.dart` חוזקה בדיקה אחת, 'spans a long paragraph across pages'. לא נגעתי בקוד ייצור.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 9deaaeaaa | `shaped_text_layout_test.dart:178` 'spans a long paragraph across pages' | הווידג'ט `ShapedText` הוא טקסט מעוצב שמתפרס על כמה עמודים (`lib/printing/shaped_text/shaped_text_widget.dart`), ובפרט `layout` ו-`restoreContext` שממשיכים את הפסקה בעמוד הבא. בייצור משתמשים בו בשני מקומות: `printing_screen.dart:1662` (הדפסת ספר) ו-`calendar_print_helpers.dart:131` | הבדיקה וידאה רק שנוצר יותר מעמוד אחד (`pages.length > 1`) ושהקובץ גדול מ-1000 בתים. אם במעבר עמוד שורה אובדת או מודפסת פעמיים, שני התנאים עדיין מתקיימים. | `moves a line that has no room left to the next page` (:228) בודקת רק מעבר שבו העמוד הראשון ריק משורות. מעבר באמצע פסקה לא נבדק בשום מקום. | חוזקה: הבדיקה רושמת את מה שצויר בכל עמוד (`_PaintRecorder`, שכבר קיים בקובץ). היא מוודאת שכל עמוד צויר פעם אחת, ושסכום גובה השורות שצוירו שווה לגובה כל שורות הפסקה. מוטציה: ב-`restoreContext` הוחלף `startLine = endLine` ב-`endLine + (endLine > 0 ? 1 : 0)`, כך שהשורה הראשונה של כל עמוד המשך נבלעת. עם המוטציה הבדיקה הישנה עוברת, וכך גם כל `test/printing` (450 בדיקות). הבדיקה החדשה נכשלת. |

## בדיקות
- תיקיית `test/printing/shaped_text/`, Flutter 3.50.1. בבסיס (upstream/dev a25131627): 45 עברו, 0 נכשלו. בענף: 45 עברו, 0 נכשלו.
- כיסוי (`--coverage` על הקובץ): 1006 שורות lib מכוסות בבסיס ו-1006 בענף, אותה קבוצה בדיוק.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/ (קובץ אחד).

<!-- SUITE -->
