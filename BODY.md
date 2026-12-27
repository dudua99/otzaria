<!-- לא להגשה: VERDICT הוא NOT READY. load-font לבד לא נותן רווח. הגוף נשאר כאן לתיעוד, אם יוחלט להגיש אותו מעל load-hidden. -->
## ביצועים: שינוי גודל הגופן הכללי לא בונה מחדש את הקורא (load-font)

**מה המשתמש עושה:** משנה את גודל הגופן הכללי (בהגדרות או בגרירת המחוון) כשפתוחים הרבה טאבים של ספרים.

**מה השתנה:** ל-BlocBuilder<SettingsBloc> החיצוני של הקורא (`_buildReader` ב-text_book_screen.dart) נוסף buildWhen שמדלג כשרק fontSize השתנה. הקורא מקבל את הגודל מה-TextBookBloc (applyBookFontDefaults), לא מה-builder. ה-LoadContent של TextBookInitial קורא את ההגדרות חיות מה-SettingsBloc, כי ה-builder נשמר כשרק הגודל משתנה (הלקח של #8207). ‏lib: ‏+6 / -1.

**מדידה** (Linux profile על Xvfb, ספרייה v44, ‏14 טאבי טקסט + 2 PDF + חיפוש, חציון של 5 ריצות, הפריים של שינוי הגופן):

| גרסה | ms | בנייות |
|---|---|---|
| dev | 184.6 | 37,260 |
| השינוי הזה לבד | 183.5 | 37,200 |
| load-hidden לבד | 130.2 | 30,223 |
| load-hidden + השינוי הזה | 99.8 | 21,758 |

לבד השינוי כמעט לא חוסך כלום, כי בלי load-hidden כל טאב רקע עדיין מקבל UpdateFontSize ובונה את הקורא מחדש. הוא חוסך ‎30 ms‎ ו-8,465 בנייות רק מעל load-hidden.

Refs #1692

## בדיקות
- הבדיקה החדשה `test/text_book/view/text_book_reader_font_build_test.dart`: סופרת את הבנייות של הקורא בשינוי גופן בלבד (נכשלת על dev: ‏Expected 0, Actual 1), ובודקת ש-LoadContent מקבל את הגודל החדש.
- 41 הקבצים שמייבאים את text_book_screen או reading_screen: בענף 654 עברו, 0 נכשלו. על dev ‏(40 קבצים) 652 עברו, 0 נכשלו.
- dart analyze, ‏dart format ו-ui_lint נקיים.
<!-- SUITE -->
