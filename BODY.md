## tzurat_hadaf/, printing/ (בדיקות שנוספו לאחרונה)

## מה השתנה
קובץ אחד: `test/tzurat_hadaf/talmud_daf_view_test.dart` — בדיקה אחת חוזקה. לא הוסרה אף בדיקה.

נבדקו כל הבדיקות שנוספו ל-dev בקבצים האלה (6 מקרים בארבעה קבצים): `printing/shaped_text/pdf_shaped_font_test.dart` (1), `tzurat_hadaf/fixed_page_presentation_test.dart` (2), `tzurat_hadaf/talmud_daf_availability_test.dart` (1), `tzurat_hadaf/talmud_daf_view_test.dart` (1). חמש נשארו כמות שהן, אחת חוזקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | b9bef6ff2 | `test/tzurat_hadaf/talmud_daf_view_test.dart:1287` 'Home/End open the edges; space advances a screen or spread' | `_screenStep` ב-`lib/tzurat_hadaf/view/talmud_daf_view.dart:1066`, נקרא ממקש הרווח בקורא צורת הדף (`talmud_daf_view.dart:1153`) | אחרי שלוש לחיצות רווח בגלילה רציפה בדקה רק `expect(shownStem(tester), isNot('ב-א'))` — רווח שמדפדף עמוד שלם במקום מסך עובר אותה, אף שהשם מבטיח "מסך" | אין (זו הבדיקה היחידה של רווח/Home/End בקורא) | חוזקה: אחרי רווח אחד העמוד עדיין `ב-א` (התקדמות של מסך, לא עמוד), ואחרי שלושה בדיוק `ב-ב`. מוטציה: ב-`_screenStep` להסיר את `if (_mode != DafBookLayout.single)` כך שרווח קורא תמיד ל-`_next()` — הבדיקה הישנה עוברת, החדשה נכשלת (Expected `'ב-א'`, Actual `'ב-ב'`) |

### מה נשאר ולמה
- `pdf_shaped_font_test.dart:85` 'resets the pen for a raised span at the same origin' — בודקת בביטוי רגולרי מדויק את פקודות ה-PDF (`Tf`, `Ts`, `0 0 Td`); הבדיקה היחידה של איפוס העט ב-`drawShapedSpans`.
- `fixed_page_presentation_test.dart:222` ו-`:234` — שני הענפים של שיוך הקבוצה ב-`readIntegratedSourceBooksFrom` (מהמתכון, ומטבלת `fixed_page_source_book`), עם מפות מדויקות.
- `talmud_daf_availability_test.dart:209` — שמירת קבוצת המהדורה בהגדרות ושימוש בה כשקריאת המסד נכשלת ולפי שם בלבד; לא נבדק במקום אחר.

## בדיקות
- `test/tzurat_hadaf` (כל התיקייה): בסיס (upstream/dev 82a2d5085) ‏672 עברו / 0 נכשלו / 8 דולגו; ענף ‏672 / 0 / 8. אין הבדל במספר הבדיקות (לא הוסרה בדיקה).
- כיסוי (`--coverage` על התיקייה, בסיס מול ענף): 0 שורות lib שכוסו בבסיס ואינן מכוסות בענף, 0 נוספו.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ שהשתנה: נקיים.
- `git diff --stat upstream/dev...test/audit-ta7`: קובץ בדיקה אחד בלבד (5 שורות נוספו, 2 הוסרו).

<!-- SUITE -->
