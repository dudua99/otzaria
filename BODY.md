## מה השתנה
חוזקו שלוש בדיקות חלשות בשני קבצים (לא הוסרה אף בדיקה):
- `test/widgets/text/rtl_selection_shortcuts_test.dart` — שתי בדיקות.
- `test/widgets/responsive_action_bar_test.dart` — בדיקה אחת.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 6c21f438dc | rtl_selection_shortcuts_test.dart:286 «קיצור מילה+שמאל מזיז את הסמן קדימה ב-RTL» | `RtlSelectionShortcuts` (lib/widgets/text/rtl_selection_shortcuts.dart) — עוטף שדות טקסט באפליקציה | `greaterThan(0)` — גם הזזה של תו אחד עוברת | rtl_text_field_word_selection_test.dart:126 (ווידג'ט אחר) | חוזקה: `baseOffset == 3`. מוטציה: `final Intent intent = false ? ...` (הזזת תו במקום מילה, שורה 367) — הישנה עוברת, החדשה נכשלת |
| 2 | 6c21f438dc | שם הקובץ :303 «קיצור מילה+ימין מזיז את הסמן אחורה ב-RTL» | כנ"ל | `lessThan(text.length)` — גם תו אחד עובר | rtl_text_field_word_selection_test.dart:143 | חוזקה: `baseOffset == 8`. אותה מוטציה |
| 3 | ea7566b65a | responsive_action_bar_test.dart:470 «פעולה מושבתת מוצגת מעומעמת ולא מגיבה ללחיצה» | `ResponsiveActionBar.menuHeaderActions` — שורת ניווט בתפריט «…» (4 קבצי lib: text_book_screen, pdf_book_screen, commentators_tab_top_bar, reader_nav_center) | ההצהרה `expect(pressed, isEmpty)` לא יכלה להיכשל, כי הרשימה לא חוברה לאף פעולה. היא הוחלפה בבדיקה ישירה. הערה: הבדיקה הישנה כן תפסה את המוטציה, דרך הצבע המעומעם, כי IconButton מעמעם רק כש-onPressed הוא null | אין | חוזקה: נבדק ש-`IconButton.onPressed` של הכפתור המושבת הוא null, ושל הפעיל לא. מוטציה: בשורה 718 `onPressed: action.onPressed ?? () {}`. גם הבדיקה הישנה וגם החדשה נכשלות; החדשה נכשלת על התנאי הישיר. השינוי מסיר הצהרה מתה, ולא סוגר פער כיסוי |

## בדיקות
- ענף: `test/widgets/text` + `responsive_action_bar_test.dart` — 304 עברו, 0 נכשלו (אין הסרות, ולכן מספר הבדיקות זהה לבסיס).
- `dart analyze` ו-`dart format` נקיים; השינוי רק תחת test/.

- בדיקת QA עצמאית: שתי בדיקות ה-RTL נכשלות במוטציה שבטבלה (2 מתוך 2), והגרסה הישנה שלהן עוברת בה. בבדיקה 3 גם הגרסה הישנה נכשלת במוטציה, ולכן היא מתוארת למעלה כהסרת הצהרה מתה.
- בסיס (2db9730de) מול ענף, `test/widgets/text/` (23 קבצים) + `responsive_action_bar_test.dart`, עם `-j 1`: 304 עברו ו-0 נכשלו בכל צד.

<!-- SUITE -->
