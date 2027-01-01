## test/accessibility/

## מה השתנה
קובץ אחד: `test/accessibility/state_rows_windows_role_test.dart` — בדיקה אחת חוזקה (‎+5 שורות, בלי הסרות).

נקראו במלואם 4 קבצים שנוספו או השתנו ב-dev: `test/accessibility/state_rows_windows_role_test.dart` (8 מקרים), `test/theme/system_motion_test.dart` (8), הבדיקה החדשה ב-`test/settings/panels/tikkun_korim_settings_panel_test.dart` והעזר `test/test_helpers/notifying_cache_provider.dart`. כל השאר נשארו: כל אחת בודקת ערכים מדויקים ואין בדיקה אחרת שבודקת אותו דבר.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | f8fcbd275 | `test/accessibility/state_rows_windows_role_test.dart:176`, ‏`followNikudChip: switch עם מצב` | `TextDisplayProfileEditor.followNikudChip` (‏`lib/text_display/view/text_display_profile_editor.dart:208`) — תג "כמו הניקוד" בחלונית התצוגה (`text_display_profile_editor.dart:171`) ובמסך ההגדרות (`:470`) | הלולאה עוברת על מקושר / לא מקושר, אבל בודקת רק שהתפקיד הוא switch — כלומר ש-`isToggled` שונה מ-none. הערך עצמו לא נבדק, ולכן תג שמוקרא תמיד "מופעל" עובר | אין — שום בדיקה אחרת לא בודקת את `toggled` של התג | חוזקה: נוסף `expect(d.flagsCollection.isToggled, linked ? Tristate.isTrue : Tristate.isFalse)`. מוטציה `toggled: linked` → `toggled: true`: הבדיקה הישנה עוברת, החדשה נכשלת (Expected isFalse, Actual isTrue); עם המוטציה `test/text_display` + `text_display_settings_section_test` + `test/accessibility` עוברים 115/0/0 — אף בדיקה אחרת לא תופסת אותה |

## בדיקות
- `test/accessibility`: בסיס (upstream/dev 1c6c0fe91) 8/0/0 (עברו/נכשלו/דולגו) ← ענף 8/0/0.
- כיסוי (`--coverage test/accessibility`): 1282 שורות מכוסות בבסיס ו-1282 בענף — נוסף רק expect.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- `git diff --stat upstream/dev...test/audit-ta8f`: קובץ אחד תחת test/ בלבד.

<!-- SUITE -->
