## test/accessibility/, test/settings/panels/

## מה השתנה
שני קבצים, בדיקה אחת חוזקה בכל אחד (‎+10 שורות בסך הכול, בלי הסרות): `test/accessibility/state_rows_windows_role_test.dart` ו-`test/settings/panels/tikkun_korim_settings_panel_test.dart`.

נקראו במלואם 4 קבצים שנוספו או השתנו ב-dev: `test/accessibility/state_rows_windows_role_test.dart` (8 מקרים), `test/theme/system_motion_test.dart` (8), הבדיקה החדשה ב-`test/settings/panels/tikkun_korim_settings_panel_test.dart` (חוזקה, שורה 2 בטבלה) והעזר `test/test_helpers/notifying_cache_provider.dart`. כל השאר נשארו: כל אחת בודקת ערכים מדויקים ואין בדיקה אחרת שבודקת אותו דבר.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | f8fcbd275 | `test/accessibility/state_rows_windows_role_test.dart:176`, ‏`followNikudChip: switch עם מצב` | `TextDisplayProfileEditor.followNikudChip` (‏`lib/text_display/view/text_display_profile_editor.dart:208`) — תג "כמו הניקוד" בחלונית התצוגה (`text_display_profile_editor.dart:171`) ובמסך ההגדרות (`:470`) | הלולאה עוברת על מקושר / לא מקושר, אבל בודקת רק שהתפקיד הוא switch — כלומר ש-`isToggled` שונה מ-none. הערך עצמו לא נבדק, ולכן תג שמוקרא תמיד "מופעל" עובר | אין — שום בדיקה אחרת לא בודקת את `toggled` של התג | חוזקה: נוסף `expect(d.flagsCollection.isToggled, linked ? Tristate.isTrue : Tristate.isFalse)`. מוטציה `toggled: linked` → `toggled: true`: הבדיקה הישנה עוברת, החדשה נכשלת (Expected isFalse, Actual isTrue); עם המוטציה `test/text_display` + `text_display_settings_section_test` + `test/accessibility` עוברים 115/0/0 — אף בדיקה אחרת לא תופסת אותה |
| 2 | 0a6261d98 | `test/settings/panels/tikkun_korim_settings_panel_test.dart:71`, ‏`שינוי בתוך הכלי מופיע במסך ההגדרות שנשאר פתוח` | `TikkunKorimSettingsTab` (‏`lib/settings/panels/tikkun_korim_settings_panel.dart`), ההאזנה ל-`TikkunSettingsStore().changes` ב-`:83` — כרטיס תיקון קוראים במסך ההגדרות, שנשאר פתוח בזמן שהכלי עורך את אותן הגדרות | אחרי `Settings.setValue(hideDivineName, true)` הבדיקה בדקה רק שהכיתוב הישן 'שם השם יוצג ככתבו' נעלם (`findsNothing`). היא לא בדקה שהמתג והכיתוב מציגים את המצב החדש, ולכן מתג שנשאר כבוי, או כיתוב שגוי במצב מופעל, עוברים | `test/tools/tikkun_korim/bloc/tikkun_settings_sync_test.dart` בודק את הכיוון ההפוך (שינוי בהגדרות מגיע לכלי), לא את הכרטיס | חוזקה: ערך המתג (`SettingsSwitchTile.value`) ‏false לפני ו-true אחרי, והכיתוב 'י-ה-ו-ה יוצג כ-י-ק-ו-ק' מופיע. מוטציות ב-`tikkun_korim_settings_panel.dart`: `value: false` במקום `value: hideDivineName` (‏`:188`), וכיתוב אחר למצב מופעל (‏`:186`) — בשתיהן הבדיקה הישנה (וכל 7 הבדיקות בקובץ) עוברת, החדשה נכשלת |

## בדיקות
- `test/accessibility`: בסיס (upstream/dev 1c6c0fe91) 8/0/0 (עברו/נכשלו/דולגו) ← ענף 8/0/0.
- כיסוי (`--coverage test/accessibility`): 1282 שורות מכוסות בבסיס ו-1282 בענף — נוסף רק expect.
- `test/settings/panels` (16 קבצים) + `test/theme/system_motion_test.dart`: בסיס 1c6c0fe91 ‏177/0/0 ← ענף 177/0/0.
- כיסוי (`--coverage` לאותם קבצים): 9,450 = 9,450; `tikkun_korim_settings_panel.dart` ‏72 = 72 שורות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקיים.
- `git diff --stat upstream/dev...test/audit-ta8f`: שני קבצים תחת test/ בלבד (‎+10).

<!-- SUITE -->
