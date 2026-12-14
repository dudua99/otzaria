## מה השתנה
חוזקו שלוש בדיקות חלשות בשני קבצים (לא הוסרה אף בדיקה):
- `test/widgets/text/rtl_selection_shortcuts_test.dart` — שתי בדיקות.
- `test/widgets/responsive_action_bar_test.dart` — בדיקה אחת.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 6c21f438dc | rtl_selection_shortcuts_test.dart:286 «קיצור מילה+שמאל מזיז את הסמן קדימה ב-RTL» | `RtlSelectionShortcuts` (lib/widgets/text/rtl_selection_shortcuts.dart) — עוטף שדות טקסט באפליקציה | `greaterThan(0)` — גם הזזה של תו אחד עוברת | rtl_text_field_word_selection_test.dart:126 (ווידג'ט אחר) | חוזקה: `baseOffset == 3`. מוטציה: `final Intent intent = false ? ...` (הזזת תו במקום מילה, שורה 367) — הישנה עוברת, החדשה נכשלת |
| 2 | 6c21f438dc | שם הקובץ :303 «קיצור מילה+ימין מזיז את הסמן אחורה ב-RTL» | כנ"ל | `lessThan(text.length)` — גם תו אחד עובר | rtl_text_field_word_selection_test.dart:143 | חוזקה: `baseOffset == 8`. אותה מוטציה |
| 3 | ea7566b65a | responsive_action_bar_test.dart:470 «פעולה מושבתת מוצגת מעומעמת ולא מגיבה ללחיצה» | `ResponsiveActionBar.menuHeaderActions` — שורת ניווט בתפריט «…» | `expect(pressed, isEmpty)` לא יכלה להיכשל: הרשימה לא חוברה לאף פעולה | אין | חוזקה: נבדק ש-`IconButton.onPressed` של המושבתת הוא null ושל הפעילה לא. מוטציה: שורה 718 `onPressed: action.onPressed ?? () {}` — הישנה עוברת, החדשה נכשלת |

## בדיקות
- ענף: `test/widgets/text` + `responsive_action_bar_test.dart` — 304 עברו, 0 נכשלו (אין הסרות, ולכן מספר הבדיקות זהה לבסיס).
- `dart analyze` ו-`dart format` נקיים; השינוי רק תחת test/.

<!-- SUITE -->
